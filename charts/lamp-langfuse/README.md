# lamp-langfuse

![Version: 0.2.1](https://img.shields.io/badge/Version-0.2.1-informational?style=flat-square)

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://langfuse.github.io/langfuse-k8s | langfuse | 2.4.0 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| appSecret.encryptionKeyProperty | string | `"encryption-key"` |  |
| appSecret.nextauthSecretProperty | string | `"nextauth-secret"` |  |
| appSecret.remoteSecretKey | string | `"langfuse"` |  |
| appSecret.saltProperty | string | `"salt"` |  |
| clickhouse.passwordProperty | string | `"users.langfuse.password"` |  |
| clickhouse.remoteSecretKey | string | `"clickhouse"` |  |
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| init.enabled | bool | `false` |  |
| init.orgId | string | `""` |  |
| init.orgName | string | `""` |  |
| init.projectId | string | `""` |  |
| init.projectName | string | `""` |  |
| init.projectPublicKeyProperty | string | `"init.project-public-key"` |  |
| init.projectSecretKeyProperty | string | `"init.project-secret-key"` |  |
| init.remoteSecretKey | string | `"langfuse"` |  |
| init.userEmailProperty | string | `"init.user-email"` |  |
| init.userPasswordProperty | string | `"init.user-password"` |  |
| langfuse.clickhouse.auth.existingSecret | string | `"langfuse-clickhouse-secret"` |  |
| langfuse.clickhouse.auth.existingSecretKey | string | `"password"` |  |
| langfuse.clickhouse.auth.username | string | `"langfuse"` |  |
| langfuse.clickhouse.cluster.enabled | bool | `true` |  |
| langfuse.clickhouse.database | string | `"langfuse"` |  |
| langfuse.clickhouse.deploy | bool | `false` |  |
| langfuse.clickhouse.host | string | `"clickhouse-cluster.clickhouse.svc.cluster.local"` |  |
| langfuse.langfuse.additionalEnvFrom[0].secretRef.name | string | `"langfuse-oauth-secret"` |  |
| langfuse.langfuse.additionalEnvFrom[0].secretRef.optional | bool | `true` |  |
| langfuse.langfuse.additionalEnvFrom[1].configMapRef.name | string | `"langfuse-oauth-config"` |  |
| langfuse.langfuse.additionalEnvFrom[1].configMapRef.optional | bool | `true` |  |
| langfuse.langfuse.additionalEnvFrom[2].secretRef.name | string | `"langfuse-init-secret"` |  |
| langfuse.langfuse.additionalEnvFrom[2].secretRef.optional | bool | `true` |  |
| langfuse.langfuse.additionalEnvFrom[3].configMapRef.name | string | `"langfuse-init-config"` |  |
| langfuse.langfuse.additionalEnvFrom[3].configMapRef.optional | bool | `true` |  |
| langfuse.langfuse.additionalEnv[0].name | string | `"AUTH_DISABLE_USERNAME_PASSWORD"` |  |
| langfuse.langfuse.additionalEnv[0].value | string | `"true"` |  |
| langfuse.langfuse.additionalEnv[1].name | string | `"LANGFUSE_MCP_ALLOWED_HOSTS"` |  |
| langfuse.langfuse.additionalEnv[1].value | string | `"langfuse-web.langfuse.svc.cluster.local:3000"` |  |
| langfuse.langfuse.encryptionKey.secretKeyRef.key | string | `"encryption-key"` |  |
| langfuse.langfuse.encryptionKey.secretKeyRef.name | string | `"langfuse-app-secret"` |  |
| langfuse.langfuse.extraInitContainers[0].command[0] | string | `"sh"` |  |
| langfuse.langfuse.extraInitContainers[0].command[1] | string | `"-ec"` |  |
| langfuse.langfuse.extraInitContainers[0].command[2] | string | `"echo \"Creating ClickHouse database ${CLICKHOUSE_DB} on cluster ${CLICKHOUSE_CLUSTER_NAME}: Langfuse migrations connect to it and do not create it\"\ncurl -fsS \"${CLICKHOUSE_URL}/\" --user \"${CLICKHOUSE_USER}:${CLICKHOUSE_PASSWORD}\" --data-binary \"CREATE DATABASE IF NOT EXISTS ${CLICKHOUSE_DB} ON CLUSTER ${CLICKHOUSE_CLUSTER_NAME}\"\n"` |  |
| langfuse.langfuse.extraInitContainers[0].env[0].name | string | `"CLICKHOUSE_URL"` |  |
| langfuse.langfuse.extraInitContainers[0].env[0].value | string | `"http://clickhouse-cluster.clickhouse.svc.cluster.local:8123"` |  |
| langfuse.langfuse.extraInitContainers[0].env[1].name | string | `"CLICKHOUSE_DB"` |  |
| langfuse.langfuse.extraInitContainers[0].env[1].value | string | `"langfuse"` |  |
| langfuse.langfuse.extraInitContainers[0].env[2].name | string | `"CLICKHOUSE_CLUSTER_NAME"` |  |
| langfuse.langfuse.extraInitContainers[0].env[2].value | string | `"default"` |  |
| langfuse.langfuse.extraInitContainers[0].env[3].name | string | `"CLICKHOUSE_USER"` |  |
| langfuse.langfuse.extraInitContainers[0].env[3].value | string | `"langfuse"` |  |
| langfuse.langfuse.extraInitContainers[0].env[4].name | string | `"CLICKHOUSE_PASSWORD"` |  |
| langfuse.langfuse.extraInitContainers[0].env[4].valueFrom.secretKeyRef.key | string | `"password"` |  |
| langfuse.langfuse.extraInitContainers[0].env[4].valueFrom.secretKeyRef.name | string | `"langfuse-clickhouse-secret"` |  |
| langfuse.langfuse.extraInitContainers[0].image | string | `"curlimages/curl:8.23.0"` |  |
| langfuse.langfuse.extraInitContainers[0].name | string | `"clickhouse-create-database"` |  |
| langfuse.langfuse.extraInitContainers[0].resources.limits.memory | string | `"64Mi"` |  |
| langfuse.langfuse.extraInitContainers[0].resources.requests.cpu | string | `"10m"` |  |
| langfuse.langfuse.extraInitContainers[0].resources.requests.memory | string | `"16Mi"` |  |
| langfuse.langfuse.features.signUpDisabled | bool | `true` |  |
| langfuse.langfuse.features.telemetryEnabled | bool | `false` |  |
| langfuse.langfuse.image.tag | string | `"4.97.0"` |  |
| langfuse.langfuse.logging.format | string | `"json"` |  |
| langfuse.langfuse.nextauth.secret.secretKeyRef.key | string | `"nextauth-secret"` |  |
| langfuse.langfuse.nextauth.secret.secretKeyRef.name | string | `"langfuse-app-secret"` |  |
| langfuse.langfuse.salt.secretKeyRef.key | string | `"salt"` |  |
| langfuse.langfuse.salt.secretKeyRef.name | string | `"langfuse-app-secret"` |  |
| langfuse.langfuse.web.resources.limits.memory | string | `"2Gi"` |  |
| langfuse.langfuse.web.resources.requests.cpu | string | `"200m"` |  |
| langfuse.langfuse.web.resources.requests.memory | string | `"1Gi"` |  |
| langfuse.langfuse.worker.resources.limits.memory | string | `"2Gi"` |  |
| langfuse.langfuse.worker.resources.requests.cpu | string | `"200m"` |  |
| langfuse.langfuse.worker.resources.requests.memory | string | `"1Gi"` |  |
| langfuse.postgresql.auth.database | string | `"langfuse"` |  |
| langfuse.postgresql.auth.existingSecret | string | `"langfuse-postgres-secret"` |  |
| langfuse.postgresql.auth.secretKeys.userPasswordKey | string | `"password"` |  |
| langfuse.postgresql.auth.username | string | `"langfuse"` |  |
| langfuse.postgresql.deploy | bool | `false` |  |
| langfuse.postgresql.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| langfuse.redis.auth.existingSecret | string | `"langfuse-redis-auth"` |  |
| langfuse.redis.auth.existingSecretPasswordKey | string | `"default"` |  |
| langfuse.redis.auth.usersExistingSecret | string | `"langfuse-redis-auth"` |  |
| langfuse.redis.deploy | bool | `true` |  |
| langfuse.redis.resources.limits.memory | string | `"512Mi"` |  |
| langfuse.redis.resources.requests.cpu | string | `"50m"` |  |
| langfuse.redis.resources.requests.memory | string | `"128Mi"` |  |
| langfuse.s3.accessKeyId.secretKeyRef.key | string | `"access-key-id"` |  |
| langfuse.s3.accessKeyId.secretKeyRef.name | string | `"langfuse-storage-secret"` |  |
| langfuse.s3.batchExport.prefix | string | `"exports/"` |  |
| langfuse.s3.bucket | string | `""` |  |
| langfuse.s3.deploy | bool | `false` |  |
| langfuse.s3.endpoint | string | `""` |  |
| langfuse.s3.eventUpload.prefix | string | `"events/"` |  |
| langfuse.s3.forcePathStyle | bool | `true` |  |
| langfuse.s3.mediaUpload.prefix | string | `"media/"` |  |
| langfuse.s3.region | string | `""` |  |
| langfuse.s3.secretAccessKey.secretKeyRef.key | string | `"secret-access-key"` |  |
| langfuse.s3.secretAccessKey.secretKeyRef.name | string | `"langfuse-storage-secret"` |  |
| oauth.allowAccountLinking | bool | `true` |  |
| oauth.clientIdProperty | string | `"oauth.client-id"` |  |
| oauth.clientSecretProperty | string | `"oauth.client-secret"` |  |
| oauth.enabled | bool | `false` |  |
| oauth.remoteSecretKey | string | `"langfuse"` |  |
| postgres.passwordProperty | string | `"users.langfuse.password"` |  |
| postgres.remoteSecretKey | string | `"postgres"` |  |
| redis.passwordProperty | string | `"redis-password"` |  |
| redis.remoteSecretKey | string | `"langfuse"` |  |
| storage.accessKeyProperty | string | `""` |  |
| storage.remoteSecretKey | string | `"s3"` |  |
| storage.secretKeyProperty | string | `""` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
