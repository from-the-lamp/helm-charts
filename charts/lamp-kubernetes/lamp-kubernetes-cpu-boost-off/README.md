# lamp-kubernetes-cpu-boost-off

![Version: 0.0.1](https://img.shields.io/badge/Version-0.0.1-informational?style=flat-square)

DaemonSet that disables AMD Core Performance Boost (cpufreq/boost=0) on every node to fix k10temp thermal spikes

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| image | string | `"busybox:1.36"` |  |
| resources.limits.memory | string | `"32Mi"` |  |
| resources.requests.cpu | string | `"5m"` |  |
| resources.requests.memory | string | `"16Mi"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/daemonset.yaml | helm | 17 |

## templates/daemonset.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'cpu-boost-off' of DaemonSet 'cpu-boost-off' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'cpu-boost-off' of DaemonSet 'cpu-boost-off' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'cpu-boost-off' of 'daemonset' 'cpu-boost-off' in 'kube-system' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0010 (HIGH): Access to host PID

DaemonSet 'cpu-boost-off' should not set 'spec.template.spec.hostPID' to true

- Resolution: Do not set 'spec.template.spec.hostPID' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0010
- Location: `templates/daemonset.yaml:9-51`

```
9: spec:
10:   selector:
11:     matchLabels:
12:       app: cpu-boost-off
13:   template:
14:     metadata:
15:       labels:
16:         app: cpu-boost-off
17:     spec:
18:
```

### KSV-0011 (LOW): CPU not limited

Container 'cpu-boost-off' of DaemonSet 'cpu-boost-off' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'cpu-boost-off' of DaemonSet 'cpu-boost-off' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'cpu-boost-off' of DaemonSet 'cpu-boost-off' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0017 (HIGH): Privileged

Container 'cpu-boost-off' of DaemonSet 'cpu-boost-off' should set 'securityContext.privileged' to false

- Resolution: Change 'containers[].securityContext.privileged' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0017
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'cpu-boost-off' of DaemonSet 'cpu-boost-off' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'cpu-boost-off' of DaemonSet 'cpu-boost-off' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0023 (MEDIUM): hostPath volumes mounted

DaemonSet 'cpu-boost-off' should not set 'spec.template.volumes.hostPath'

- Resolution: Do not set 'spec.volumes[*].hostPath'.
- See: https://avd.aquasec.com/misconfig/ksv-0023
- Location: `templates/daemonset.yaml:9-51`

```
9: spec:
10:   selector:
11:     matchLabels:
12:       app: cpu-boost-off
13:   template:
14:     metadata:
15:       labels:
16:         app: cpu-boost-off
17:     spec:
18:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0037 (MEDIUM): User resources should not be placed in kube-system namespace

DaemonSet 'cpu-boost-off' should not be set with 'kube-system' namespace

- Resolution: Deploy the user resources into a designated namespace which is not kube-system.
- See: https://avd.aquasec.com/misconfig/ksv-0037
- Location: `templates/daemonset.yaml:9-51`

```
9: spec:
10:   selector:
11:     matchLabels:
12:       app: cpu-boost-off
13:   template:
14:     metadata:
15:       labels:
16:         app: cpu-boost-off
17:     spec:
18:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "cpu-boost-off" of daemonset "cpu-boost-off" in "kube-system" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/daemonset.yaml:22-47`

```
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:           resources:
27:             limits:
28:               memory: 32Mi
29:             requests:
30:               cpu: 5m
31:
```

### KSV-0118 (HIGH): Default security context configured

daemonset cpu-boost-off in kube-system namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/daemonset.yaml:17-51`

```
17:     spec:
18:       hostPID: true
19:       tolerations:
20:         - operator: Exists
21:       containers:
22:         - name: cpu-boost-off
23:           image: busybox:1.36
24:           securityContext:
25:             privileged: true
26:
```

### KSV-0121 (HIGH): Kubernetes resource with disallowed volumes mounted

daemonset cpu-boost-off in kube-system namespace shouldn't have volumes set to {"/sys"}

- Resolution: Do not Set 'spec.volumes[*].hostPath.path' to any of the disallowed volumes.
- See: https://avd.aquasec.com/misconfig/ksv-0121
- Location: `templates/daemonset.yaml:9-51`

```
9: spec:
10:   selector:
11:     matchLabels:
12:       app: cpu-boost-off
13:   template:
14:     metadata:
15:       labels:
16:         app: cpu-boost-off
17:     spec:
18:
```
