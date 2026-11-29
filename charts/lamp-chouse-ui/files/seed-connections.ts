// Full reconciliation of ClickHouse connections from /seed/connections.json
// (rendered by this chart from .Values.connections), using the running
// server's own createConnection()/updateConnection()/deleteConnection() - not
// a reimplementation of its AES-256-GCM encryption - so it can never drift
// from what the app itself expects to decrypt. This file is mounted into the
// app's own source tree (packages/server/src/scripts/) precisely so these
// relative imports resolve exactly like any other file in that package.
//
// .Values.connections is the single source of truth: a name present in it
// is created if missing and always updated to match (host/port/user/
// password/database/sslEnabled/isDefault); a connection that exists in the
// database but is NOT in this list is DELETED. Upstream's own CLI
// deliberately has no "connection create" command ("stores credentials, so
// it stays in the UI") - this reaches the same internal functions the UI's
// own API routes call, rather than going around them with a private-schema
// SQL statement.
import { initializeDatabase, closeDatabase } from "../rbac/db";
import {
  createConnection,
  updateConnection,
  deleteConnection,
  listConnections,
} from "../rbac/services/connections";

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
        `[connections-reconcile] ${label} failed (attempt ${attempt}/${RETRY_ATTEMPTS}): ${String(error)}`,
      );
      await new Promise((resolve) => setTimeout(resolve, RETRY_DELAY_MS));
    }
  }
  throw lastError;
}

async function main(): Promise<void> {
  const specPath = process.env.CHOUSE_SEED_CONNECTIONS_FILE ?? "/seed/connections.json";
  const specs: SeedConnectionSpec[] = JSON.parse(await Bun.file(specPath).text());
  const specNames = new Set(specs.map((spec) => spec.name));

  await withRetry("initializeDatabase", () => initializeDatabase());

  const { connections: existing } = await withRetry("listConnections", () => listConnections());
  const existingByName = new Map(existing.map((conn) => [conn.name, conn]));

  for (const spec of specs) {
    const password = process.env[spec.passwordEnvVar];
    if (!password) {
      throw new Error(
        `[connections-reconcile] missing env var ${spec.passwordEnvVar} for connection "${spec.name}"`,
      );
    }

    const current = existingByName.get(spec.name);

    if (!current) {
      const created = await createConnection({
        name: spec.name,
        host: spec.host,
        port: spec.port,
        username: spec.username,
        password,
        database: spec.database || null,
        sslEnabled: spec.sslEnabled,
      });
      console.log(`[connections-reconcile] created "${spec.name}" (${created.id})`);
      if (spec.isDefault) {
        await updateConnection(created.id, { isDefault: true });
      }
      continue;
    }

    await updateConnection(current.id, {
      host: spec.host,
      port: spec.port,
      username: spec.username,
      password,
      database: spec.database || null,
      sslEnabled: spec.sslEnabled,
      isDefault: spec.isDefault,
    });
    console.log(`[connections-reconcile] updated "${spec.name}" (${current.id})`);
  }

  for (const conn of existing) {
    if (specNames.has(conn.name)) continue;
    await deleteConnection(conn.id);
    console.log(`[connections-reconcile] deleted "${conn.name}" (${conn.id})`);
  }

  await closeDatabase();
}

main().catch((error) => {
  console.error("[connections-reconcile] failed:", error);
  process.exitCode = 1;
});
