# lamp-generic-device-plugin

![Version: 0.0.4](https://img.shields.io/badge/Version-0.0.4-informational?style=flat-square)

DaemonSet (squat/generic-device-plugin) exposing host devices such as the AMD GPU render node to pods via the Kubernetes Device Plugin API, without workload pods needing privileged

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| devices[0].groups[0].count | int | `4` |  |
| devices[0].groups[0].paths[0].path | string | `"/dev/dri/renderD128"` |  |
| devices[0].name | string | `"dri"` |  |
| devices[1].groups[0].count | int | `4` |  |
| devices[1].groups[0].paths[0].path | string | `"/dev/kfd"` |  |
| devices[1].name | string | `"kfd"` |  |
| image.repository | string | `"ghcr.io/squat/generic-device-plugin"` |  |
| image.tag | string | `"0.3.0"` |  |
| resources.limits.memory | string | `"32Mi"` |  |
| resources.requests.cpu | string | `"10m"` |  |
| resources.requests.memory | string | `"16Mi"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/daemonset.yaml | helm | 8 |

## templates/daemonset.yaml

### KSV-0011 (LOW): CPU not limited

Container 'generic-device-plugin' of DaemonSet 'generic-device-plugin' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/daemonset.yaml:22-46`

```
22:         - name: generic-device-plugin
23:           image: "ghcr.io/squat/generic-device-plugin:0.3.0"
24:           args:
25:             - --log-level=debug
26:             - --plugin-directory=/var/lib/kubelet/device-plugins
27:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/dri/renderD128"}]}],"name":"dri"}
28:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/kfd"}]}],"name":"kfd"}
29:           securityContext:
30:             allowPrivilegeEscalation: false
31:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'generic-device-plugin' of DaemonSet 'generic-device-plugin' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/daemonset.yaml:22-46`

```
22:         - name: generic-device-plugin
23:           image: "ghcr.io/squat/generic-device-plugin:0.3.0"
24:           args:
25:             - --log-level=debug
26:             - --plugin-directory=/var/lib/kubelet/device-plugins
27:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/dri/renderD128"}]}],"name":"dri"}
28:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/kfd"}]}],"name":"kfd"}
29:           securityContext:
30:             allowPrivilegeEscalation: false
31:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'generic-device-plugin' of DaemonSet 'generic-device-plugin' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/daemonset.yaml:22-46`

```
22:         - name: generic-device-plugin
23:           image: "ghcr.io/squat/generic-device-plugin:0.3.0"
24:           args:
25:             - --log-level=debug
26:             - --plugin-directory=/var/lib/kubelet/device-plugins
27:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/dri/renderD128"}]}],"name":"dri"}
28:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/kfd"}]}],"name":"kfd"}
29:           securityContext:
30:             allowPrivilegeEscalation: false
31:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'generic-device-plugin' of DaemonSet 'generic-device-plugin' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/daemonset.yaml:22-46`

```
22:         - name: generic-device-plugin
23:           image: "ghcr.io/squat/generic-device-plugin:0.3.0"
24:           args:
25:             - --log-level=debug
26:             - --plugin-directory=/var/lib/kubelet/device-plugins
27:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/dri/renderD128"}]}],"name":"dri"}
28:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/kfd"}]}],"name":"kfd"}
29:           securityContext:
30:             allowPrivilegeEscalation: false
31:
```

### KSV-0023 (MEDIUM): hostPath volumes mounted

DaemonSet 'generic-device-plugin' should not set 'spec.template.volumes.hostPath'

- Resolution: Do not set 'spec.volumes[*].hostPath'.
- See: https://avd.aquasec.com/misconfig/ksv-0023
- Location: `templates/daemonset.yaml:9-53`

```
9: spec:
10:   selector:
11:     matchLabels:
12:       app: generic-device-plugin
13:   template:
14:     metadata:
15:       labels:
16:         app: generic-device-plugin
17:     spec:
18:
```

### KSV-0118 (HIGH): Default security context configured

daemonset generic-device-plugin in generic-device-plugin namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/daemonset.yaml:17-53`

```
17:     spec:
18:       priorityClassName: system-node-critical
19:       tolerations:
20:         - operator: Exists
21:       containers:
22:         - name: generic-device-plugin
23:           image: "ghcr.io/squat/generic-device-plugin:0.3.0"
24:           args:
25:             - --log-level=debug
26:
```

### KSV-0121 (HIGH): Kubernetes resource with disallowed volumes mounted

daemonset generic-device-plugin in generic-device-plugin namespace shouldn't have volumes set to {"/dev"}

- Resolution: Do not Set 'spec.volumes[*].hostPath.path' to any of the disallowed volumes.
- See: https://avd.aquasec.com/misconfig/ksv-0121
- Location: `templates/daemonset.yaml:9-53`

```
9: spec:
10:   selector:
11:     matchLabels:
12:       app: generic-device-plugin
13:   template:
14:     metadata:
15:       labels:
16:         app: generic-device-plugin
17:     spec:
18:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container generic-device-plugin in daemonset generic-device-plugin (namespace: generic-device-plugin) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/daemonset.yaml:22-46`

```
22:         - name: generic-device-plugin
23:           image: "ghcr.io/squat/generic-device-plugin:0.3.0"
24:           args:
25:             - --log-level=debug
26:             - --plugin-directory=/var/lib/kubelet/device-plugins
27:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/dri/renderD128"}]}],"name":"dri"}
28:             - --device={"groups":[{"count":4,"paths":[{"path":"/dev/kfd"}]}],"name":"kfd"}
29:           securityContext:
30:             allowPrivilegeEscalation: false
31:
```
