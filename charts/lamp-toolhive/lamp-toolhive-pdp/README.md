# lamp-toolhive-pdp

![Version: 0.3.0](https://img.shields.io/badge/Version-0.3.0-informational?style=flat-square)

Human-in-the-loop policy decision point for ToolHive httpv1 authorization - holds a tool call until a person approves or denies it through the Hermes hitl plugin

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| authzConfig.includeArgs | bool | `true` |  |
| authzConfig.name | string | `"toolhive-pdp-authz"` |  |
| authzConfig.timeoutSeconds | int | `58` |  |
| decisionTimeoutSeconds | int | `50` |  |
| externalSecrets.creationPolicy | string | `"Owner"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"5m"` |  |
| grantTtlSeconds | int | `900` |  |
| hermes.apiKey.key | string | `""` |  |
| hermes.apiKey.property | string | `""` |  |
| hermes.url | string | `""` |  |
| image.name | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-toolhive-pdp"` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.tag | string | `"0.3.0"` |  |
| maxPending | int | `5` |  |
| name | string | `"toolhive-pdp"` |  |
| resources.limits.memory | string | `"64Mi"` |  |
| resources.requests.cpu | string | `"5m"` |  |
| resources.requests.memory | string | `"16Mi"` |  |
| rules.default | string | `"ask"` |  |
| rules.rules | list | `[]` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
