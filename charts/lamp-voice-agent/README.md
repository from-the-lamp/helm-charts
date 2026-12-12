# lamp-voice-agent

![Version: 0.4.3](https://img.shields.io/badge/Version-0.4.3-informational?style=flat-square)

LiveKit Agents voice worker - joins a LiveKit room, uses an OpenAI-compatible speech server for STT/TTS and LiteLLM for the LLM, and gives the LLM the tools of a scoped Toolhive vMCP endpoint

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.litellmKey | string | `"platform/litellm"` |  |
| externalSecrets.livekitKey | string | `"platform/livekit"` |  |
| externalSecrets.mcpClientSecretKey | string | `"platform/toolhive"` |  |
| externalSecrets.mcpClientSecretProperty | string | `"voice-agent.client-secret"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| fullnameOverride | string | `""` |  |
| image.name | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent"` |  |
| image.pullPolicy | string | `"Always"` |  |
| image.tag | string | `"latest"` |  |
| imagePullSecret.registry | string | `"registry.gitlab.com/from-the-lamp"` |  |
| imagePullSecret.remoteKey | string | `"gitlab"` |  |
| imagePullSecret.remoteProperty | string | `"image-pull-secret"` |  |
| imagePullSecret.secretName | string | `"voice-agent-image-pull"` |  |
| imagePullSecret.username | string | `"token"` |  |
| imagePullSecrets[0].name | string | `"voice-agent-image-pull"` |  |
| livenessProbe.enabled | bool | `false` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| podAnnotations | object | `{}` |  |
| podSecurityContext | object | `{}` |  |
| readinessProbe.enabled | bool | `false` |  |
| replicaCount | int | `1` |  |
| resources.limits.memory | string | `"1024Mi"` |  |
| resources.requests.cpu | string | `"200m"` |  |
| resources.requests.memory | string | `"512Mi"` |  |
| securityContext | object | `{}` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| tolerations | list | `[]` |  |
| voiceAgent.ambientContextTurns | int | `0` |  |
| voiceAgent.avoidRecentOpeners | int | `0` |  |
| voiceAgent.greetingInstructions | string | `""` |  |
| voiceAgent.historyMaxItems | int | `0` |  |
| voiceAgent.litellmBaseUrl | string | `"http://litellm.litellm.svc.cluster.local:4000/v1"` |  |
| voiceAgent.litellmFallbackModel | string | `"openai/gpt-oss-120b"` |  |
| voiceAgent.litellmModel | string | `"gemma-4-26b-a4b-it"` |  |
| voiceAgent.livekitUrl | string | `"ws://livekit.livekit.svc.cluster.local:80"` |  |
| voiceAgent.llmMaxCompletionTokens | int | `0` |  |
| voiceAgent.llmReasoningEffort | string | `""` |  |
| voiceAgent.llmTemperature | string | `""` |  |
| voiceAgent.llmTopP | string | `""` |  |
| voiceAgent.mcpClientId | string | `""` |  |
| voiceAgent.mcpServerUrl | string | `""` |  |
| voiceAgent.mcpTokenUrl | string | `""` |  |
| voiceAgent.preemptiveGeneration | bool | `false` |  |
| voiceAgent.responseModes | list | `[]` |  |
| voiceAgent.speechBaseUrl | string | `"http://speaches.speaches.svc.cluster.local:8000/v1"` |  |
| voiceAgent.sttLanguage | string | `"ru"` |  |
| voiceAgent.sttModel | string | `"Systran/faster-whisper-small"` |  |
| voiceAgent.systemPrompt | string | `""` |  |
| voiceAgent.ttsBaseUrl | string | `""` |  |
| voiceAgent.ttsModel | string | `"speaches-ai/piper-ru_RU-irina-medium"` |  |
| voiceAgent.ttsReplacements | object | `{}` |  |
| voiceAgent.ttsSampleRate | int | `22050` |  |
| voiceAgent.ttsSpeed | float | `1` |  |
| voiceAgent.ttsStressDb | string | `""` |  |
| voiceAgent.ttsStressOverrides | object | `{}` |  |
| voiceAgent.ttsVoice | string | `"irina"` |  |
| voiceAgent.wakeWordInterrupt | bool | `true` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/deployment.yaml | helm | 16 |
| templates/imagepullsecret.yaml | helm | 0 |
| templates/secret.yaml | helm | 0 |
| templates/serviceaccount.yaml | helm | 0 |

## templates/deployment.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'voice-agent' of Deployment 'lamp-voice-agent' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'voice-agent' of Deployment 'lamp-voice-agent' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'voice-agent' of 'deployment' 'lamp-voice-agent' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0011 (LOW): CPU not limited

Container 'voice-agent' of Deployment 'lamp-voice-agent' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'voice-agent' of Deployment 'lamp-voice-agent' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0013 (MEDIUM): Image tag ":latest" used

Container 'voice-agent' of Deployment 'lamp-voice-agent' should specify an image tag

- Resolution: Use a specific container image tag that is not 'latest'.
- See: https://avd.aquasec.com/misconfig/ksv-0013
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'voice-agent' of Deployment 'lamp-voice-agent' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'voice-agent' of Deployment 'lamp-voice-agent' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'voice-agent' of Deployment 'lamp-voice-agent' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "voice-agent" of deployment "lamp-voice-agent" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-voice-agent in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment.yaml:4-12`

```
4: metadata:
5:   name: lamp-voice-agent
6:   labels:
7:     helm.sh/chart: lamp-voice-agent-0.4.3
8:     app.kubernetes.io/name: lamp-voice-agent
9:     app.kubernetes.io/instance: lamp-voice-agent
10:     app.kubernetes.io/managed-by: Helm
11:   annotations:
12:     reloader.stakater.com/auto: "true"
```

### KSV-0118 (HIGH): Default security context configured

container lamp-voice-agent in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-voice-agent in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:25-96`

```
25:     spec:
26:       imagePullSecrets:
27:         - name: voice-agent-image-pull
28:       serviceAccountName: lamp-voice-agent
29:       securityContext:
30:         {}
31:       containers:
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container voice-agent in deployment lamp-voice-agent (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:32-96`

```
32:         - name: voice-agent
33:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-voice-agent:latest"
34:           imagePullPolicy: Always
35:           envFrom:
36:             - secretRef:
37:                 name: lamp-voice-agent-env
38:           env:
39:             - name: LIVEKIT_URL
40:               value: "ws://livekit.livekit.svc.cluster.local:80"
41:
```
