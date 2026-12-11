# lamp-supertonic-server

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)

Supertonic 3 text-to-speech behind an OpenAI-compatible /v1/audio/speech endpoint - local CPU inference for the voice agent, weights baked into the image, no external API

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| fullnameOverride | string | `""` |  |
| image.name | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server"` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.tag | string | `"0.1.0"` |  |
| imagePullSecret.registry | string | `"registry.gitlab.com/from-the-lamp"` |  |
| imagePullSecret.remoteKey | string | `"gitlab"` |  |
| imagePullSecret.remoteProperty | string | `"image-pull-secret"` |  |
| imagePullSecret.secretName | string | `"supertonic-server-image-pull"` |  |
| imagePullSecret.username | string | `"token"` |  |
| imagePullSecrets[0].name | string | `"supertonic-server-image-pull"` |  |
| metrics.serviceMonitor.enabled | bool | `false` |  |
| metrics.serviceMonitor.interval | string | `"30s"` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| podSecurityContext.runAsGroup | int | `10001` |  |
| podSecurityContext.runAsNonRoot | bool | `true` |  |
| podSecurityContext.runAsUser | int | `10001` |  |
| replicaCount | int | `1` |  |
| resources.limits.memory | string | `"2Gi"` |  |
| resources.requests.cpu | string | `"2"` |  |
| resources.requests.memory | string | `"1Gi"` |  |
| service.port | int | `8000` |  |
| service.type | string | `"ClusterIP"` |  |
| startupProbe.failureThreshold | int | `24` |  |
| startupProbe.httpGet.path | string | `"/healthz"` |  |
| startupProbe.httpGet.port | string | `"http"` |  |
| startupProbe.periodSeconds | int | `5` |  |
| supertonic.defaultLang | string | `"ru"` |  |
| supertonic.defaultSpeed | float | `1.05` |  |
| supertonic.defaultTotalSteps | int | `8` |  |
| supertonic.defaultVoice | string | `"M3"` |  |
| supertonic.intraOpThreads | int | `4` |  |
| supertonic.logLevel | string | `"info"` |  |
| supertonic.maxConcurrentSynth | int | `1` |  |
| tolerations | list | `[]` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/deployment.yaml | helm | 10 |
| templates/imagepullsecret.yaml | helm | 0 |
| templates/service.yaml | helm | 0 |

## templates/deployment.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'lamp-supertonic-server' of Deployment 'lamp-supertonic-server' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'lamp-supertonic-server' of Deployment 'lamp-supertonic-server' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'lamp-supertonic-server' of 'deployment' 'lamp-supertonic-server' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```

### KSV-0011 (LOW): CPU not limited

Container 'lamp-supertonic-server' of Deployment 'lamp-supertonic-server' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'lamp-supertonic-server' of Deployment 'lamp-supertonic-server' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "lamp-supertonic-server" of deployment "lamp-supertonic-server" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-supertonic-server in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment.yaml:4-10`

```
4: metadata:
5:   name: lamp-supertonic-server
6:   labels:
7:     helm.sh/chart: lamp-supertonic-server-0.1.0
8:     app.kubernetes.io/name: lamp-supertonic-server
9:     app.kubernetes.io/instance: lamp-supertonic-server
10:     app.kubernetes.io/managed-by: Helm
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container lamp-supertonic-server in deployment lamp-supertonic-server (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:30-71`

```
30:         - name: lamp-supertonic-server
31:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-supertonic-server:0.1.0"
32:           imagePullPolicy: IfNotPresent
33:           env:
34:             - name: SUPERTONIC_DEFAULT_VOICE
35:               value: "M3"
36:             - name: SUPERTONIC_DEFAULT_LANG
37:               value: "ru"
38:             - name: SUPERTONIC_DEFAULT_SPEED
39:
```
