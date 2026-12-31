# lamp-kaneo

![Version: 0.1.2](https://img.shields.io/badge/Version-0.1.2-informational?style=flat-square) ![AppVersion: 2.53.0](https://img.shields.io/badge/AppVersion-2.53.0-informational?style=flat-square)

Kaneo (project management) deployment chart - own image, external CNPG Postgres, GitLab generic-OAuth. Self-authored because the upstream chart repo (charts.kaneo.app) returns 502 as of writing.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| authSecret.property | string | `"auth_secret"` |  |
| authSecret.remoteSecretKey | string | `"platform/kaneo"` |  |
| clientUrl | string | `""` |  |
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| image.pullPolicy | string | `"IfNotPresent"` |  |
| image.repository | string | `"ghcr.io/usekaneo/kaneo"` |  |
| image.tag | string | `""` |  |
| oauth.clientIdProperty | string | `"oauth-client-id"` |  |
| oauth.clientSecretProperty | string | `"oauth-client-secret"` |  |
| oauth.disableLoginForm | bool | `false` |  |
| oauth.discoveryUrl | string | `"https://gitlab.com/.well-known/openid-configuration"` |  |
| oauth.enabled | bool | `false` |  |
| oauth.name | string | `"GitLab"` |  |
| oauth.remoteSecretKey | string | `"platform/kaneo"` |  |
| oauth.scopes | string | `"openid,profile,email"` |  |
| postgres.database | string | `"kaneo"` |  |
| postgres.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| postgres.passwordProperty | string | `"users.kaneo.password"` |  |
| postgres.port | int | `5432` |  |
| postgres.remoteSecretKey | string | `"postgres"` |  |
| postgres.user | string | `"kaneo"` |  |
| replicas | int | `1` |  |
| resources.limits.memory | string | `"512Mi"` |  |
| resources.requests.cpu | string | `"20m"` |  |
| resources.requests.memory | string | `"128Mi"` |  |
| service.port | int | `5173` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/auth-secret.yaml | helm | 0 |
| templates/deployment.yaml | helm | 15 |
| templates/postgres-secret.yaml | helm | 0 |
| templates/service.yaml | helm | 0 |

## templates/deployment.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'kaneo' of Deployment 'lamp-kaneo' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'kaneo' of Deployment 'lamp-kaneo' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'kaneo' of 'deployment' 'lamp-kaneo' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0011 (LOW): CPU not limited

Container 'kaneo' of Deployment 'lamp-kaneo' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'kaneo' of Deployment 'lamp-kaneo' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'kaneo' of Deployment 'lamp-kaneo' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'kaneo' of Deployment 'lamp-kaneo' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'kaneo' of Deployment 'lamp-kaneo' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "kaneo" of deployment "lamp-kaneo" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-kaneo in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment.yaml:4-11`

```
4: metadata:
5:   name: lamp-kaneo
6:   labels:
7:     helm.sh/chart: lamp-kaneo-0.1.2
8:     app.kubernetes.io/name: lamp-kaneo
9:     app.kubernetes.io/instance: lamp-kaneo
10:     app.kubernetes.io/version: "2.53.0"
11:     app.kubernetes.io/managed-by: Helm
```

### KSV-0118 (HIGH): Default security context configured

container lamp-kaneo in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-kaneo in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:23-53`

```
23:     spec:
24:       containers:
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container kaneo in deployment lamp-kaneo (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:25-53`

```
25:         - name: kaneo
26:           image: "ghcr.io/usekaneo/kaneo:2.53.0"
27:           imagePullPolicy: IfNotPresent
28:           envFrom:
29:             - secretRef:
30:                 name: lamp-kaneo-auth
31:             - secretRef:
32:                 name: lamp-kaneo-postgres
33:           env:
34:
```
