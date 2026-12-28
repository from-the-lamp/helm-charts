# lamp-litellm

![Version: 0.9.9](https://img.shields.io/badge/Version-0.9.9-informational?style=flat-square)

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| oci://ghcr.io/berriai | litellm-helm | 1.83.14-stable.patch.2 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| alerts.enabled | bool | `false` |  |
| chatgptAccountMode | string | `"single"` |  |
| chatgptAccounts[0].authFile | string | `"/var/lib/litellm/chatgpt-auth/chatgpt-auth.json"` |  |
| chatgptAccounts[0].name | string | `"primary"` |  |
| chatgptAccounts[0].oldFile | string | `"/var/lib/litellm/chatgpt-auth/auth.json"` |  |
| chatgptAuthPersistence.size | string | `"64Mi"` |  |
| chatgptAuthPersistence.storageClass | string | `"hcloud-volumes"` |  |
| chatgptImageModels[0] | string | `"gpt-image-2"` |  |
| chatgptModels[0] | string | `"gpt-5.6-terra"` |  |
| chatgptModels[1] | string | `"gpt-5.6-luna"` |  |
| claudeApiKeys[0].envVar | string | `"ANTHROPIC_API_KEY"` |  |
| claudeApiKeys[0].name | string | `"djinn"` |  |
| claudeApiKeys[0].remoteRef.key | string | `"litellm"` |  |
| claudeApiKeys[0].remoteRef.property | string | `"claude_api.token-djinn"` |  |
| claudeApiKeys[0].secretName | string | `"litellm-claude-djinn"` |  |
| claudeApiKeys[1].envVar | string | `"ANTHROPIC_API_KEY_MORRA"` |  |
| claudeApiKeys[1].name | string | `"morra"` |  |
| claudeApiKeys[1].remoteRef.key | string | `"litellm"` |  |
| claudeApiKeys[1].remoteRef.property | string | `"claude_api.token-morra"` |  |
| claudeApiKeys[1].secretName | string | `"litellm-claude-morra"` |  |
| claudeModels[0] | string | `"claude-opus-5"` |  |
| claudeModels[1] | string | `"claude-sonnet-5"` |  |
| claudeModels[2] | string | `"claude-haiku-4-5-20251001"` |  |
| dashboard.enabled | bool | `false` |  |
| deepseekApiKey.remoteRef.key | string | `"litellm"` |  |
| deepseekApiKey.remoteRef.property | string | `"deepseek_api_key"` |  |
| deepseekApiKey.secretName | string | `"litellm-deepseek"` |  |
| deepseekModels[0] | string | `"deepseek-v4-flash"` |  |
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| fallbackTail | list | `[]` |  |
| geminiApiKey.remoteRef.key | string | `"litellm"` |  |
| geminiApiKey.remoteRef.property | string | `"gemini_api_key"` |  |
| geminiApiKey.secretName | string | `"litellm-gemini"` |  |
| geminiImageModels | list | `[]` |  |
| groqApiKey.remoteRef.key | string | `"litellm"` |  |
| groqApiKey.remoteRef.property | string | `"groq_api_key"` |  |
| groqApiKey.secretName | string | `"litellm-groq"` |  |
| groqChatModels | list | `[]` |  |
| imagePullSecret.registry | string | `"registry.gitlab.com/from-the-lamp"` |  |
| imagePullSecret.remoteKey | string | `"gitlab"` |  |
| imagePullSecret.remoteProperty | string | `"image-pull-secret"` |  |
| imagePullSecret.secretName | string | `"litellm-image-pull"` |  |
| imagePullSecret.username | string | `"token"` |  |
| langfuse.enabled | bool | `true` |  |
| langfuse.host | string | `"https://langfuse.from-the-lamp.work"` |  |
| langfuse.remoteRef.key | string | `"langfuse"` |  |
| langfuse.remoteRef.publicKeyProperty | string | `"init.project-public-key"` |  |
| langfuse.remoteRef.secretKeyProperty | string | `"init.project-secret-key"` |  |
| langfuse.secretName | string | `"litellm-langfuse"` |  |
| litellm-helm.db.deployStandalone | bool | `false` |  |
| litellm-helm.db.useExisting | bool | `false` |  |
| litellm-helm.deploymentAnnotations."reloader.stakater.com/auto" | string | `"true"` |  |
| litellm-helm.envVars.CHATGPT_AUTH_FILE | string | `"chatgpt-auth.json"` |  |
| litellm-helm.envVars.CHATGPT_TOKEN_DIR | string | `"/var/lib/litellm/chatgpt-auth"` |  |
| litellm-helm.envVars.JSON_LOGS | string | `"true"` |  |
| litellm-helm.envVars.LANGFUSE_HOST | string | `"https://langfuse.from-the-lamp.work"` |  |
| litellm-helm.envVars.LITELLM_LOG | string | `"WARNING"` |  |
| litellm-helm.envVars.LITELLM_MODE | string | `"PRODUCTION"` |  |
| litellm-helm.envVars.OTEL_EXPORTER_OTLP_ENDPOINT | string | `"http://tempo-distributor.tempo.svc.cluster.local:4318"` |  |
| litellm-helm.environmentSecrets[0] | string | `"litellm-deepseek"` |  |
| litellm-helm.environmentSecrets[1] | string | `"litellm-groq"` |  |
| litellm-helm.environmentSecrets[2] | string | `"litellm-claude-djinn"` |  |
| litellm-helm.environmentSecrets[3] | string | `"litellm-claude-morra"` |  |
| litellm-helm.environmentSecrets[4] | string | `"litellm-gemini"` |  |
| litellm-helm.environmentSecrets[5] | string | `"litellm-postgres-secret"` |  |
| litellm-helm.environmentSecrets[6] | string | `"litellm-salt"` |  |
| litellm-helm.environmentSecrets[7] | string | `"litellm-openrouter"` |  |
| litellm-helm.environmentSecrets[8] | string | `"litellm-langfuse"` |  |
| litellm-helm.extraInitContainers[0].command[0] | string | `"python3"` |  |
| litellm-helm.extraInitContainers[0].command[1] | string | `"/scripts/migrate-chatgpt-auth.py"` |  |
| litellm-helm.extraInitContainers[0].image | string | `"ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799"` |  |
| litellm-helm.extraInitContainers[0].name | string | `"migrate-chatgpt-auth"` |  |
| litellm-helm.extraInitContainers[0].volumeMounts[0].mountPath | string | `"/var/lib/litellm/chatgpt-auth"` |  |
| litellm-helm.extraInitContainers[0].volumeMounts[0].name | string | `"chatgpt-auth-persistent"` |  |
| litellm-helm.extraInitContainers[0].volumeMounts[1].mountPath | string | `"/scripts"` |  |
| litellm-helm.extraInitContainers[0].volumeMounts[1].name | string | `"chatgpt-migrate-script"` |  |
| litellm-helm.image.pullPolicy | string | `"Always"` |  |
| litellm-helm.image.repository | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm"` |  |
| litellm-helm.image.tag | string | `"1.0.18"` |  |
| litellm-helm.imagePullSecrets[0].name | string | `"litellm-image-pull"` |  |
| litellm-helm.livenessProbe.timeoutSeconds | int | `5` |  |
| litellm-helm.masterkeySecretKey | string | `"masterkey"` |  |
| litellm-helm.masterkeySecretName | string | `"litellm-masterkey"` |  |
| litellm-helm.migrationJob.enabled | bool | `false` |  |
| litellm-helm.proxyConfigMap.create | bool | `false` |  |
| litellm-helm.proxyConfigMap.key | string | `"config.yaml"` |  |
| litellm-helm.proxyConfigMap.name | string | `"litellm-proxy-config"` |  |
| litellm-helm.readinessProbe.timeoutSeconds | int | `5` |  |
| litellm-helm.replicaCount | int | `1` |  |
| litellm-helm.resources.limits.memory | string | `"3Gi"` |  |
| litellm-helm.resources.requests.cpu | string | `"100m"` |  |
| litellm-helm.resources.requests.memory | string | `"1280Mi"` |  |
| litellm-helm.service.port | int | `4000` |  |
| litellm-helm.service.type | string | `"ClusterIP"` |  |
| litellm-helm.strategy.rollingUpdate.maxSurge | int | `1` |  |
| litellm-helm.strategy.rollingUpdate.maxUnavailable | int | `0` |  |
| litellm-helm.strategy.type | string | `"RollingUpdate"` |  |
| litellm-helm.volumeMounts[0].mountPath | string | `"/var/lib/litellm/chatgpt-auth"` |  |
| litellm-helm.volumeMounts[0].name | string | `"chatgpt-auth-persistent"` |  |
| litellm-helm.volumes[0].name | string | `"chatgpt-auth-persistent"` |  |
| litellm-helm.volumes[0].persistentVolumeClaim.claimName | string | `"litellm-codex-auth-persistent"` |  |
| litellm-helm.volumes[1].configMap.name | string | `"litellm-chatgpt-migrate"` |  |
| litellm-helm.volumes[1].name | string | `"chatgpt-migrate-script"` |  |
| localOpenAICompatibleServers | list | `[]` |  |
| masterKey.remoteRef.key | string | `"litellm"` |  |
| masterKey.remoteRef.property | string | `"master_key"` |  |
| masterKey.secretName | string | `"litellm-masterkey"` |  |
| metrics.enabled | bool | `false` |  |
| modelFallbacks.claude-sonnet-5[0] | string | `"gpt-5.6-terra"` |  |
| modelTiers | object | `{}` |  |
| openrouterApiKey.remoteRef.key | string | `"litellm"` |  |
| openrouterApiKey.remoteRef.property | string | `"openrouter.api_key"` |  |
| openrouterApiKey.secretName | string | `"litellm-openrouter"` |  |
| openrouterModels | list | `[]` |  |
| otel.enabled | bool | `true` |  |
| postgres.database | string | `"litellm"` |  |
| postgres.enabled | bool | `true` |  |
| postgres.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| postgres.passwordProperty | string | `"users.litellm.password"` |  |
| postgres.port | int | `5432` |  |
| postgres.remoteSecretKey | string | `"postgres"` |  |
| postgres.secretName | string | `"litellm-postgres-secret"` |  |
| postgres.user | string | `"litellm"` |  |
| proxyConfigMap.key | string | `"config.yaml"` |  |
| proxyConfigMap.name | string | `"litellm-proxy-config"` |  |
| saltKey.remoteRef.key | string | `"litellm"` |  |
| saltKey.remoteRef.property | string | `"salt_key"` |  |
| saltKey.secretName | string | `"litellm-salt"` |  |
| whisperModels[0] | string | `"whisper-large-v3"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| charts/litellm-helm/templates/deployment.yaml | helm | 31 |
| charts/litellm-helm/templates/service.yaml | helm | 0 |
| templates/configmap-chatgpt-migrate.yaml | kubernetes | 0 |
| templates/configmap-litellm-config.yaml | helm | 1 |
| templates/externalsecret-claude.yaml | helm | 0 |
| templates/externalsecret-deepseek.yaml | helm | 0 |
| templates/externalsecret-gemini.yaml | helm | 0 |
| templates/externalsecret-groq.yaml | helm | 0 |
| templates/externalsecret-langfuse.yaml | helm | 0 |
| templates/externalsecret-masterkey.yaml | helm | 0 |
| templates/externalsecret-openrouter.yaml | helm | 0 |
| templates/externalsecret-pull.yaml | helm | 0 |
| templates/externalsecret-salt.yaml | helm | 0 |
| templates/postgres.yaml | helm | 0 |
| templates/pvc-codex-auth.yaml | helm | 0 |

## charts/litellm-helm/templates/deployment.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'litellm' of Deployment 'lamp-litellm' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'litellm' of Deployment 'lamp-litellm' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'litellm' of 'deployment' 'lamp-litellm' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'migrate-chatgpt-auth' of 'deployment' 'lamp-litellm' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0011 (LOW): CPU not limited

Container 'litellm' of Deployment 'lamp-litellm' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0011 (LOW): CPU not limited

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'litellm' of Deployment 'lamp-litellm' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'litellm' of Deployment 'lamp-litellm' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0015 (LOW): CPU requests not specified

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'resources.requests.cpu'

- Resolution: Set 'containers[].resources.requests.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0015
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0016 (LOW): Memory requests not specified

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'resources.requests.memory'

- Resolution: Set 'containers[].resources.requests.memory'.
- See: https://avd.aquasec.com/misconfig/ksv-0016
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0018 (LOW): Memory not limited

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'resources.limits.memory'

- Resolution: Set a limit value under 'containers[].resources.limits.memory'.
- See: https://avd.aquasec.com/misconfig/ksv-0018
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'litellm' of Deployment 'lamp-litellm' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'litellm' of Deployment 'lamp-litellm' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'migrate-chatgpt-auth' of Deployment 'lamp-litellm' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "litellm" of deployment "lamp-litellm" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "migrate-chatgpt-auth" of deployment "lamp-litellm" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-litellm in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `charts/litellm-helm/templates/deployment.yaml:4-13`

```
4: metadata:
5:   annotations:
6:     reloader.stakater.com/auto: "true"
7:   name: lamp-litellm
8:   labels:
9:     helm.sh/chart: litellm-helm-1.83.14-stable.patch.2
10:     app.kubernetes.io/name: litellm
11:     app.kubernetes.io/instance: lamp-litellm
12:     app.kubernetes.io/version: "v1.83.14-stable.patch.2"
13:     app.kubernetes.io/managed-by: Helm
```

### KSV-0118 (HIGH): Default security context configured

container lamp-litellm in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```

### KSV-0118 (HIGH): Default security context configured

container lamp-litellm in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-litellm in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `charts/litellm-helm/templates/deployment.yaml:34-162`

```
34:     spec:
35:       imagePullSecrets:
36:         - name: litellm-image-pull
37:       serviceAccountName: default
38:       securityContext:
39:         {}
40:       initContainers:
41:         - command:
42:           - python3
43:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container litellm in deployment lamp-litellm (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `charts/litellm-helm/templates/deployment.yaml:52-147`

```
52:         - name: litellm
53:           securityContext:
54:             {}
55:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-litellm:1.0.18"
56:           imagePullPolicy: Always
57:           env:
58:             - name: HOST
59:               value: "0.0.0.0"
60:             - name: PORT
61:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container migrate-chatgpt-auth in deployment lamp-litellm (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `charts/litellm-helm/templates/deployment.yaml:41-50`

```
41:         - command:
42:           - python3
43:           - /scripts/migrate-chatgpt-auth.py
44:           image: ghcr.io/berriai/litellm@sha256:316c6ca078b508527a05db43293262aef49b13b1e018259c7628bfc9f5c25799
45:           name: migrate-chatgpt-auth
46:           volumeMounts:
47:           - mountPath: /var/lib/litellm/chatgpt-auth
48:             name: chatgpt-auth-persistent
49:           - mountPath: /scripts
50:             name: chatgpt-migrate-script
```


## templates/configmap-litellm-config.yaml

### KSV-01010 (MEDIUM): ConfigMap with sensitive content

ConfigMap 'litellm-proxy-config' in 'default' namespace stores sensitive contents in key(s) or value(s) '{"      api_key", "  master_key"}'

- Resolution: Remove sensitive content from configMap data value
- See: https://avd.aquasec.com/misconfig/ksv-01010
