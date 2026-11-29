// One-off seed: declaratively creates ClickHouse connections from
// /seed/connections.json (rendered by this chart from .Values.connections),
// using the running server's own createConnection() - not a reimplementation
// of its AES-256-GCM encryption - so it can never drift from what the app
// itself expects to decrypt. This file is mounted into the app's own source
// tree (packages/server/src/scripts/) precisely so these relative imports
// resolve exactly like any other file in that package.
//
// Idempotent: skips any name that already exists and never updates one that
// does, so a later edit made through the UI always wins over a redeploy.
// Upstream's own CLI deliberately has no "connection create" command
// ("stores credentials, so it stays in the UI") - this reaches the same
// internal function the UI's own API route calls, rather than going around
// it with a private-schema SQL INSERT.
import { eq } from "drizzle-orm";
import { initializeDatabase, getDatabase, getSchema, closeDatabase } from "../rbac/db";
import { createConnection, updateConnection } from "../rbac/services/connections";

interface SeedConnectionSpec {
  name: string;
  host: string;
  port: number;
  username: string;
  database: string;
  sslEnabled: boolean;
  isDefault: boolean;
  passwordEnvVar: string;
}

const RETRY_ATTEMPTS = 24;
const RETRY_DELAY_MS = 5000;

// Covers both "Postgres not reachable yet" and "clickhouse_connections
// doesn't exist yet" (the web Deployment's own migrations may still be
// running when this Job starts - there is no ordering between them).
async function withRetry<T>(label: string, fn: () => Promise<T>): Promise<T> {
  let lastError: unknown;
  for (let attempt = 1; attempt <= RETRY_ATTEMPTS; attempt += 1) {
    try {
      return await fn();
    } catch (error) {
      lastError = error;
      console.log(
        `[seed-connections] ${label} failed (attempt ${attempt}/${RETRY_ATTEMPTS}): ${String(error)}`,
      );
      await new Promise((resolve) => setTimeout(resolve, RETRY_DELAY_MS));
    }
  }
  throw lastError;
}

async function main(): Promise<void> {
  const specPath = process.env.CHOUSE_SEED_CONNECTIONS_FILE ?? "/seed/connections.json";
  const specs: SeedConnectionSpec[] = JSON.parse(await Bun.file(specPath).text());

  await withRetry("initializeDatabase", () => initializeDatabase());

  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const db = getDatabase() as any;
  // eslint-disable-next-line @typescript-eslint/no-explicit-any
  const schema = getSchema() as any;

  for (const spec of specs) {
    const existing = await withRetry(`check "${spec.name}"`, () =>
      db
        .select({ id: schema.clickhouseConnections.id })
        .from(schema.clickhouseConnections)
        .where(eq(schema.clickhouseConnections.name, spec.name))
        .limit(1),
    );

    if (existing.length > 0) {
      console.log(`[seed-connections] "${spec.name}" already exists, skipping`);
      continue;
    }

    const password = process.env[spec.passwordEnvVar];
    if (!password) {
      throw new Error(
        `[seed-connections] missing env var ${spec.passwordEnvVar} for connection "${spec.name}"`,
      );
    }

    const created = await createConnection({
      name: spec.name,
      host: spec.host,
      port: spec.port,
      username: spec.username,
      password,
      database: spec.database || null,
      sslEnabled: spec.sslEnabled,
    });
    console.log(`[seed-connections] created "${spec.name}" (${created.id})`);

    if (spec.isDefault) {
      await updateConnection(created.id, { isDefault: true });
      console.log(`[seed-connections] "${spec.name}" set as default`);
    }
  }

  await closeDatabase();
}

main().catch((error) => {
  console.error("[seed-connections] failed:", error);
  process.exitCode = 1;
});
