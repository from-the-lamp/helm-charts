# lamp-mealie

![Version: 0.1.6](https://img.shields.io/badge/Version-0.1.6-informational?style=flat-square)

Mealie deployment chart; thin wrapper around the rtomik/helm-charts mealie chart

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://rtomik.github.io/helm-charts | mealie | 0.0.2 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| mealie.env.ALLOW_PASSWORD_LOGIN | string | `"true"` |  |
| mealie.env.ALLOW_SIGNUP | string | `"false"` |  |
| mealie.env.BASE_URL | string | `""` |  |
| mealie.env.DB_ENGINE | string | `nil` |  |
| mealie.image.tag | string | `"v3.9.2"` |  |
| mealie.ingress.enabled | bool | `false` |  |
| mealie.oidc.adminGroup | string | `"from-the-lamp"` |  |
| mealie.oidc.autoRedirect | bool | `false` |  |
| mealie.oidc.clientIdKey | string | `"oidc-client-id"` |  |
| mealie.oidc.clientSecretKey | string | `"oidc-client-secret"` |  |
| mealie.oidc.configurationUrl | string | `"https://gitlab.com/.well-known/openid-configuration"` |  |
| mealie.oidc.enabled | bool | `false` |  |
| mealie.oidc.existingSecret | string | `"mealie-oauth"` |  |
| mealie.oidc.providerName | string | `"GitLab"` |  |
| mealie.oidc.scopesOverride | string | `"openid email profile"` |  |
| mealie.persistence.enabled | bool | `true` |  |
| mealie.persistence.size | string | `"10Gi"` |  |
| mealie.persistence.storageClass | string | `"local-path"` |  |
| mealie.postgresql.enabled | bool | `false` |  |
| mealie.postgresql.external.database | string | `"mealie"` |  |
| mealie.postgresql.external.enabled | bool | `true` |  |
| mealie.postgresql.external.existingSecret | string | `"mealie-postgres"` |  |
| mealie.postgresql.external.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| mealie.postgresql.external.passwordKey | string | `"password"` |  |
| mealie.postgresql.external.port | int | `5432` |  |
| mealie.postgresql.external.user | string | `"mealie"` |  |
| mealie.postgresql.external.userKey | string | `"username"` |  |
| oauth.clientIdProperty | string | `"client_id"` |  |
| oauth.clientSecretProperty | string | `"client_secret"` |  |
| oauth.enabled | bool | `false` |  |
| oauth.remoteSecretKey | string | `"platform/mealie"` |  |
| postgres.passwordProperty | string | `"users.mealie.password"` |  |
| postgres.remoteSecretKey | string | `"postgres"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
