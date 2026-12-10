# lamp-speaches

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)

Speaches OpenAI-compatible speech server - local speech-to-text (faster-whisper) and text-to-speech (Piper) for the voice agent, no external API

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| enableUi | bool | `false` |  |
| fullnameOverride | string | `""` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"ghcr.io/speaches-ai/speaches"` |  |
| image.tag | string | `"0.9.0-rc.3-cpu"` |  |
| logLevel | string | `"info"` |  |
| persistence.accessMode | string | `"ReadWriteOnce"` |  |
| persistence.size | string | `"10Gi"` |  |
| persistence.storageClass | string | `"local-path"` |  |
| podSecurityContext.fsGroup | int | `1000` |  |
| preloadModels[0] | string | `"Systran/faster-whisper-small"` |  |
| preloadModels[1] | string | `"speaches-ai/piper-ru_RU-irina-medium"` |  |
| replicaCount | int | `1` |  |
| resources.limits.memory | string | `"4Gi"` |  |
| resources.requests.cpu | string | `"1"` |  |
| resources.requests.memory | string | `"1Gi"` |  |
| service.port | int | `8000` |  |
| service.type | string | `"ClusterIP"` |  |
| startupProbe.failureThreshold | int | `90` |  |
| startupProbe.httpGet.path | string | `"/health"` |  |
| startupProbe.httpGet.port | string | `"http"` |  |
| startupProbe.periodSeconds | int | `10` |  |
| sttModelTtl | int | `-1` |  |
| ttsModelTtl | int | `-1` |  |
| whisper.computeType | string | `"int8"` |  |
| whisper.inferenceDevice | string | `"cpu"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/deployment.yaml | helm | 14 |
| templates/pvc.yaml | helm | 0 |
| templates/service.yaml | helm | 0 |

## templates/deployment.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'lamp-speaches' of Deployment 'lamp-speaches' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'lamp-speaches' of Deployment 'lamp-speaches' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'lamp-speaches' of 'deployment' 'lamp-speaches' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0011 (LOW): CPU not limited

Container 'lamp-speaches' of Deployment 'lamp-speaches' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'lamp-speaches' of Deployment 'lamp-speaches' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'lamp-speaches' of Deployment 'lamp-speaches' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'lamp-speaches' of Deployment 'lamp-speaches' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'lamp-speaches' of Deployment 'lamp-speaches' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "lamp-speaches" of deployment "lamp-speaches" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-speaches in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment.yaml:4-10`

```
4: metadata:
5:   name: lamp-speaches
6:   labels:
7:     helm.sh/chart: lamp-speaches-0.1.0
8:     app.kubernetes.io/name: lamp-speaches
9:     app.kubernetes.io/instance: lamp-speaches
10:     app.kubernetes.io/managed-by: Helm
```

### KSV-0118 (HIGH): Default security context configured

container lamp-speaches in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container lamp-speaches in deployment lamp-speaches (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:28-72`

```
28:         - name: lamp-speaches
29:           image: "ghcr.io/speaches-ai/speaches:0.9.0-rc.3-cpu"
30:           imagePullPolicy: IfNotPresent
31:           env:
32:             - name: PRELOAD_MODELS
33:               value: "[\"Systran/faster-whisper-small\",\"speaches-ai/piper-ru_RU-irina-medium\"]"
34:             - name: STT_MODEL_TTL
35:               value: "-1"
36:             - name: TTS_MODEL_TTL
37:
```
