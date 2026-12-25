# lamp-toolhive

![Version: 0.0.9](https://img.shields.io/badge/Version-0.0.9-informational?style=flat-square)

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| oci://ghcr.io/stacklok/toolhive | toolhive-operator | 0.82.0 |
| oci://ghcr.io/stacklok/toolhive | toolhive-operator-crds | 0.82.0 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| monitoring.enabled | bool | `false` |  |
| namespace.create | bool | `false` |  |
| namespace.labels | object | `{}` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_embeddingservers.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpauthzconfigs.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpexternalauthconfigs.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpgroups.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpoidcconfigs.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpregistries.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpremoteproxies.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpserverentries.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpservers.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcptelemetryconfigs.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcptoolconfigs.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_mcpwebhookconfigs.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_virtualmcpcompositetooldefinitions.yaml | helm | 0 |
| charts/toolhive-operator-crds/templates/toolhive.stacklok.dev_virtualmcpservers.yaml | helm | 0 |
| charts/toolhive-operator/templates/clusterrole/role.yaml | helm | 5 |
| charts/toolhive-operator/templates/clusterrole/rolebinding.yaml | helm | 0 |
| charts/toolhive-operator/templates/deployment.yaml | helm | 3 |
| charts/toolhive-operator/templates/leader-election-role.yaml | helm | 1 |
| charts/toolhive-operator/templates/serviceaccount.yaml | helm | 0 |

## charts/toolhive-operator/templates/clusterrole/role.yaml

### KSV-0041 (CRITICAL): Manage secrets

ClusterRole 'toolhive-operator-manager-role' shouldn't have access to manage resource 'secrets'

- Resolution: Manage secrets are not allowed. Remove resource 'secrets' from cluster role
- See: https://avd.aquasec.com/misconfig/ksv-0041
- Location: `charts/toolhive-operator/templates/clusterrole/role.yaml:7-22`

```
7: - apiGroups:
8:   - ""
9:   resources:
10:   - configmaps
11:   - persistentvolumeclaims
12:   - secrets
13:   - serviceaccounts
14:   - services
15:   verbs:
16:
```

### KSV-0046 (CRITICAL): Manage all resources

ClusterRole 'toolhive-operator-manager-role' shouldn't manage all resources

- Resolution: Remove '*' from 'rules.resources'. Provide specific list of resources to be managed by cluster role
- See: https://avd.aquasec.com/misconfig/ksv-0046
- Location: `charts/toolhive-operator/templates/clusterrole/role.yaml:113-120`

```
113: - apiGroups:
114:   - toolhive.stacklok.dev
115:   resources:
116:   - '*'
117:   verbs:
118:   - get
119:   - list
120:   - update
```

### KSV-0048 (MEDIUM): Manage Kubernetes workloads and pods

ClusterRole 'toolhive-operator-manager-role' should not have access to resources ["pods", "deployments", "jobs", "cronjobs", "statefulsets", "daemonsets", "replicasets", "replicationcontrollers"] for verbs ["create", "update", "patch", "delete", "deletecollection", "impersonate", "*"]

- Resolution: Kubernetes workloads resources are only allowed for verbs 'list', 'watch', 'get'
- See: https://avd.aquasec.com/misconfig/ksv-0048
- Location: `charts/toolhive-operator/templates/clusterrole/role.yaml:59-71`

```
59: - apiGroups:
60:   - apps
61:   resources:
62:   - deployments
63:   - statefulsets
64:   verbs:
65:   - create
66:   - delete
67:   - get
68:
```

### KSV-0049 (MEDIUM): Manage configmaps

ClusterRole 'toolhive-operator-manager-role' should not have access to resource 'configmaps' for verbs ["create", "update", "patch", "delete", "deletecollection", "impersonate", "*"]

- Resolution: Remove write permission verbs for resource 'configmaps'
- See: https://avd.aquasec.com/misconfig/ksv-0049
- Location: `charts/toolhive-operator/templates/clusterrole/role.yaml:7-22`

```
7: - apiGroups:
8:   - ""
9:   resources:
10:   - configmaps
11:   - persistentvolumeclaims
12:   - secrets
13:   - serviceaccounts
14:   - services
15:   verbs:
16:
```

### KSV-0056 (HIGH): Manage Kubernetes networking

ClusterRole 'toolhive-operator-manager-role' should not have access to resources ["services", "endpoints", "endpointslices", "networkpolicies", "ingresses"] for verbs ["create", "update", "patch", "delete", "deletecollection", "impersonate", "*"]

- Resolution: Networking resources are only allowed for verbs 'list', 'watch', 'get'
- See: https://avd.aquasec.com/misconfig/ksv-0056
- Location: `charts/toolhive-operator/templates/clusterrole/role.yaml:7-22`

```
7: - apiGroups:
8:   - ""
9:   resources:
10:   - configmaps
11:   - persistentvolumeclaims
12:   - secrets
13:   - serviceaccounts
14:   - services
15:   verbs:
16:
```


## charts/toolhive-operator/templates/deployment.yaml

### KSV-0020 (LOW): Runs with UID <= 10000

Container 'manager' of Deployment 'toolhive-operator' should set 'securityContext.runAsUser' > 10000

- Resolution: Set 'containers[].securityContext.runAsUser' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0020
- Location: `charts/toolhive-operator/templates/deployment.yaml:36-108`

```
36:         - name: manager
37:           securityContext:
38:             allowPrivilegeEscalation: false
39:             capabilities:
40:               drop:
41:               - ALL
42:             readOnlyRootFilesystem: true
43:             runAsNonRoot: true
44:             runAsUser: 1000
45:
```

### KSV-0021 (LOW): Runs with GID <= 10000

Container 'manager' of Deployment 'toolhive-operator' should set 'securityContext.runAsGroup' > 10000

- Resolution: Set 'containers[].securityContext.runAsGroup' to an integer > 10000.
- See: https://avd.aquasec.com/misconfig/ksv-0021
- Location: `charts/toolhive-operator/templates/deployment.yaml:36-108`

```
36:         - name: manager
37:           securityContext:
38:             allowPrivilegeEscalation: false
39:             capabilities:
40:               drop:
41:               - ALL
42:             readOnlyRootFilesystem: true
43:             runAsNonRoot: true
44:             runAsUser: 1000
45:
```

### KSV-0125 (MEDIUM): Restrict container images to trusted registries

Container manager in deployment toolhive-operator (namespace: null) uses an image from an untrusted registry.

- Resolution: Use images from trusted registries.
- See: https://avd.aquasec.com/misconfig/ksv-0125
- Location: `charts/toolhive-operator/templates/deployment.yaml:36-108`

```
36:         - name: manager
37:           securityContext:
38:             allowPrivilegeEscalation: false
39:             capabilities:
40:               drop:
41:               - ALL
42:             readOnlyRootFilesystem: true
43:             runAsNonRoot: true
44:             runAsUser: 1000
45:
```


## charts/toolhive-operator/templates/leader-election-role.yaml

### KSV-0049 (MEDIUM): Manage configmaps

Role 'toolhive-operator-leader-election-role' should not have access to resource 'configmaps' for verbs ["create", "update", "patch", "delete", "deletecollection", "impersonate", "*"]

- Resolution: Remove write permission verbs for resource 'configmaps'
- See: https://avd.aquasec.com/misconfig/ksv-0049
- Location: `charts/toolhive-operator/templates/leader-election-role.yaml:15-26`

```
15:   - apiGroups:
16:     - ""
17:     resources:
18:     - configmaps
19:     verbs:
20:     - get
21:     - list
22:     - watch
23:     - create
24:
```
