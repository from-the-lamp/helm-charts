# lamp-tetragon

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://helm.cilium.io/ | tetragon | 1.8.0 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| policies.kernelModules.enabled | bool | `true` |  |
| policies.privilegesRaise.enabled | bool | `true` |  |
| tetragon.crds.installMethod | string | `"helm"` |  |
| tetragon.export.resources.limits.memory | string | `"128Mi"` |  |
| tetragon.export.resources.requests.cpu | string | `"10m"` |  |
| tetragon.export.resources.requests.memory | string | `"32Mi"` |  |
| tetragon.tetragon.enableProcessCred | bool | `true` |  |
| tetragon.tetragon.enableProcessNs | bool | `true` |  |
| tetragon.tetragon.exportAllowList | string | `"{\"event_set\":[\"PROCESS_EXEC\", \"PROCESS_KPROBE\", \"PROCESS_TRACEPOINT\", \"PROCESS_LSM\"]}"` |  |
| tetragon.tetragon.exportDenyList | string | `"{\"health_check\":true}\n{\"namespace\":[\"\", \"kube-system\", \"tetragon\"]}"` |  |
| tetragon.tetragon.exportRateLimit | int | `1000` |  |
| tetragon.tetragon.prometheus.serviceMonitor.enabled | bool | `true` |  |
| tetragon.tetragon.resources.limits.memory | string | `"1Gi"` |  |
| tetragon.tetragon.resources.requests.cpu | string | `"50m"` |  |
| tetragon.tetragon.resources.requests.memory | string | `"256Mi"` |  |
| tetragon.tetragonOperator.prometheus.serviceMonitor.enabled | bool | `true` |  |
| tetragon.tetragonOperator.resources.limits.memory | string | `"128Mi"` |  |
| tetragon.tetragonOperator.resources.requests.cpu | string | `"10m"` |  |
| tetragon.tetragonOperator.resources.requests.memory | string | `"64Mi"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
