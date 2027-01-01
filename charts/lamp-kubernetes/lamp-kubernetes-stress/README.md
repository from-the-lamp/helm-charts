# lamp-kubernetes-stress

![Version: 0.0.2](https://img.shields.io/badge/Version-0.0.2-informational?style=flat-square)

Switchable stress tests for cluster nodes - stress-ng CPU burn and iperf3 inter-node network load over the host and pod networks

## What it does

Two independent stress tests for the nodes listed in `nodes`, both off by default:

- `cpu` - `stress-ng --cpu` pinned to the nodes named in `cpu.nodes`.
- `network` - `iperf3` between every pair of nodes, over the host network (node IP to node IP)
  and over the pod network (CNI datapath), selected by `network.paths`.

Each has two modes:

| Mode | CPU | Network |
|------|-----|---------|
| `once` | one Job per node, runs `cpu.durationSeconds` | one Job per node pair and path, forward then reverse (`-R`), `network.repetitions` times; Jobs are ordered by ArgoCD sync waves so only one pair is loaded at a time |
| `sustained` | DaemonSet that burns until disabled | DaemonSet per path sending around a ring (node 1 -> 2 -> 3 -> 1) at `network.sustainedBitrateMbps` |

With both flags off the chart renders only a ConfigMap, so ArgoCD prunes every workload.

## Running a test

1. Set `cpu.enabled` or `network.enabled` to `true` in the consumer's values and sync.
2. Read the result: `stress-ng --metrics` output in the CPU Job log; one JSON line per
   measurement in the network client logs (`run_id`, `source`, `target`, `path`, `direction`,
   `bits_per_second`, `retransmits`, `ok`, `error`).
3. Set the flag back to `false` and sync.

Completed Jobs are kept on purpose and have no TTL: a Job that disappears would be recreated by
the next sync and run again. To repeat a one-shot test, bump `cpu.runId` or `network.runId` - the
run id is part of the Job name. The two ids are independent.

Job specs are immutable. Changing any run parameter (workers, duration, bitrate, image tag) while
a Job of the current run id exists makes the sync fail until the run id is bumped as well.

## Safety defaults

- `cpu.nodes` has no default and must be set; the CPU limit equals `cpu.workers` (8 of 16
  threads by default), so the kubelet, etcd and the API server keep CPU time.
- `network.bitrateMbps` (500) is the total per test and is divided by `network.streams`;
  `0` removes the cap. In `sustained` mode with both paths every node sends and receives
  `2 x sustainedBitrateMbps`.
- `cpu.enabled` together with `network.enabled` requires `allowCombined: true`. In `once` mode the
  CPU Jobs finish before the first network Job starts; for CPU load during a network test use
  `cpu.mode: sustained`.

Things to watch while a test runs: etcd leader changes and peer round-trip time, API server
latency, NIC errors and link flaps, CPU temperature and frequency, router temperature.

## Emergency stop

Does not depend on git or ArgoCD:

```bash
kubectl delete namespace <release namespace>
```

ArgoCD recreates the namespace and the workloads on its next sync while the flag is still `true`,
so set it to `false` afterwards. The stop is executed by the same control plane the test loads.

## Notes

- The namespace needs `pod-security.kubernetes.io/enforce: privileged`: the host path uses
  `hostNetwork`.
- iperf3 servers keep listening on `network.port` (on the node IP for the host path) for as long
  as `network.enabled` is `true`, also after a one-shot run has finished.
- The difference between the host and pod paths is the end-to-end datapath difference (MTU,
  encapsulation), not an isolated measure of CNI overhead.
- Deleting a completed Job by hand makes ArgoCD self-heal recreate it, which runs the test again.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| allowCombined | bool | `false` |  |
| cpu.durationSeconds | int | `300` |  |
| cpu.enabled | bool | `false` |  |
| cpu.method | string | `"matrixprod"` |  |
| cpu.mode | string | `"once"` |  |
| cpu.nodes | list | `[]` |  |
| cpu.resources.limits.memory | string | `"256Mi"` |  |
| cpu.resources.requests.cpu | string | `"100m"` |  |
| cpu.resources.requests.memory | string | `"64Mi"` |  |
| cpu.runId | string | `"1"` |  |
| cpu.workers | int | `8` |  |
| image.name | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-stress"` |  |
| image.tag | string | `"0.1.0"` |  |
| network.backoffSeconds | int | `30` |  |
| network.bitrateMbps | int | `500` |  |
| network.durationSeconds | int | `30` |  |
| network.enabled | bool | `false` |  |
| network.mode | string | `"once"` |  |
| network.paths[0] | string | `"host"` |  |
| network.paths[1] | string | `"pod"` |  |
| network.port | int | `15201` |  |
| network.repetitions | int | `1` |  |
| network.resources.limits.memory | string | `"128Mi"` |  |
| network.resources.requests.cpu | string | `"50m"` |  |
| network.resources.requests.memory | string | `"32Mi"` |  |
| network.runId | string | `"1"` |  |
| network.streams | int | `1` |  |
| network.sustainedBitrateMbps | int | `250` |  |
| network.warmupSeconds | int | `3` |  |
| nodes | list | `[]` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/configmap.yaml | helm | 0 |
