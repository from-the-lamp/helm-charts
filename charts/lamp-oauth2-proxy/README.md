# lamp-oauth2-proxy

![Version: 1.2.2](https://img.shields.io/badge/Version-1.2.2-informational?style=flat-square)

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://oauth2-proxy.github.io/manifests | oauth2-proxy | 10.7.4 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| credentials.clientIdProperty | string | `"oauth-client-id"` |  |
| credentials.clientSecretProperty | string | `"oauth-client-secret"` |  |
| credentials.cookieSecretProperty | string | `"cookie-secret"` |  |
| credentials.enabled | bool | `false` |  |
| credentials.remoteSecretKey | string | `"oauth2-proxy"` |  |
| credentials.secretName | string | `"oauth2-proxy-credentials"` |  |
| externalSecrets.creationPolicy | string | `"Owner"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1h"` |  |
| oauth2-proxy.config.cookieName | string | `"eikooc"` |  |
| oauth2-proxy.deploymentAnnotations."reloader.stakater.com/auto" | string | `"true"` |  |
| oauth2-proxy.extraArgs.cookie-csrf-expire | string | `"5m"` |  |
| oauth2-proxy.extraArgs.cookie-csrf-per-request | bool | `true` |  |
| oauth2-proxy.extraArgs.cookie-secure | bool | `false` |  |
| oauth2-proxy.extraArgs.email-domain | string | `"*"` |  |
| oauth2-proxy.extraArgs.gitlab-group | string | `"from-the-lamp"` |  |
| oauth2-proxy.extraArgs.oidc-issuer-url | string | `"https://gitlab.com"` |  |
| oauth2-proxy.extraArgs.pass-access-token | bool | `true` |  |
| oauth2-proxy.extraArgs.pass-authorization-header | bool | `true` |  |
| oauth2-proxy.extraArgs.provider | string | `"gitlab"` |  |
| oauth2-proxy.extraArgs.reverse-proxy | bool | `true` |  |
| oauth2-proxy.extraArgs.scope | string | `"openid email"` |  |
| oauth2-proxy.extraArgs.set-authorization-header | bool | `true` |  |
| oauth2-proxy.extraArgs.set-xauthrequest | bool | `true` |  |
| oauth2-proxy.extraArgs.skip-provider-button | bool | `true` |  |
| oauth2-proxy.extraArgs.upstream | string | `"static://200"` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
