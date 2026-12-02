# lamp-opa-policy

![Version: 0.0.2](https://img.shields.io/badge/Version-0.0.2-informational?style=flat-square)

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.storeName | string | `"vault"` |  |
| policy | string | `""` |  |
| secrets[0].key | string | `""` |  |
| secrets[0].vaultKey | string | `""` |  |
| secrets[0].vaultProperty | string | `""` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/configmap.yaml | helm | 0 |
| templates/externalsecret.yaml | helm | 0 |
