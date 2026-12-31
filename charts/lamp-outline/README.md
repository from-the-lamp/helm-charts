# lamp-outline

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)

Outline (team wiki) deployment chart; thin wrapper around the community-charts outline chart

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://community-charts.github.io/helm-charts | outline | 0.9.5 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| oauth.clientSecretProperty | string | `"oauth-client-secret"` |  |
| oauth.enabled | bool | `false` |  |
| oauth.remoteSecretKey | string | `"platform/outline"` |  |
| outline.auth.gitlab.baseUrl | string | `"https://gitlab.com"` |  |
| outline.auth.gitlab.clientId | string | `""` |  |
| outline.auth.gitlab.enabled | bool | `false` |  |
| outline.auth.gitlab.existingSecret.clientSecretKey | string | `"client-secret"` |  |
| outline.auth.gitlab.existingSecret.name | string | `"outline-oauth"` |  |
| outline.externalPostgresql.database | string | `"outline"` |  |
| outline.externalPostgresql.existingSecret | string | `"outline-postgres"` |  |
| outline.externalPostgresql.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| outline.externalPostgresql.passwordSecretKey | string | `"postgres-password"` |  |
| outline.externalPostgresql.port | int | `5432` |  |
| outline.externalPostgresql.username | string | `"outline"` |  |
| outline.fileStorage.local.persistence.enabled | bool | `true` |  |
| outline.fileStorage.local.persistence.size | string | `"10Gi"` |  |
| outline.fileStorage.local.persistence.storageClass | string | `"local-path"` |  |
| outline.fileStorage.mode | string | `"local"` |  |
| outline.fullnameOverride | string | `"outline"` |  |
| outline.ingress.enabled | bool | `false` |  |
| outline.minio.enabled | bool | `false` |  |
| outline.postgresql.enabled | bool | `false` |  |
| outline.redis.enabled | bool | `true` |  |
| outline.redis.master.persistence.storageClass | string | `"longhorn"` |  |
| outline.secretKeyExternalSecret.key | string | `"secret-key"` |  |
| outline.secretKeyExternalSecret.name | string | `"outline-app-secrets"` |  |
| outline.url | string | `""` |  |
| outline.utilsSecretExternalSecret.key | string | `"utils-secret"` |  |
| outline.utilsSecretExternalSecret.name | string | `"outline-app-secrets"` |  |
| postgres.database | string | `"outline"` |  |
| postgres.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| postgres.passwordProperty | string | `"users.outline.password"` |  |
| postgres.port | int | `5432` |  |
| postgres.remoteSecretKey | string | `"postgres"` |  |
| postgres.user | string | `"outline"` |  |
| secrets.remoteSecretKey | string | `"platform/outline"` |  |
| secrets.secretKeyProperty | string | `"secret_key"` |  |
| secrets.utilsSecretProperty | string | `"utils_secret"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
