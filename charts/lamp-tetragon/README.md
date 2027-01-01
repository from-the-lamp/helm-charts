# lamp-tetragon

![Version: 0.1.1](https://img.shields.io/badge/Version-0.1.1-informational?style=flat-square)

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
| tetragon.tetragon.enableProcessNs | bool | `false` |  |
| tetragon.tetragon.exportAllowList | string | `"{\"event_set\":[\"PROCESS_EXEC\", \"PROCESS_KPROBE\", \"PROCESS_TRACEPOINT\", \"PROCESS_LSM\"]}"` |  |
| tetragon.tetragon.exportDenyList | string | `"{\"health_check\":true}\n{\"namespace\":[\"\", \"kube-system\", \"tetragon\"]}\n{\"event_set\":[\"PROCESS_EXEC\"], \"binary_regex\":[\"^/proc/self/fd/[0-9]+$\"], \"parent_binary_regex\":[\"^/usr/bin/runc$\"]}"` |  |
| tetragon.tetragon.exportRateLimit | int | `1000` |  |
| tetragon.tetragon.fieldFilters | string | `"{\"event_set\":[\"PROCESS_EXEC\"], \"fields\":\"process.pod.pod_labels,process.pod.container.image.id,process.cap,parent.pod,parent.cap,parent.process_credentials\", \"action\":\"EXCLUDE\"}"` |  |
| tetragon.tetragon.prometheus.metricsLabelFilter | string | `"namespace,workload"` |  |
| tetragon.tetragon.prometheus.serviceMonitor.enabled | bool | `true` |  |
| tetragon.tetragon.redactionFilters | string | `"{\"redact\": [\"(?i)--(?:password|passwd|token|secret|api[-_]?key|client[-_]secret|access[-_]token)(?:\\\\s+|=)(\\\"[^\\\"]*\\\"|'[^']*'|\\\\S+)\"]}\n{\"redact\": [\"(?i)(?:PGPASSWORD|MYSQL_PWD|REDIS_PASSWORD|REDISCLI_AUTH)=(\\\"[^\\\"]*\\\"|'[^']*'|\\\\S+)\"]}\n{\"redact\": [\"(?i)Bearer\\\\s+([^\\\\s\\\"']+)\"]}"` |  |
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
