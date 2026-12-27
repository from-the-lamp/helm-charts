# lamp-mpfb2

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![AppVersion: 0.1.2](https://img.shields.io/badge/AppVersion-0.1.2-informational?style=flat-square)

Headless Blender MPFB2 character generation service (procedural human + clothes, GLB out) - one-off comparison against the TripoSG pipeline

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| env.blenderTimeoutS | int | `600` |  |
| fullnameOverride | string | `""` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-mpfb2"` |  |
| image.tag | string | `""` |  |
| nameOverride | string | `""` |  |
| replicaCount | int | `1` |  |
| resources.limits.cpu | string | `"2"` |  |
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
| templates/deployment.yaml | helm | 2 |
| templates/service.yaml | helm | 0 |
| templates/serviceaccount.yaml | helm | 0 |

## templates/deployment.yaml

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-mpfb2 in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment.yaml:4-13`

```
4: metadata:
5:   name: lamp-mpfb2
6:   annotations:
7:     reloader.stakater.com/auto: "true"
8:   labels:
9:     helm.sh/chart: lamp-mpfb2-0.1.0
10:     app.kubernetes.io/name: lamp-mpfb2
11:     app.kubernetes.io/instance: lamp-mpfb2
12:     app.kubernetes.io/version: "0.1.2"
13:     app.kubernetes.io/managed-by: Helm
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container mpfb2 in deployment lamp-mpfb2 (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:34-68`

```
34:         - name: mpfb2
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-mpfb2:0.1.2"
36:           imagePullPolicy: IfNotPresent
37:           securityContext:
38:             allowPrivilegeEscalation: false
39:             readOnlyRootFilesystem: true
40:             capabilities:
41:               drop: ["ALL"]
42:           env:
43:
```
