# lamp-istio-gateway

![Version: 0.0.4](https://img.shields.io/badge/Version-0.0.4-informational?style=flat-square)

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| addresses | list | `[]` |  |
| affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution.nodeSelectorTerms[0].matchExpressions[0].key | string | `"istio-gateway"` |  |
| affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution.nodeSelectorTerms[0].matchExpressions[0].operator | string | `"In"` |  |
| affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution.nodeSelectorTerms[0].matchExpressions[0].values[0] | string | `"true"` |  |
| certificateIssuer.group | string | `"cert-manager.k8s.cloudflare.com"` |  |
| certificateIssuer.kind | string | `"ClusterOriginIssuer"` |  |
| certificateIssuer.name | string | `"cloudflare-origin-ca-issuer"` |  |
| certificates | list | `[]` |  |
| gatewayClassName | string | `"istio"` |  |
| listeners[0].allowedRoutes.namespaces.from | string | `"All"` |  |
| listeners[0].name | string | `"http"` |  |
| listeners[0].port | int | `80` |  |
| listeners[0].protocol | string | `"HTTP"` |  |
| listeners[1].allowedRoutes.namespaces.from | string | `"All"` |  |
| listeners[1].name | string | `"https"` |  |
| listeners[1].port | int | `443` |  |
| listeners[1].protocol | string | `"HTTPS"` |  |
| monitoring.enabled | bool | `false` |  |
| name | string | `"istio-gateway"` |  |
| replicas | int | `1` |  |
| service.annotations | object | `{}` |  |
| service.spec | object | `{}` |  |
| tolerations | list | `[]` |  |
| topologySpreadConstraints | list | `[]` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/gateway-config.yaml | helm | 1 |
| templates/gateway.yaml | helm | 0 |

## templates/gateway-config.yaml

### KSV-01010 (MEDIUM): ConfigMap with sensitive content

ConfigMap 'istio-gateway-config' in 'default' namespace stores sensitive contents in key(s) or value(s) '{"              - key"}'

- Resolution: Remove sensitive content from configMap data value
- See: https://avd.aquasec.com/misconfig/ksv-01010
