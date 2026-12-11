# lamp-discord-bridge

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)

Discord voice to LiveKit bridge - a bot that joins a Discord voice channel on /join, publishes the channel audio into a LiveKit room as one participant and plays the LiveKit agent's audio back

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| discordBridge.identity | string | `"discord-bridge"` |  |
| discordBridge.livekitRoom | string | `"discord"` |  |
| discordBridge.livekitUrl | string | `"ws://livekit.livekit.svc.cluster.local:80"` |  |
| discordBridge.wakeWords | string | `""` |  |
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.discordGuildIdProperty | string | `"guild_id"` |  |
| externalSecrets.discordKey | string | `"platform/discord-bridge"` |  |
| externalSecrets.discordTokenProperty | string | `"bot_token"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.livekitKey | string | `"platform/livekit"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| fullnameOverride | string | `""` |  |
| image.name | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge"` |  |
| image.pullPolicy | string | `"Always"` |  |
| image.tag | string | `"latest"` |  |
| imagePullSecret.registry | string | `"registry.gitlab.com/from-the-lamp"` |  |
| imagePullSecret.remoteKey | string | `"gitlab"` |  |
| imagePullSecret.remoteProperty | string | `"image-pull-secret"` |  |
| imagePullSecret.secretName | string | `"discord-bridge-image-pull"` |  |
| imagePullSecret.username | string | `"token"` |  |
| imagePullSecrets[0].name | string | `"discord-bridge-image-pull"` |  |
| nameOverride | string | `""` |  |
| nodeSelector | object | `{}` |  |
| podAnnotations | object | `{}` |  |
| podSecurityContext | object | `{}` |  |
| resources.limits.memory | string | `"512Mi"` |  |
| resources.requests.cpu | string | `"50m"` |  |
| resources.requests.memory | string | `"128Mi"` |  |
| securityContext | object | `{}` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| tolerations | list | `[]` |  |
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

Container 'discord-bridge' of Deployment 'lamp-discord-bridge' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'discord-bridge' of Deployment 'lamp-discord-bridge' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'discord-bridge' of 'deployment' 'lamp-discord-bridge' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0011 (LOW): CPU not limited

Container 'discord-bridge' of Deployment 'lamp-discord-bridge' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'discord-bridge' of Deployment 'lamp-discord-bridge' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0013 (MEDIUM): Image tag ":latest" used

Container 'discord-bridge' of Deployment 'lamp-discord-bridge' should specify an image tag

- Resolution: Use a specific container image tag that is not 'latest'.
- See: https://avd.aquasec.com/misconfig/ksv-0013
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'discord-bridge' of Deployment 'lamp-discord-bridge' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'discord-bridge' of Deployment 'lamp-discord-bridge' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'discord-bridge' of Deployment 'lamp-discord-bridge' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "discord-bridge" of deployment "lamp-discord-bridge" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-discord-bridge in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment.yaml:4-12`

```
4: metadata:
5:   name: lamp-discord-bridge
6:   labels:
7:     helm.sh/chart: lamp-discord-bridge-0.1.0
8:     app.kubernetes.io/name: lamp-discord-bridge
9:     app.kubernetes.io/instance: lamp-discord-bridge
10:     app.kubernetes.io/managed-by: Helm
11:   annotations:
12:     reloader.stakater.com/auto: "true"
```

### KSV-0118 (HIGH): Default security context configured

container lamp-discord-bridge in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-discord-bridge in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:27-56`

```
27:     spec:
28:       imagePullSecrets:
29:         - name: discord-bridge-image-pull
30:       serviceAccountName: lamp-discord-bridge
31:       securityContext:
32:         {}
33:       containers:
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container discord-bridge in deployment lamp-discord-bridge (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:34-56`

```
34:         - name: discord-bridge
35:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-discord-bridge:latest"
36:           imagePullPolicy: Always
37:           envFrom:
38:             - secretRef:
39:                 name: lamp-discord-bridge-env
40:           env:
41:             - name: LIVEKIT_URL
42:               value: "ws://livekit.livekit.svc.cluster.local:80"
43:
```
