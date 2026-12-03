# lamp-kestra

![Version: 0.2.2](https://img.shields.io/badge/Version-0.2.2-informational?style=flat-square)

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://helm.kestra.io | kestra | 2.0.14 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.creationPolicy | string | `"Owner"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| kestra.configurations.application.kestra.queue.type | string | `"h2"` |  |
| kestra.configurations.application.kestra.repository.type | string | `"h2"` |  |
| kestra.configurations.application.kestra.storage.local.base-path | string | `"/app/storage"` |  |
| kestra.configurations.application.kestra.storage.type | string | `"local"` |  |
| kestra.configurations.application.kestra.tasks.tmp-dir.path | string | `"/tmp/kestra-wd/tmp"` |  |
| kestra.deployments.standalone.dind.enabled | bool | `false` |  |
| postgresCredentials.enabled | bool | `false` |  |
| postgresCredentials.passwordProperty | string | `"users.kestra.password"` |  |
| postgresCredentials.remoteSecretKey | string | `"postgres"` |  |
| postgresCredentials.secretName | string | `"kestra-postgres-credentials"` |  |
| storageCredentials.accessKeyProperty | string | `"backblaze.from-the-lamp.id"` |  |
| storageCredentials.enabled | bool | `false` |  |
| storageCredentials.remoteSecretKey | string | `"s3"` |  |
| storageCredentials.secretKeyProperty | string | `"backblaze.from-the-lamp.secret"` |  |
| storageCredentials.secretName | string | `"kestra-storage-credentials"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
