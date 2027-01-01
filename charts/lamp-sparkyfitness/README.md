# lamp-sparkyfitness

![Version: 0.1.2](https://img.shields.io/badge/Version-0.1.2-informational?style=flat-square)

SparkyFitness deployment chart; thin wrapper around the upstream sparkyfitness chart

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| oci://ghcr.io/codewithcj/charts | sparkyfitness | 1.14.1 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| oauth.clientIdProperty | string | `"client_id"` |  |
| oauth.clientSecretProperty | string | `"client_secret"` |  |
| oauth.enabled | bool | `false` |  |
| oauth.remoteSecretKey | string | `"platform/sparkyfitness"` |  |
| postgres.passwordProperty | string | `"users.sparkyfitness.password"` |  |
| postgres.remoteSecretKey | string | `"postgres"` |  |
| sparkyfitness.config.disableEmailLogin | bool | `true` |  |
| sparkyfitness.config.disableMagicLinkLogin | bool | `true` |  |
| sparkyfitness.config.disablePasskeyLogin | bool | `true` |  |
| sparkyfitness.config.forceEmailLogin | bool | `false` |  |
| sparkyfitness.config.forceMagicLinkLogin | bool | `false` |  |
| sparkyfitness.config.forcePasskeyLogin | bool | `false` |  |
| sparkyfitness.config.frontendUrl | string | `""` |  |
| sparkyfitness.config.oidc.enabled | bool | `false` |  |
| sparkyfitness.config.oidc.issuerUrl | string | `"https://gitlab.com"` |  |
| sparkyfitness.config.oidc.providerName | string | `"GitLab"` |  |
| sparkyfitness.config.oidc.providerSlug | string | `"gitlab"` |  |
| sparkyfitness.config.oidc.secrets.existingSecret | string | `"sparkyfitness-oauth"` |  |
| sparkyfitness.config.oidc.secrets.existingSecretKeys.clientId | string | `"client_id"` |  |
| sparkyfitness.config.oidc.secrets.existingSecretKeys.clientSecret | string | `"client_secret"` |  |
| sparkyfitness.externalDatabase.auth.existingSecret | string | `"sparkyfitness-postgres"` |  |
| sparkyfitness.externalDatabase.auth.existingSecretKeys.password | string | `"password"` |  |
| sparkyfitness.externalDatabase.auth.existingSecretKeys.username | string | `"username"` |  |
| sparkyfitness.externalDatabase.auth.username | string | `"sparkyfitness"` |  |
| sparkyfitness.externalDatabase.database | string | `"sparkyfitness"` |  |
| sparkyfitness.externalDatabase.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| sparkyfitness.externalDatabase.port | int | `5432` |  |
| sparkyfitness.httpRoute.enabled | bool | `false` |  |
| sparkyfitness.ingress.enabled | bool | `false` |  |
| sparkyfitness.postgresql.enabled | bool | `false` |  |
| sparkyfitness.server.appDatabase.existingSecret | string | `"sparkyfitness-postgres"` |  |
| sparkyfitness.server.appDatabase.existingSecretKeys.password | string | `"password"` |  |
| sparkyfitness.server.appDatabase.existingSecretKeys.username | string | `"username"` |  |
| sparkyfitness.server.appDatabase.username | string | `"sparkyfitness"` |  |
| sparkyfitness.server.persistence.backup.size | string | `"5Gi"` |  |
| sparkyfitness.server.persistence.backup.storageClass | string | `"local-path"` |  |
| sparkyfitness.server.persistence.uploads.size | string | `"10Gi"` |  |
| sparkyfitness.server.persistence.uploads.storageClass | string | `"local-path"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
