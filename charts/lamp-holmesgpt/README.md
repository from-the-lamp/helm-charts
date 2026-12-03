# lamp-holmesgpt

![Version: 0.0.3](https://img.shields.io/badge/Version-0.0.3-informational?style=flat-square)

Thin wrapper around the upstream HolmesGPT chart (read-only alert/incident investigation agent)

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://robusta-charts.storage.googleapis.com | holmes | 0.49.0 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.creationPolicy | string | `"Owner"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| holmes.commonAnnotations."reloader.stakater.com/auto" | string | `"true"` |  |
| litellmKey.enabled | bool | `false` |  |
| litellmKey.property | string | `"holmesgpt_api_key"` |  |
| litellmKey.remoteSecretKey | string | `"litellm"` |  |
| litellmKey.secretName | string | `"holmes-litellm-key"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
