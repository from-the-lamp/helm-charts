# lamp-chouse-ui

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square)

Thin wrapper around the upstream CHouse UI chart

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| oci://ghcr.io/daun-gatal/charts | chouse-ui | 2.1.4 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| chouse-ui.database.postgres.existingSecret | string | `"chouse-ui-postgres"` |  |
| chouse-ui.secrets.existingSecret | string | `"chouse-ui-secrets"` |  |
| chouseUiAppVersion | string | `"3.18.1"` |  |
| connections | list | `[]` |  |
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| postgres.database | string | `"chouse-ui"` |  |
| postgres.enabled | bool | `false` |  |
| postgres.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| postgres.passwordProperty | string | `"users.chouse-ui.password"` |  |
| postgres.port | int | `5432` |  |
| postgres.remoteSecretKey | string | `"postgres"` |  |
| postgres.user | string | `"chouse-ui"` |  |
| secrets.enabled | bool | `false` |  |
| secrets.encryptionKeyProperty | string | `"rbac_encryption_key"` |  |
| secrets.encryptionSaltProperty | string | `"rbac_encryption_salt"` |  |
| secrets.jwtSecretProperty | string | `"jwt_secret"` |  |
| secrets.remoteSecretKey | string | `"chouse-ui"` |  |
| sso.clientIdProperty | string | `"gitlab_client_id"` |  |
| sso.clientSecretProperty | string | `"gitlab_client_secret"` |  |
| sso.enabled | bool | `false` |  |
| sso.providerId | string | `"gitlab"` |  |
| sso.remoteSecretKey | string | `"chouse-ui"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
