# lamp-game-previews

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square)

Static preview site for game builds - serves web exports and captured frames that CI uploads to an S3 prefix, one path per game and branch

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| fullnameOverride | string | `""` |  |
| hostRouting.domain | string | `""` |  |
| hostRouting.enabled | bool | `false` |  |
| hostRouting.image.pullPolicy | string | `"IfNotPresent"` |  |
| hostRouting.image.repository | string | `"nginxinc/nginx-unprivileged"` |  |
| hostRouting.image.tag | string | `"1.29-alpine"` |  |
| hostRouting.port | int | `8081` |  |
| hostRouting.project | string | `""` |  |
| hostRouting.resources.limits.memory | string | `"128Mi"` |  |
| hostRouting.resources.requests.cpu | string | `"10m"` |  |
| hostRouting.resources.requests.memory | string | `"32Mi"` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"rclone/rclone"` |  |
| image.tag | string | `"1.76"` |  |
| replicaCount | int | `1` |  |
| resources.limits.memory | string | `"256Mi"` |  |
| resources.requests.cpu | string | `"20m"` |  |
| resources.requests.memory | string | `"64Mi"` |  |
| service.port | int | `8080` |  |
| service.type | string | `"ClusterIP"` |  |
| storage.accessKey.key | string | `""` |  |
| storage.accessKey.path | string | `""` |  |
| storage.bucket | string | `""` |  |
| storage.dirCacheTime | string | `"30s"` |  |
| storage.endpoint | string | `""` |  |
| storage.path | string | `"games/previews"` |  |
| storage.region | string | `""` |  |
| storage.secretKey.key | string | `""` |  |
| storage.secretKey.path | string | `""` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
