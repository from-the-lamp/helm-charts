# lamp-kubernetes-coredns

![Version: 0.0.1](https://img.shields.io/badge/Version-0.0.1-informational?style=flat-square)

Custom CoreDNS Corefile override for kube-system (static B2 host entry, internal DNS zone)

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| corefile | string | `".:53 {\n    errors\n    health {\n        lameduck 5s\n    }\n    ready\n    log . {\n        class error\n    }\n    prometheus :9153\n\n    kubernetes cluster.local in-addr.arpa ip6.arpa {\n        pods insecure\n        fallthrough in-addr.arpa ip6.arpa\n        ttl 30\n    }\n    hosts {\n        45.11.38.254 s3.eu-central-003.backblazeb2.com\n        fallthrough\n    }\n    forward . /etc/resolv.conf {\n       max_concurrent 1000\n    }\n    cache 30 {\n       disable success cluster.local\n       disable denial cluster.local\n    }\n    loop\n    reload\n    loadbalance\n}\nfrom-the-lamp.work:53 {\n    errors\n    cache 30\n    forward . 172.27.80.94\n}\n"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/configmap.yaml | helm | 0 |
