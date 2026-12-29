# lamp-kitsu

![Version: 0.2.5](https://img.shields.io/badge/Version-0.2.5-informational?style=flat-square) ![AppVersion: 1.2.1](https://img.shields.io/badge/AppVersion-1.2.1-informational?style=flat-square)

CG-Wire Kitsu (production tracker for asset review) - own zou/frontend images, external CNPG Postgres, own Redis

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| oci://registry-1.docker.io/bitnamicharts | redis | 28.3.19 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| api.replicas | int | `1` |  |
| api.resources.limits.memory | string | `"1Gi"` |  |
| api.resources.requests.cpu | string | `"50m"` |  |
| api.resources.requests.memory | string | `"256Mi"` |  |
| bootstrap.adminEmail | string | `""` |  |
| bootstrap.adminPasswordSecret.property | string | `"admin_password"` |  |
| bootstrap.adminPasswordSecret.remoteSecretKey | string | `"platform/kitsu"` |  |
| bootstrap.botEmail | string | `""` |  |
| bootstrap.botName | string | `""` |  |
| bootstrap.botRole | string | `"manager"` |  |
| bootstrap.projectTeamMembers | list | `[]` |  |
| bootstrap.taskStatuses | list | `[]` |  |
| domainName | string | `""` |  |
| domainProtocol | string | `"https"` |  |
| event.replicas | int | `1` |  |
| event.resources.limits.memory | string | `"256Mi"` |  |
| event.resources.requests.cpu | string | `"20m"` |  |
| event.resources.requests.memory | string | `"128Mi"` |  |
| externalSecrets.creationPolicy | string | `"Owner"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| frontend.replicas | int | `1` |  |
| frontend.resources.limits.memory | string | `"128Mi"` |  |
| frontend.resources.requests.cpu | string | `"10m"` |  |
| frontend.resources.requests.memory | string | `"32Mi"` |  |
| frontendImage.pullPolicy | string | `"IfNotPresent"` |  |
| frontendImage.repository | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend"` |  |
| frontendImage.tag | string | `""` |  |
| fullnameOverride | string | `""` |  |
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
| postgres.database | string | `"kitsu"` |  |
| postgres.host | string | `"postgres-rw.postgres.svc.cluster.local"` |  |
| postgres.passwordProperty | string | `"users.kitsu.password"` |  |
| postgres.port | int | `5432` |  |
| postgres.remoteSecretKey | string | `"postgres"` |  |
| postgres.user | string | `"kitsu"` |  |
| redis.architecture | string | `"standalone"` |  |
| redis.auth.enabled | bool | `true` |  |
| redis.auth.existingSecret | string | `"kitsu-redis-password"` |  |
| redis.auth.existingSecretPasswordKey | string | `"password"` |  |
| redis.enabled | bool | `true` |  |
| redis.fullnameOverride | string | `"kitsu-redis"` |  |
| redis.master.persistence.enabled | bool | `true` |  |
| redis.master.persistence.size | string | `"1Gi"` |  |
| redis.master.persistence.storageClass | string | `"longhorn"` |  |
| redis.master.resources.limits.memory | string | `"128Mi"` |  |
| redis.master.resources.requests.cpu | string | `"10m"` |  |
| redis.master.resources.requests.memory | string | `"16Mi"` |  |
| redis.replica.replicaCount | int | `0` |  |
| redisPasswordSecret.property | string | `"redis_password"` |  |
| redisPasswordSecret.remoteSecretKey | string | `"platform/kitsu"` |  |
| secretKey.property | string | `"secret_key"` |  |
| secretKey.remoteSecretKey | string | `"platform/kitsu"` |  |
| service.annotations | object | `{}` |  |
| service.type | string | `"ClusterIP"` |  |
| serviceAccount.annotations | object | `{}` |  |
| serviceAccount.create | bool | `true` |  |
| serviceAccount.name | string | `""` |  |
| worker.replicas | int | `1` |  |
| worker.resources.limits.memory | string | `"2Gi"` |  |
| worker.resources.requests.cpu | string | `"50m"` |  |
| worker.resources.requests.memory | string | `"256Mi"` |  |
| zouImage.pullPolicy | string | `"IfNotPresent"` |  |
| zouImage.repository | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou"` |  |
| zouImage.tag | string | `""` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| charts/redis/templates/configmap.yaml | helm | 0 |
| charts/redis/templates/headless-svc.yaml | helm | 0 |
| charts/redis/templates/health-configmap.yaml | helm | 0 |
| charts/redis/templates/master/application.yaml | helm | 5 |
| charts/redis/templates/master/pdb.yaml | helm | 0 |
| charts/redis/templates/master/service.yaml | helm | 0 |
| charts/redis/templates/master/serviceaccount.yaml | helm | 0 |
| charts/redis/templates/networkpolicy.yaml | helm | 0 |
| charts/redis/templates/scripts-configmap.yaml | helm | 0 |
| templates/configmap-provision-bootstrap.yaml | helm | 1 |
| templates/deployment-frontend.yaml | helm | 9 |
| templates/deployment-zou-api.yaml | helm | 15 |
| templates/deployment-zou-event.yaml | helm | 15 |
| templates/deployment-zou-worker.yaml | helm | 15 |
| templates/postgres-secret.yaml | helm | 0 |
| templates/pvc.yaml | helm | 0 |
| templates/redis-secret.yaml | helm | 0 |
| templates/secret-key.yaml | helm | 0 |
| templates/service.yaml | helm | 0 |
| templates/serviceaccount.yaml | helm | 0 |

## charts/redis/templates/master/application.yaml

### KSV-0011 (LOW): CPU not limited

Container 'redis' of StatefulSet 'kitsu-redis-master' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `charts/redis/templates/master/application.yaml:65-148`

```
65:         - name: redis
66:           image: registry-1.docker.io/bitnami/redis:latest
67:           imagePullPolicy: "IfNotPresent"
68:           securityContext:
69:             allowPrivilegeEscalation: false
70:             capabilities:
71:               drop:
72:               - ALL
73:             readOnlyRootFilesystem: true
74:
```

### KSV-0013 (MEDIUM): Image tag ":latest" used

Container 'redis' of StatefulSet 'kitsu-redis-master' should specify an image tag

- Resolution: Use a specific container image tag that is not 'latest'.
- See: https://avd.aquasec.com/misconfig/ksv-0013
- Location: `charts/redis/templates/master/application.yaml:65-148`

```
65:         - name: redis
66:           image: registry-1.docker.io/bitnami/redis:latest
67:           imagePullPolicy: "IfNotPresent"
68:           securityContext:
69:             allowPrivilegeEscalation: false
70:             capabilities:
71:               drop:
72:               - ALL
73:             readOnlyRootFilesystem: true
74:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'redis' of StatefulSet 'kitsu-redis-master' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `charts/redis/templates/master/application.yaml:65-148`

```
65:         - name: redis
66:           image: registry-1.docker.io/bitnami/redis:latest
67:           imagePullPolicy: "IfNotPresent"
68:           securityContext:
69:             allowPrivilegeEscalation: false
70:             capabilities:
71:               drop:
72:               - ALL
73:             readOnlyRootFilesystem: true
74:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'redis' of StatefulSet 'kitsu-redis-master' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `charts/redis/templates/master/application.yaml:65-148`

```
65:         - name: redis
66:           image: registry-1.docker.io/bitnami/redis:latest
67:           imagePullPolicy: "IfNotPresent"
68:           securityContext:
69:             allowPrivilegeEscalation: false
70:             capabilities:
71:               drop:
72:               - ALL
73:             readOnlyRootFilesystem: true
74:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container redis in statefulset kitsu-redis-master (namespace: ) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `charts/redis/templates/master/application.yaml:65-148`

```
65:         - name: redis
66:           image: registry-1.docker.io/bitnami/redis:latest
67:           imagePullPolicy: "IfNotPresent"
68:           securityContext:
69:             allowPrivilegeEscalation: false
70:             capabilities:
71:               drop:
72:               - ALL
73:             readOnlyRootFilesystem: true
74:
```


## templates/configmap-provision-bootstrap.yaml

### KSV-01010 (MEDIUM): ConfigMap with sensitive content

ConfigMap 'lamp-kitsu-provision-bootstrap' in 'default' namespace stores sensitive contents in key(s) or value(s) '{"        person "}'

- Resolution: Remove sensitive content from configMap data value
- See: https://avd.aquasec.com/misconfig/ksv-01010


## templates/deployment-frontend.yaml

### KSV-0011 (LOW): CPU not limited

Container 'frontend' of Deployment 'lamp-kitsu-frontend' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment-frontend.yaml:29-57`

```
29:         - name: frontend
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           env:
33:             - name: ZOU_API_HOST
34:               value: lamp-kitsu-zou-api
35:             - name: ZOU_API_PORT
36:               value: "5000"
37:             - name: ZOU_EVENT_HOST
38:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'frontend' of Deployment 'lamp-kitsu-frontend' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment-frontend.yaml:29-57`

```
29:         - name: frontend
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           env:
33:             - name: ZOU_API_HOST
34:               value: lamp-kitsu-zou-api
35:             - name: ZOU_API_PORT
36:               value: "5000"
37:             - name: ZOU_EVENT_HOST
38:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'frontend' of Deployment 'lamp-kitsu-frontend' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment-frontend.yaml:29-57`

```
29:         - name: frontend
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           env:
33:             - name: ZOU_API_HOST
34:               value: lamp-kitsu-zou-api
35:             - name: ZOU_API_PORT
36:               value: "5000"
37:             - name: ZOU_EVENT_HOST
38:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'frontend' of Deployment 'lamp-kitsu-frontend' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment-frontend.yaml:29-57`

```
29:         - name: frontend
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           env:
33:             - name: ZOU_API_HOST
34:               value: lamp-kitsu-zou-api
35:             - name: ZOU_API_PORT
36:               value: "5000"
37:             - name: ZOU_EVENT_HOST
38:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment-frontend.yaml:29-57`

```
29:         - name: frontend
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           env:
33:             - name: ZOU_API_HOST
34:               value: lamp-kitsu-zou-api
35:             - name: ZOU_API_PORT
36:               value: "5000"
37:             - name: ZOU_EVENT_HOST
38:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "frontend" of deployment "lamp-kitsu-frontend" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment-frontend.yaml:29-57`

```
29:         - name: frontend
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           env:
33:             - name: ZOU_API_HOST
34:               value: lamp-kitsu-zou-api
35:             - name: ZOU_API_PORT
36:               value: "5000"
37:             - name: ZOU_EVENT_HOST
38:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-kitsu-frontend in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment-frontend.yaml:4-12`

```
4: metadata:
5:   name: lamp-kitsu-frontend
6:   labels:
7:     helm.sh/chart: lamp-kitsu-0.2.5
8:     app.kubernetes.io/name: lamp-kitsu
9:     app.kubernetes.io/instance: lamp-kitsu
10:     app.kubernetes.io/version: "1.2.1"
11:     app.kubernetes.io/managed-by: Helm
12:     app.kubernetes.io/component: frontend
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-kitsu-frontend in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment-frontend.yaml:26-57`

```
26:     spec:
27:       serviceAccountName: lamp-kitsu
28:       containers:
29:         - name: frontend
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           env:
33:             - name: ZOU_API_HOST
34:               value: lamp-kitsu-zou-api
35:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container frontend in deployment lamp-kitsu-frontend (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment-frontend.yaml:29-57`

```
29:         - name: frontend
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kitsu-frontend:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           env:
33:             - name: ZOU_API_HOST
34:               value: lamp-kitsu-zou-api
35:             - name: ZOU_API_PORT
36:               value: "5000"
37:             - name: ZOU_EVENT_HOST
38:
```


## templates/deployment-zou-api.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'zou-api' of Deployment 'lamp-kitsu-zou-api' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'zou-api' of Deployment 'lamp-kitsu-zou-api' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'zou-api' of 'deployment' 'lamp-kitsu-zou-api' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0011 (LOW): CPU not limited

Container 'zou-api' of Deployment 'lamp-kitsu-zou-api' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'zou-api' of Deployment 'lamp-kitsu-zou-api' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'zou-api' of Deployment 'lamp-kitsu-zou-api' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'zou-api' of Deployment 'lamp-kitsu-zou-api' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'zou-api' of Deployment 'lamp-kitsu-zou-api' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "zou-api" of deployment "lamp-kitsu-zou-api" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-kitsu-zou-api in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment-zou-api.yaml:4-12`

```
4: metadata:
5:   name: lamp-kitsu-zou-api
6:   labels:
7:     helm.sh/chart: lamp-kitsu-0.2.5
8:     app.kubernetes.io/name: lamp-kitsu
9:     app.kubernetes.io/instance: lamp-kitsu
10:     app.kubernetes.io/version: "1.2.1"
11:     app.kubernetes.io/managed-by: Helm
12:     app.kubernetes.io/component: zou-api
```

### KSV-0118 (HIGH): Default security context configured

container lamp-kitsu-zou-api in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-kitsu-zou-api in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment-zou-api.yaml:26-88`

```
26:     spec:
27:       serviceAccountName: lamp-kitsu
28:       containers:
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container zou-api in deployment lamp-kitsu-zou-api (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment-zou-api.yaml:29-84`

```
29:         - name: zou-api
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "3"
36:             - -k
37:             - gevent
38:
```


## templates/deployment-zou-event.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'zou-event' of Deployment 'lamp-kitsu-zou-event' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'zou-event' of Deployment 'lamp-kitsu-zou-event' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'zou-event' of 'deployment' 'lamp-kitsu-zou-event' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0011 (LOW): CPU not limited

Container 'zou-event' of Deployment 'lamp-kitsu-zou-event' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'zou-event' of Deployment 'lamp-kitsu-zou-event' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'zou-event' of Deployment 'lamp-kitsu-zou-event' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'zou-event' of Deployment 'lamp-kitsu-zou-event' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'zou-event' of Deployment 'lamp-kitsu-zou-event' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "zou-event" of deployment "lamp-kitsu-zou-event" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-kitsu-zou-event in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment-zou-event.yaml:4-12`

```
4: metadata:
5:   name: lamp-kitsu-zou-event
6:   labels:
7:     helm.sh/chart: lamp-kitsu-0.2.5
8:     app.kubernetes.io/name: lamp-kitsu
9:     app.kubernetes.io/instance: lamp-kitsu
10:     app.kubernetes.io/version: "1.2.1"
11:     app.kubernetes.io/managed-by: Helm
12:     app.kubernetes.io/component: zou-event
```

### KSV-0118 (HIGH): Default security context configured

container lamp-kitsu-zou-event in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-kitsu-zou-event in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment-zou-event.yaml:26-77`

```
26:     spec:
27:       serviceAccountName: lamp-kitsu
28:       containers:
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container zou-event in deployment lamp-kitsu-zou-event (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment-zou-event.yaml:29-77`

```
29:         - name: zou-event
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - gunicorn
34:             - -w
35:             - "1"
36:             - -k
37:             - geventwebsocket.gunicorn.workers.GeventWebSocketWorker
38:
```


## templates/deployment-zou-worker.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'zou-worker' of Deployment 'lamp-kitsu-zou-worker' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'zou-worker' of Deployment 'lamp-kitsu-zou-worker' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'zou-worker' of 'deployment' 'lamp-kitsu-zou-worker' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0011 (LOW): CPU not limited

Container 'zou-worker' of Deployment 'lamp-kitsu-zou-worker' should set 'resources.limits.cpu'

- Resolution: Set a limit value under 'containers[].resources.limits.cpu'.
- See: https://avd.aquasec.com/misconfig/ksv-0011
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'zou-worker' of Deployment 'lamp-kitsu-zou-worker' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'zou-worker' of Deployment 'lamp-kitsu-zou-worker' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'zou-worker' of Deployment 'lamp-kitsu-zou-worker' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'zou-worker' of Deployment 'lamp-kitsu-zou-worker' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "zou-worker" of deployment "lamp-kitsu-zou-worker" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-kitsu-zou-worker in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `templates/deployment-zou-worker.yaml:4-12`

```
4: metadata:
5:   name: lamp-kitsu-zou-worker
6:   labels:
7:     helm.sh/chart: lamp-kitsu-0.2.5
8:     app.kubernetes.io/name: lamp-kitsu
9:     app.kubernetes.io/instance: lamp-kitsu
10:     app.kubernetes.io/version: "1.2.1"
11:     app.kubernetes.io/managed-by: Helm
12:     app.kubernetes.io/component: zou-worker
```

### KSV-0118 (HIGH): Default security context configured

container lamp-kitsu-zou-worker in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```

### KSV-0118 (HIGH): Default security context configured

deployment lamp-kitsu-zou-worker in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `templates/deployment-zou-worker.yaml:26-83`

```
26:     spec:
27:       serviceAccountName: lamp-kitsu
28:       containers:
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container zou-worker in deployment lamp-kitsu-zou-worker (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `templates/deployment-zou-worker.yaml:29-79`

```
29:         - name: zou-worker
30:           image: "registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-zou:1.2.1"
31:           imagePullPolicy: IfNotPresent
32:           command:
33:             - rq
34:             - worker
35:             - --with-scheduler
36:             - -w
37:             - zou.app.utils.job_worker.ZouWorker
38:
```
