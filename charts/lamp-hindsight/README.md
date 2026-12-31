# lamp-hindsight

![Version: 0.2.0](https://img.shields.io/badge/Version-0.2.0-informational?style=flat-square)

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| oci://ghcr.io/vectorize-io/charts | hindsight | 1.3.1 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| alerts.enabled | bool | `false` |  |
| bankConfig.apiUrl | string | `""` |  |
| bankConfig.banks | object | `{}` |  |
| bankConfig.enabled | bool | `false` |  |
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| secrets.HINDSIGHT_API_LLM_API_KEY.key | string | `"litellm"` |  |
| secrets.HINDSIGHT_API_LLM_API_KEY.property | string | `"hindsight_api_key"` |  |
| secrets.postgres-password.key | string | `"postgres"` |  |
| secrets.postgres-password.property | string | `"users.hindsight.password"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| charts/hindsight/templates/api-deployment.yaml | helm | 7 |
| charts/hindsight/templates/api-service.yaml | helm | 0 |
| charts/hindsight/templates/controlplane-deployment.yaml | helm | 7 |
| charts/hindsight/templates/controlplane-service.yaml | helm | 0 |
| charts/hindsight/templates/postgresql-service.yaml | helm | 0 |
| charts/hindsight/templates/postgresql-statefulset.yaml | helm | 15 |
| charts/hindsight/templates/secret.yaml | helm | 0 |
| charts/hindsight/templates/serviceaccount.yaml | helm | 0 |
| templates/externalsecret.yaml | helm | 0 |

## charts/hindsight/templates/api-deployment.yaml

### KSV-0014 (HIGH): Root file system is not read-only

Container 'api' of Deployment 'lamp-hindsight-api' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `charts/hindsight/templates/api-deployment.yaml:34-78`

```
34:       - name: api
35:         securityContext:
36:           allowPrivilegeEscalation: false
37:           capabilities:
38:             drop:
39:             - ALL
40:           readOnlyRootFilesystem: false
41:           runAsNonRoot: true
42:           runAsUser: 1000
43:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'api' of Deployment 'lamp-hindsight-api' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `charts/hindsight/templates/api-deployment.yaml:34-78`

```
34:       - name: api
35:         securityContext:
36:           allowPrivilegeEscalation: false
37:           capabilities:
38:             drop:
39:             - ALL
40:           readOnlyRootFilesystem: false
41:           runAsNonRoot: true
42:           runAsUser: 1000
43:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'api' of Deployment 'lamp-hindsight-api' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `charts/hindsight/templates/api-deployment.yaml:34-78`

```
34:       - name: api
35:         securityContext:
36:           allowPrivilegeEscalation: false
37:           capabilities:
38:             drop:
39:             - ALL
40:           readOnlyRootFilesystem: false
41:           runAsNonRoot: true
42:           runAsUser: 1000
43:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `charts/hindsight/templates/api-deployment.yaml:34-78`

```
34:       - name: api
35:         securityContext:
36:           allowPrivilegeEscalation: false
37:           capabilities:
38:             drop:
39:             - ALL
40:           readOnlyRootFilesystem: false
41:           runAsNonRoot: true
42:           runAsUser: 1000
43:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "api" of deployment "lamp-hindsight-api" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `charts/hindsight/templates/api-deployment.yaml:34-78`

```
34:       - name: api
35:         securityContext:
36:           allowPrivilegeEscalation: false
37:           capabilities:
38:             drop:
39:             - ALL
40:           readOnlyRootFilesystem: false
41:           runAsNonRoot: true
42:           runAsUser: 1000
43:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-hindsight-api in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `charts/hindsight/templates/api-deployment.yaml:4-12`

```
4: metadata:
5:   name: lamp-hindsight-api
6:   labels:
7:     helm.sh/chart: hindsight-1.3.1
8:     app.kubernetes.io/name: hindsight
9:     app.kubernetes.io/instance: lamp-hindsight
10:     app.kubernetes.io/version: "1.3.1"
11:     app.kubernetes.io/managed-by: Helm
12:     app.kubernetes.io/component: api
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container api in deployment lamp-hindsight-api (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `charts/hindsight/templates/api-deployment.yaml:34-78`

```
34:       - name: api
35:         securityContext:
36:           allowPrivilegeEscalation: false
37:           capabilities:
38:             drop:
39:             - ALL
40:           readOnlyRootFilesystem: false
41:           runAsNonRoot: true
42:           runAsUser: 1000
43:
```


## charts/hindsight/templates/controlplane-deployment.yaml

### KSV-0014 (HIGH): Root file system is not read-only

Container 'control-plane' of Deployment 'lamp-hindsight-control-plane' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `charts/hindsight/templates/controlplane-deployment.yaml:33-77`

```
33:       - name: control-plane
34:         securityContext:
35:           allowPrivilegeEscalation: false
36:           capabilities:
37:             drop:
38:             - ALL
39:           readOnlyRootFilesystem: false
40:           runAsNonRoot: true
41:           runAsUser: 1000
42:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'control-plane' of Deployment 'lamp-hindsight-control-plane' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `charts/hindsight/templates/controlplane-deployment.yaml:33-77`

```
33:       - name: control-plane
34:         securityContext:
35:           allowPrivilegeEscalation: false
36:           capabilities:
37:             drop:
38:             - ALL
39:           readOnlyRootFilesystem: false
40:           runAsNonRoot: true
41:           runAsUser: 1000
42:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'control-plane' of Deployment 'lamp-hindsight-control-plane' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `charts/hindsight/templates/controlplane-deployment.yaml:33-77`

```
33:       - name: control-plane
34:         securityContext:
35:           allowPrivilegeEscalation: false
36:           capabilities:
37:             drop:
38:             - ALL
39:           readOnlyRootFilesystem: false
40:           runAsNonRoot: true
41:           runAsUser: 1000
42:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `charts/hindsight/templates/controlplane-deployment.yaml:33-77`

```
33:       - name: control-plane
34:         securityContext:
35:           allowPrivilegeEscalation: false
36:           capabilities:
37:             drop:
38:             - ALL
39:           readOnlyRootFilesystem: false
40:           runAsNonRoot: true
41:           runAsUser: 1000
42:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "control-plane" of deployment "lamp-hindsight-control-plane" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `charts/hindsight/templates/controlplane-deployment.yaml:33-77`

```
33:       - name: control-plane
34:         securityContext:
35:           allowPrivilegeEscalation: false
36:           capabilities:
37:             drop:
38:             - ALL
39:           readOnlyRootFilesystem: false
40:           runAsNonRoot: true
41:           runAsUser: 1000
42:
```

### KSV-0110 (LOW): Workloads in the default namespace

deployment lamp-hindsight-control-plane in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `charts/hindsight/templates/controlplane-deployment.yaml:4-12`

```
4: metadata:
5:   name: lamp-hindsight-control-plane
6:   labels:
7:     helm.sh/chart: hindsight-1.3.1
8:     app.kubernetes.io/name: hindsight
9:     app.kubernetes.io/instance: lamp-hindsight
10:     app.kubernetes.io/version: "1.3.1"
11:     app.kubernetes.io/managed-by: Helm
12:     app.kubernetes.io/component: control-plane
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container control-plane in deployment lamp-hindsight-control-plane (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `charts/hindsight/templates/controlplane-deployment.yaml:33-77`

```
33:       - name: control-plane
34:         securityContext:
35:           allowPrivilegeEscalation: false
36:           capabilities:
37:             drop:
38:             - ALL
39:           readOnlyRootFilesystem: false
40:           runAsNonRoot: true
41:           runAsUser: 1000
42:
```


## charts/hindsight/templates/postgresql-statefulset.yaml

### KSV-0001 (MEDIUM): Can elevate its own privileges

Container 'postgresql' of StatefulSet 'lamp-hindsight-postgresql' should set 'securityContext.allowPrivilegeEscalation' to false

- Resolution: Set 'set containers[].securityContext.allowPrivilegeEscalation' to 'false'.
- See: https://avd.aquasec.com/misconfig/ksv-0001
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0003 (LOW): Default capabilities: some containers do not drop all

Container 'postgresql' of StatefulSet 'lamp-hindsight-postgresql' should add 'ALL' to 'securityContext.capabilities.drop'

- Resolution: Add 'ALL' to containers[].securityContext.capabilities.drop.
- See: https://avd.aquasec.com/misconfig/ksv-0003
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0004 (LOW): Default capabilities: some containers do not drop any

Container 'postgresql' of 'statefulset' 'lamp-hindsight-postgresql' in 'default' namespace should set securityContext.capabilities.drop

- Resolution: Specify at least one unneeded capability in 'containers[].securityContext.capabilities.drop'
- See: https://avd.aquasec.com/misconfig/ksv-0004
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0012 (MEDIUM): Runs as root user

Container 'postgresql' of StatefulSet 'lamp-hindsight-postgresql' should set 'securityContext.runAsNonRoot' to true

- Resolution: Set 'containers[].securityContext.runAsNonRoot' to true.
- See: https://avd.aquasec.com/misconfig/ksv-0012
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0013 (MEDIUM): Image tag ":latest" used

Container 'postgresql' of StatefulSet 'lamp-hindsight-postgresql' should specify an image tag

- Resolution: Use a specific container image tag that is not 'latest'.
- See: https://avd.aquasec.com/misconfig/ksv-0013
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0014 (HIGH): Root file system is not read-only

Container 'postgresql' of StatefulSet 'lamp-hindsight-postgresql' should set 'securityContext.readOnlyRootFilesystem' to true

- Resolution: Change 'containers[].securityContext.readOnlyRootFilesystem' to 'true'.
- See: https://avd.aquasec.com/misconfig/ksv-0014
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'postgresql' of StatefulSet 'lamp-hindsight-postgresql' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'postgresql' of StatefulSet 'lamp-hindsight-postgresql' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0030 (LOW): Runtime/Default Seccomp profile not set

Either Pod or Container should set 'securityContext.seccompProfile.type' to 'RuntimeDefault'

- Resolution: Set 'spec.securityContext.seccompProfile.type', 'spec.containers[*].securityContext.seccompProfile' and 'spec.initContainers[*].securityContext.seccompProfile' to 'RuntimeDefault' or undefined.
- See: https://avd.aquasec.com/misconfig/ksv-0030
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0104 (MEDIUM): Seccomp policies disabled

container "postgresql" of statefulset "lamp-hindsight-postgresql" in "default" namespace should specify a seccomp profile

- Resolution: Specify seccomp either by annotation or by seccomp profile type having allowed values as per pod security standards
- See: https://avd.aquasec.com/misconfig/ksv-0104
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0106 (LOW): Container capabilities must only include NET_BIND_SERVICE

container should drop all

- Resolution: Set 'spec.containers[*].securityContext.capabilities.drop' to 'ALL' and only add 'NET_BIND_SERVICE' to 'spec.containers[*].securityContext.capabilities.add'.
- See: https://avd.aquasec.com/misconfig/ksv-0106
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0110 (LOW): Workloads in the default namespace

statefulset lamp-hindsight-postgresql in default namespace should set metadata.namespace to a non-default namespace

- Resolution: Set 'metadata.namespace' to a non-default namespace.
- See: https://avd.aquasec.com/misconfig/ksv-0110
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:4-12`

```
4: metadata:
5:   name: lamp-hindsight-postgresql
6:   labels:
7:     helm.sh/chart: hindsight-1.3.1
8:     app.kubernetes.io/name: hindsight
9:     app.kubernetes.io/instance: lamp-hindsight
10:     app.kubernetes.io/version: "1.3.1"
11:     app.kubernetes.io/managed-by: Helm
12:     app.kubernetes.io/component: postgresql
```

### KSV-0118 (HIGH): Default security context configured

container lamp-hindsight-postgresql in default namespace is using the default security context

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```

### KSV-0118 (HIGH): Default security context configured

statefulset lamp-hindsight-postgresql in default namespace is using the default security context, which allows root privileges

- Resolution: To enhance security, it is strongly recommended not to rely on the default security context. Instead, it is advisable to explicitly define the required security parameters (such as runAsNonRoot, capabilities, readOnlyRootFilesystem, etc.) within the security context.
- See: https://avd.aquasec.com/misconfig/ksv-0118
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:27-78`

```
27:     spec:
28:       containers:
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container postgresql in statefulset lamp-hindsight-postgresql (namespace: default) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `charts/hindsight/templates/postgresql-statefulset.yaml:29-78`

```
29:       - name: postgresql
30:         image: "ankane/pgvector:latest"
31:         imagePullPolicy: IfNotPresent
32:         ports:
33:         - name: postgresql
34:           containerPort: 5432
35:           protocol: TCP
36:         env:
37:         - name: POSTGRES_USER
38:
```
