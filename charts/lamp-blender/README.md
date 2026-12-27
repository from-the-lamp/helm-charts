# lamp-blender

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![AppVersion: 0.1.0](https://img.shields.io/badge/AppVersion-0.1.0-informational?style=flat-square)

Headless Blender optimization/export service (decimate + material sanity pass, GLB in/out)

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| env.blenderTimeoutS | int | `600` |  |
| env.maxUploadMB | int | `200` |  |
| fullnameOverride | string | `""` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender"` |  |
| image.tag | string | `""` |  |
| nameOverride | string | `""` |  |
| replicaCount | int | `1` |  |
| resources.limits.memory | string | `"2Gi"` |  |
| resources.requests.cpu | string | `"100m"` |  |
| resources.requests.memory | string | `"512Mi"` |  |
| service.annotations | object | `{}` |  |
| service.port | int | `8000` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/deployment.yaml | helm | 8 |
| templates/service.yaml | helm | 0 |
| templates/serviceaccount.yaml | helm | 0 |

## templates/deployment.yaml

### KSV-0011 (LOW): CPU not limited

Container 'blender' of Deployment 'lamp-blender' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment.yaml:30-59`

```
30:         - name: blender
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           securityContext:
34:             allowPrivilegeEscalation: false
35:             capabilities:
36:               drop: ["ALL"]
37:           env:
38:             - name: MAX_UPLOAD_MB
39:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'blender' of Deployment 'lamp-blender' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment.yaml:30-59`

```
30:         - name: blender
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           securityContext:
34:             allowPrivilegeEscalation: false
35:             capabilities:
36:               drop: ["ALL"]
37:           env:
38:             - name: MAX_UPLOAD_MB
39:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'blender' of Deployment 'lamp-blender' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment.yaml:30-59`

```
30:         - name: blender
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           securityContext:
34:             allowPrivilegeEscalation: false
35:             capabilities:
36:               drop: ["ALL"]
37:           env:
38:             - name: MAX_UPLOAD_MB
39:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'blender' of Deployment 'lamp-blender' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment.yaml:30-59`

```
30:         - name: blender
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           securityContext:
34:             allowPrivilegeEscalation: false
35:             capabilities:
36:               drop: ["ALL"]
37:           env:
38:             - name: MAX_UPLOAD_MB
39:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment.yaml:30-59`

```
30:         - name: blender
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           securityContext:
34:             allowPrivilegeEscalation: false
35:             capabilities:
36:               drop: ["ALL"]
37:           env:
38:             - name: MAX_UPLOAD_MB
39:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "blender" of deployment "lamp-blender" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment.yaml:30-59`

```
30:         - name: blender
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           securityContext:
34:             allowPrivilegeEscalation: false
35:             capabilities:
36:               drop: ["ALL"]
37:           env:
38:             - name: MAX_UPLOAD_MB
39:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-blender in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment.yaml:4-13`

```
4: metadata:
5:   name: lamp-blender
6:   annotations:
7:     reloader.stakater.com/auto: "true"
8:   labels:
9:     helm.sh/chart: lamp-blender-0.1.0
10:     app.kubernetes.io/name: lamp-blender
11:     app.kubernetes.io/instance: lamp-blender
12:     app.kubernetes.io/version: "0.1.0"
13:     app.kubernetes.io/managed-by: Helm
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container blender in deployment lamp-blender (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:30-59`

```
30:         - name: blender
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-blender:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           securityContext:
34:             allowPrivilegeEscalation: false
35:             capabilities:
36:               drop: ["ALL"]
37:           env:
38:             - name: MAX_UPLOAD_MB
39:
```
