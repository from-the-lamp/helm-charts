# lamp-blender

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square) ![AppVersion: 0.2.0](https://img.shields.io/badge/AppVersion-0.2.0-informational?style=flat-square)

Live headless-Blender sessions for agents, exposed as an MCP server in Toolhive (one pod per session, scene stays in memory)

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| fullnameOverride | string | `""` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender"` |  |
| image.tag | string | `""` |  |
| nameOverride | string | `""` |  |
| networkPolicy.enabled | bool | `true` |  |
| outputPrefix | string | `"blender/out/"` |  |
| replicaCount | int | `1` |  |
| resourceQuota.enabled | bool | `true` |  |
| resourceQuota.limitsCpu | string | `"12"` |  |
| resourceQuota.limitsMemory | string | `"48Gi"` |  |
| resourceQuota.pods | string | `"10"` |  |
| resourceQuota.requestsCpu | string | `"6"` |  |
| resourceQuota.requestsMemory | string | `"24Gi"` |  |
| resources.limits.cpu | string | `"1"` |  |
| resources.limits.memory | string | `"512Mi"` |  |
| resources.requests.cpu | string | `"250m"` |  |
| resources.requests.memory | string | `"256Mi"` |  |
| service.annotations | object | `{}` |  |
| service.port | int | `8000` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| sessions.idleTimeoutS | int | `1800` |  |
| sessions.image.repository | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender"` |  |
| sessions.image.tag | string | `""` |  |
| sessions.lifetimeS | int | `28800` |  |
| sessions.maxSessions | int | `3` |  |
| sessions.podReadyTimeoutS | int | `60` |  |
| sessions.resources.cpuLimit | string | `"2"` |  |
| sessions.resources.cpuRequest | string | `"1"` |  |
| sessions.resources.ephemeralLimit | string | `"8Gi"` |  |
| sessions.resources.memoryLimit | string | `"4Gi"` |  |
| sessions.snapshotIntervalS | int | `180` |  |
| snapshotPrefix | string | `"blender/jobs/"` |  |
| storage.accessKey.property | string | `"access_key_id"` |  |
| storage.accessKey.remoteSecretKey | string | `""` |  |
| storage.bucket | string | `"from-the-lamp"` |  |
| storage.endpointUrl | string | `""` |  |
| storage.region | string | `"us-west-002"` |  |
| storage.secretKey.property | string | `"secret_access_key"` |  |
| storage.secretKey.remoteSecretKey | string | `""` |  |
| uploadPrefix | string | `"blender/in/"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
