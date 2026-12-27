# lamp-kitsu

![Version: 0.1.3](https://img.shields.io/badge/Version-0.1.3-informational?style=flat-square) ![AppVersion: latest](https://img.shields.io/badge/AppVersion-latest-informational?style=flat-square)

CG-Wire Kitsu (production tracker for asset review) - official all-in-one image

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| domainName | string | `""` |  |
| domainProtocol | string | `"https"` |  |
| externalSecrets.creationPolicy | string | `"Owner"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| fullnameOverride | string | `""` |  |
| image.pullPolicy | string | `"Always"` |  |
| image.repository | string | `"cgwire/cgwire"` |  |
| image.tag | string | `""` |  |
| nameOverride | string | `""` |  |
| oidc.clientIdProperty | string | `"oauth.client-id"` |  |
| oidc.clientSecretProperty | string | `"oauth.client-secret"` |  |
| oidc.discoveryUrl | string | `"https://gitlab.com/.well-known/openid-configuration"` |  |
| oidc.enabled | bool | `false` |  |
| oidc.idpName | string | `"GitLab"` |  |
| oidc.remoteSecretKey | string | `"platform/kitsu"` |  |
| oidc.requireEmailVerified | bool | `true` |  |
| oidc.scopes | string | `"openid email profile"` |  |
| persistence.accessMode | string | `"ReadWriteOnce"` |  |
| persistence.size | string | `"20Gi"` |  |
| persistence.storageClass | string | `"local-path"` |  |
| resources.limits.memory | string | `"2Gi"` |  |
| resources.requests.cpu | string | `"100m"` |  |
| resources.requests.memory | string | `"512Mi"` |  |
| secretKey.property | string | `"secret_key"` |  |
| secretKey.remoteSecretKey | string | `"platform/kitsu"` |  |
| service.annotations | object | `{}` |  |
| service.port | int | `80` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/deployment.yaml | helm | 34 |
| templates/pvc.yaml | helm | 0 |
| templates/secret-key.yaml | helm | 0 |
| templates/service.yaml | helm | 0 |
| templates/serviceaccount.yaml | helm | 0 |

## templates/deployment.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'kitsu' of Deployment 'lamp-kitsu' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'kitsu' of Deployment 'lamp-kitsu' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'kitsu' of 'deployment' 'lamp-kitsu' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'seed-postgres-data' of 'deployment' 'lamp-kitsu' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0011 (LOW): CPU not limited

Container 'kitsu' of Deployment 'lamp-kitsu' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0011 (LOW): CPU not limited

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'kitsu' of Deployment 'lamp-kitsu' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0013 (MEDIUM): Image tag ":latest" used

Container 'kitsu' of Deployment 'lamp-kitsu' should specify an image tag

- Resolution: Use a specific container image tag that is not 'latest'.
- See: https://avd.aquasec.com/misconfig/ksv-0013
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0013 (MEDIUM): Image tag ":latest" used

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should specify an image tag

- Resolution: Use a specific container image tag that is not 'latest'.
- See: https://avd.aquasec.com/misconfig/ksv-0013
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'kitsu' of Deployment 'lamp-kitsu' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0015 (LOW): CPU requests not specified

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'resources.requests.cpu'

- Resolution: Set 'containers[].resources.requests.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0015
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0016 (LOW): Memory requests not specified

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'resources.requests.memory'

- Resolution: Set 'containers[].resources.requests.memory'.
- See: https://avd.aquasec.com/misconfig/ksv-0016
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0018 (LOW): Memory not limited

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'resources.limits.memory'

- Resolution: Set a limit value under 'containers[].resources.limits.memory'.
- See: https://avd.aquasec.com/misconfig/ksv-0018
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'kitsu' of Deployment 'lamp-kitsu' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'kitsu' of Deployment 'lamp-kitsu' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'seed-postgres-data' of Deployment 'lamp-kitsu' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "kitsu" of deployment "lamp-kitsu" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "seed-postgres-data" of deployment "lamp-kitsu" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-kitsu in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment.yaml:4-11`

```
4: metadata:
5:   name: lamp-kitsu
6:   labels:
7:     helm.sh/chart: lamp-kitsu-0.1.3
8:     app.kubernetes.io/name: lamp-kitsu
9:     app.kubernetes.io/instance: lamp-kitsu
10:     app.kubernetes.io/version: "latest"
11:     app.kubernetes.io/managed-by: Helm
```

### KSV-0117 (MEDIUM): Prevent binding to privileged ports

deployment lamp-kitsu in default namespace should not set spec.template.spec.containers.ports.containerPort to less than 1024

- Resolution: Do not map the container ports to privileged host ports when starting a container.
- See: https://avd.aquasec.com/misconfig/ksv-0117

### KSV-0118 (HIGH): Default security context configured

container lamp-kitsu in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```

### KSV-0118 (HIGH): Default security context configured

container lamp-kitsu in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-kitsu in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment.yaml:25-74`

```
25:     spec:
26:       serviceAccountName: lamp-kitsu
27:       initContainers:
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container kitsu in deployment lamp-kitsu (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:43-70`

```
43:         - name: kitsu
44:           image: "cgwire/cgwire:latest"
45:           imagePullPolicy: Always
46:           envFrom:
47:             - secretRef:
48:                 name: lamp-kitsu-secret-key
49:           env:
50:             - name: DOMAIN_NAME
51:               value: ""
52:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container seed-postgres-data in deployment lamp-kitsu (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment.yaml:28-41`

```
28:         - name: seed-postgres-data
29:           image: "cgwire/cgwire:latest"
30:           imagePullPolicy: Always
31:           command:
32:             - sh
33:             - -c
34:             - |
35:               if [ -z "$(ls -A /mnt/pgdata-seed 2>/dev/null)" ]; then
36:                 cp -a /var/lib/postgresql/. /mnt/pgdata-seed/
37:
```
