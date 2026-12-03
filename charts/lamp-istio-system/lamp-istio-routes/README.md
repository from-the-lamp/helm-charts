# lamp-istio-routes

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| httpRoutes[0].hosts[0] | string | `"CHANGE-ME.invalid"` |  |
| httpRoutes[0].name | string | `"book"` |  |
| httpRoutes[0].parentRefs[0].name | string | `"istio-gateway-internal"` |  |
| httpRoutes[0].parentRefs[0].namespace | string | `"istio-system"` |  |
| httpRoutes[0].rules[0].backendRefs[0].name | string | `"argocd-argocd-server"` |  |
| httpRoutes[0].rules[0].backendRefs[0].port | int | `80` |  |
| serviceEntries | list | `[]` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/http-routes.yaml | helm | 0 |
