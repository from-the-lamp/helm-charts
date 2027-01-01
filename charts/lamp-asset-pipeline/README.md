# lamp-asset-pipeline

![Version: 0.1.1](https://img.shields.io/badge/Version-0.1.1-informational?style=flat-square) ![AppVersion: 0.1.0](https://img.shields.io/badge/AppVersion-0.1.0-informational?style=flat-square)

Worker that turns Kitsu concept art into reviewed game assets (ComfyUI generation, headless Blender post-processing, B2 storage)

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| comfyui.url | string | `""` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| fullnameOverride | string | `""` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-asset-pipeline"` |  |
| image.tag | string | `""` |  |
| kitsu.host | string | `""` |  |
| kitsu.project | string | `""` |  |
| kitsu.taskType | string | `"Modeling"` |  |
| kitsu.token.property | string | `"kitsu_bot_token"` |  |
| kitsu.token.remoteSecretKey | string | `""` |  |
| metrics.serviceMonitor.enabled | bool | `false` |  |
| metrics.serviceMonitor.interval | string | `"30s"` |  |
| nameOverride | string | `""` |  |
| persistence.accessMode | string | `"ReadWriteOnce"` |  |
| persistence.size | string | `"10Gi"` |  |
| persistence.storageClass | string | `"local-path"` |  |
| replicaCount | int | `1` |  |
| resources.limits.cpu | string | `"6"` |  |
| resources.limits.memory | string | `"6Gi"` |  |
| resources.requests.cpu | string | `"200m"` |  |
| resources.requests.memory | string | `"1Gi"` |  |
| service.annotations | object | `{}` |  |
| service.port | int | `8000` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| storage.accessKey.property | string | `"access_key_id"` |  |
| storage.accessKey.remoteSecretKey | string | `""` |  |
| storage.bucket | string | `""` |  |
| storage.endpoint | string | `""` |  |
| storage.prefix | string | `"games/assets"` |  |
| storage.region | string | `""` |  |
| storage.secretKey.property | string | `"secret_access_key"` |  |
| storage.secretKey.remoteSecretKey | string | `""` |  |
| worker.blenderTimeoutS | int | `1800` |  |
| worker.maxAttempts | int | `3` |  |
| worker.pollSeconds | int | `20` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
