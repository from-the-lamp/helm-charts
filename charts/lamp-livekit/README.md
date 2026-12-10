# lamp-livekit

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)

LiveKit WebRTC SFU - real-time media transport for the voice-agent bridge to mcp-from-the-lamp

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://helm.livekit.io | livekit-server | 1.11.0 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| externalSecrets.vaultKey | string | `"platform/livekit"` |  |
| livekit-server.livekit.key_file | string | `"keys.yaml"` |  |
| livekit-server.livekit.rtc.port_range_end | int | `50100` |  |
| livekit-server.livekit.rtc.port_range_start | int | `50000` |  |
| livekit-server.livekit.rtc.tcp_port | int | `7881` |  |
| livekit-server.livekit.rtc.use_external_ip | bool | `false` |  |
| livekit-server.loadBalancer.type | string | `"disable"` |  |
| livekit-server.replicaCount | int | `1` |  |
| livekit-server.resources.limits.memory | string | `"512Mi"` |  |
| livekit-server.resources.requests.cpu | string | `"100m"` |  |
| livekit-server.resources.requests.memory | string | `"256Mi"` |  |
| livekit-server.storeKeysInSecret.enabled | bool | `true` |  |
| livekit-server.storeKeysInSecret.existingSecret | string | `"lamp-livekit-keys"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
