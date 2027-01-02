# lamp-toolhive-mcps

![Version: 0.0.114](https://img.shields.io/badge/Version-0.0.114-informational?style=flat-square)

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| externalSecrets.creationPolicy | string | `"Orphan"` |  |
| externalSecrets.kind | string | `"ClusterSecretStore"` |  |
| externalSecrets.name | string | `"vault"` |  |
| externalSecrets.refreshInterval | string | `"1m"` |  |
| mcp.aave.enabled | bool | `true` |  |
| mcp.aave.mcps[0].name | string | `"aave"` |  |
| mcp.aave.remoteUrl | string | `"https://mcp.aave.com"` |  |
| mcp.alchemy.enabled | bool | `true` |  |
| mcp.alchemy.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-alchemy-mcp:latest"` |  |
| mcp.alchemy.mcps[0].name | string | `"alchemy"` |  |
| mcp.alchemy.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.alchemy.mcps[0].token.property | string | `"alchemy_api_key"` |  |
| mcp.alphavantage.enabled | bool | `true` |  |
| mcp.alphavantage.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-alphavantage-mcp:1.0.6"` |  |
| mcp.alphavantage.mcps[0].name | string | `"alphavantage"` |  |
| mcp.alphavantage.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.alphavantage.mcps[0].token.property | string | `"alphavantage_api_key"` |  |
| mcp.argocd.enabled | bool | `false` |  |
| mcp.argocd.image | string | `""` |  |
| mcp.argocd.mcps | list | `[]` |  |
| mcp.argocd.tokenRefresher.audience | string | `"argocd"` |  |
| mcp.argocd.tokenRefresher.duration | int | `86400` |  |
| mcp.atlassian.enabled | bool | `true` |  |
| mcp.atlassian.image | string | `"xuanxdev/atlassian-mcp:latest"` |  |
| mcp.atlassian.mcps[0].domain | string | `"jirasolutions.atlassian.net"` |  |
| mcp.atlassian.mcps[0].email | string | `"artem.zverev@v-soft.dev"` |  |
| mcp.atlassian.mcps[0].name | string | `"jira-cas"` |  |
| mcp.atlassian.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.atlassian.mcps[0].token.property | string | `"atlassian_token_cas"` |  |
| mcp.atlassian.mcps[1].domain | string | `"artyomzverev.atlassian.net"` |  |
| mcp.atlassian.mcps[1].email | string | `"artyom.zverev@protonmail.com"` |  |
| mcp.atlassian.mcps[1].name | string | `"jira-from-the-lamp"` |  |
| mcp.atlassian.mcps[1].token.key | string | `"toolhive"` |  |
| mcp.atlassian.mcps[1].token.property | string | `"jira_token_from_the_lamp"` |  |
| mcp.bambu.enabled | bool | `false` |  |
| mcp.bambu.image | string | `""` |  |
| mcp.bambu.mcps | list | `[]` |  |
| mcp.bambu.rclone.image | string | `"rclone/rclone:1.76"` |  |
| mcp.bitbucket.enabled | bool | `false` |  |
| mcp.bitbucket.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-bitbucket-mcp:latest"` |  |
| mcp.bitbucket.mcps | list | `[]` |  |
| mcp.blender.enabled | bool | `false` |  |
| mcp.blender.mcpPort | int | `8000` |  |
| mcp.blender.mcps | list | `[]` |  |
| mcp.cao.enabled | bool | `false` |  |
| mcp.cao.image | string | `""` |  |
| mcp.cao.mcps | list | `[]` |  |
| mcp.clickhouse.enabled | bool | `false` |  |
| mcp.clickhouse.image | string | `"us-central1-docker.pkg.dev/database-toolbox/toolbox/toolbox:1.19.0"` |  |
| mcp.clickhouse.mcps | list | `[]` |  |
| mcp.coingecko.enabled | bool | `true` |  |
| mcp.coingecko.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-coingecko-mcp:1.0.2"` |  |
| mcp.coingecko.mcps[0].name | string | `"coingecko"` |  |
| mcp.coingecko.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.coingecko.mcps[0].token.property | string | `"coingecko_demo_api_key"` |  |
| mcp.defaults.authzConfigRef | string | `""` |  |
| mcp.defaults.groupRef | string | `"mcp-tools"` |  |
| mcp.defaults.permissionProfile | string | `"network"` |  |
| mcp.defilamaFreeApi.enabled | bool | `true` |  |
| mcp.defilamaFreeApi.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-defilama-free-api-mcp:0.1.0"` |  |
| mcp.defilamaFreeApi.mcps[0].name | string | `"defilama-free-api"` |  |
| mcp.defilamaYields.enabled | bool | `true` |  |
| mcp.defilamaYields.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-defilama-yields-mcp:0.1.3"` |  |
| mcp.defilamaYields.mcps[0].name | string | `"defilama-yields"` |  |
| mcp.defillama.enabled | bool | `false` |  |
| mcp.defillama.mcps[0].name | string | `"defillama"` |  |
| mcp.defillama.remoteUrl | string | `"https://mcp.defillama.com/mcp"` |  |
| mcp.etherscan.enabled | bool | `true` |  |
| mcp.etherscan.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-etherscan-mcp:latest"` |  |
| mcp.etherscan.mcps[0].name | string | `"etherscan"` |  |
| mcp.etherscan.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.etherscan.mcps[0].token.property | string | `"etherscan_api_key"` |  |
| mcp.gcloud.enabled | bool | `false` |  |
| mcp.gcloud.image | string | `"europe-central2-docker.pkg.dev/common-infra-4585/docker-images/gcloud-mcp:0.1.0"` |  |
| mcp.gcloud.mcps | list | `[]` |  |
| mcp.github.enabled | bool | `true` |  |
| mcp.github.image | string | `"ghcr.io/github/github-mcp-server:v2.3.0"` |  |
| mcp.github.mcps | list | `[]` |  |
| mcp.gitlab.enabled | bool | `true` |  |
| mcp.gitlab.image | string | `"zereight050/gitlab-mcp:3.4.1"` |  |
| mcp.gitlab.mcps[0].apiUrl | string | `"https://gitlab.com/api/v4"` |  |
| mcp.gitlab.mcps[0].env[0].name | string | `"GITLAB_TOOLSETS"` |  |
| mcp.gitlab.mcps[0].env[0].value | string | `"core,merge_requests,pipelines,ci,repositories"` |  |
| mcp.gitlab.mcps[0].name | string | `"gitlab"` |  |
| mcp.gitlab.mcps[0].permissionMode | string | `"full"` |  |
| mcp.gitlab.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.gitlab.mcps[0].token.property | string | `"gitlab_token_from_the_lamp"` |  |
| mcp.gitlab.mcps[1].apiUrl | string | `"https://gitlab.v-soft.dev/api/v4"` |  |
| mcp.gitlab.mcps[1].name | string | `"gitlab-cas-dev"` |  |
| mcp.gitlab.mcps[1].permissionMode | string | `"full"` |  |
| mcp.gitlab.mcps[1].token.key | string | `"toolhive"` |  |
| mcp.gitlab.mcps[1].token.property | string | `"gitlab_token_cas_dev"` |  |
| mcp.gitlab.mcps[2].apiUrl | string | `"https://gitlab.v-gitops.cc/api/v4"` |  |
| mcp.gitlab.mcps[2].name | string | `"gitlab-cas-gitops"` |  |
| mcp.gitlab.mcps[2].permissionMode | string | `"full"` |  |
| mcp.gitlab.mcps[2].token.key | string | `"toolhive"` |  |
| mcp.gitlab.mcps[2].token.property | string | `"gitlab_token_cas_gitops"` |  |
| mcp.googlemaps.enabled | bool | `true` |  |
| mcp.googlemaps.mcps[0].name | string | `"googlemaps-grounding"` |  |
| mcp.googlemaps.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.googlemaps.mcps[0].token.property | string | `"googlemaps_grounding_lite_api_key"` |  |
| mcp.googlemaps.remoteUrl | string | `"https://mapstools.googleapis.com/mcp"` |  |
| mcp.grafana.enabled | bool | `false` |  |
| mcp.grafana.image | string | `"grafana/mcp-grafana:2.10.0"` |  |
| mcp.grafana.mcps | list | `[]` |  |
| mcp.imageGen.enabled | bool | `false` |  |
| mcp.imageGen.image | string | `""` |  |
| mcp.imageGen.mcps | list | `[]` |  |
| mcp.immich.baseUrl | string | `"http://immich-server.immich.svc.cluster.local:2283"` |  |
| mcp.immich.enabled | bool | `true` |  |
| mcp.immich.image | string | `"ghcr.io/drolosoft/immich-photo-manager:latest"` |  |
| mcp.immich.mcpPort | int | `8626` |  |
| mcp.immich.mcps[0].name | string | `"immich"` |  |
| mcp.immich.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.immich.mcps[0].token.property | string | `"immich_api_key"` |  |
| mcp.jira.enabled | bool | `false` |  |
| mcp.jira.image | string | `"ghcr.io/sooperset/mcp-atlassian:0.24.11"` |  |
| mcp.jira.mcps | list | `[]` |  |
| mcp.kafka.enabled | bool | `false` |  |
| mcp.kafka.image | string | `"ghcr.io/tuannvm/kafka-mcp-server:2.0.2"` |  |
| mcp.kafka.mcps | list | `[]` |  |
| mcp.kaneo.enabled | bool | `true` |  |
| mcp.kaneo.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-kaneo-mcp:1.0.0"` |  |
| mcp.kaneo.mcps | list | `[]` |  |
| mcp.kargo.enabled | bool | `false` |  |
| mcp.kargo.image | string | `""` |  |
| mcp.kargo.mcps | list | `[]` |  |
| mcp.kelosConsole.enabled | bool | `false` |  |
| mcp.kelosConsole.image | string | `""` |  |
| mcp.kelosConsole.mcps | list | `[]` |  |
| mcp.kitsu.enabled | bool | `false` |  |
| mcp.kitsu.image | string | `"ghcr.io/estienneg/kitsu-mcp:0.6.0"` |  |
| mcp.kitsu.mcps | list | `[]` |  |
| mcp.kitsu.rclone.image | string | `"rclone/rclone:1.76"` |  |
| mcp.kubernetes.enabled | bool | `true` |  |
| mcp.kubernetes.image | string | `"quay.io/containers/kubernetes_mcp_server:v0.1.3"` |  |
| mcp.kubernetes.mcpPort | int | `8080` |  |
| mcp.kubernetes.mcps[0].name | string | `"kubernetes"` |  |
| mcp.kubernetes.mcps[0].serviceAccount | string | `"kubernetes-mcp"` |  |
| mcp.kubernetes.mcps[1].kubeconfig.key | string | `"toolhive"` |  |
| mcp.kubernetes.mcps[1].kubeconfig.property | string | `"kubeconfig-prod-1"` |  |
| mcp.kubernetes.mcps[1].name | string | `"oracle-1"` |  |
| mcp.kubernetes.mcps[2].kubeconfig.key | string | `"toolhive"` |  |
| mcp.kubernetes.mcps[2].kubeconfig.property | string | `"kubeconfig-prod-0"` |  |
| mcp.kubernetes.mcps[2].name | string | `"oracle-0"` |  |
| mcp.letsfg.enabled | bool | `true` |  |
| mcp.letsfg.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-letsfg-mcp:1.1.3"` |  |
| mcp.letsfg.mcps[0].name | string | `"letsfg"` |  |
| mcp.linkedin.enabled | bool | `true` |  |
| mcp.linkedin.image | string | `"stickerdaniel/linkedin-mcp-server:latest"` |  |
| mcp.linkedin.mcps[0].name | string | `"linkedin"` |  |
| mcp.linkedin.mcps[0].sessionClaimSize | string | `"2Gi"` |  |
| mcp.mealie.baseUrl | string | `"http://mealie.mealie.svc.cluster.local:9000"` |  |
| mcp.mealie.enabled | bool | `false` |  |
| mcp.mealie.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-mealie-mcp:1.0.0"` |  |
| mcp.mealie.mcpPort | int | `8765` |  |
| mcp.mealie.mcps | list | `[]` |  |
| mcp.oracle.enabled | bool | `true` |  |
| mcp.oracle.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-oracle-mcp:latest"` |  |
| mcp.oracle.mcps[0].config.key | string | `"toolhive"` |  |
| mcp.oracle.mcps[0].config.property | string | `"oracle_config"` |  |
| mcp.oracle.mcps[0].keyFiles[0].name | string | `"lamp-prod-0.pem"` |  |
| mcp.oracle.mcps[0].keyFiles[0].property | string | `"oracle_key_lamp_prod_0"` |  |
| mcp.oracle.mcps[0].keyFiles[1].name | string | `"lamp-prod-1.pem"` |  |
| mcp.oracle.mcps[0].keyFiles[1].property | string | `"oracle_key_lamp_prod_1"` |  |
| mcp.oracle.mcps[0].name | string | `"oracle-prod-0"` |  |
| mcp.oracle.mcps[0].profile | string | `"lamp-prod-0"` |  |
| mcp.oracle.mcps[1].config.key | string | `"toolhive"` |  |
| mcp.oracle.mcps[1].config.property | string | `"oracle_config"` |  |
| mcp.oracle.mcps[1].keyFiles[0].name | string | `"lamp-prod-0.pem"` |  |
| mcp.oracle.mcps[1].keyFiles[0].property | string | `"oracle_key_lamp_prod_0"` |  |
| mcp.oracle.mcps[1].keyFiles[1].name | string | `"lamp-prod-1.pem"` |  |
| mcp.oracle.mcps[1].keyFiles[1].property | string | `"oracle_key_lamp_prod_1"` |  |
| mcp.oracle.mcps[1].name | string | `"oracle-prod-1"` |  |
| mcp.oracle.mcps[1].profile | string | `"lamp-prod-1"` |  |
| mcp.playwright.enabled | bool | `false` |  |
| mcp.playwright.image | string | `"mcr.microsoft.com/playwright/mcp:v0.0.86"` |  |
| mcp.playwright.mcpPort | int | `8931` |  |
| mcp.playwright.mcps | list | `[]` |  |
| mcp.postgres.enabled | bool | `false` |  |
| mcp.postgres.image | string | `"us-central1-docker.pkg.dev/database-toolbox/toolbox/toolbox:1.19.0"` |  |
| mcp.postgres.mcps | list | `[]` |  |
| mcp.redis.enabled | bool | `false` |  |
| mcp.redis.image | string | `"us-central1-docker.pkg.dev/database-toolbox/toolbox/toolbox:1.19.0"` |  |
| mcp.redis.mcps | list | `[]` |  |
| mcp.remote.enabled | bool | `false` |  |
| mcp.remote.mcps | list | `[]` |  |
| mcp.s3.enabled | bool | `true` |  |
| mcp.s3.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-s3-mcp:1.0.0"` |  |
| mcp.s3.mcps[0].accessKeyProperty | string | `"s3_access_key_id"` |  |
| mcp.s3.mcps[0].bucket | string | `"example"` |  |
| mcp.s3.mcps[0].endpoint | string | `"https://s3.amazonaws.com"` |  |
| mcp.s3.mcps[0].name | string | `"s3"` |  |
| mcp.s3.mcps[0].region | string | `"us-east-1"` |  |
| mcp.s3.mcps[0].secretKeyProperty | string | `"s3_secret_access_key"` |  |
| mcp.s3.mcps[0].vaultKey | string | `"toolhive"` |  |
| mcp.searxng.enabled | bool | `false` |  |
| mcp.searxng.image | string | `"isokoliuk/mcp-searxng:2.15.0"` |  |
| mcp.searxng.mcps | list | `[]` |  |
| mcp.sentry.enabled | bool | `true` |  |
| mcp.sentry.image | string | `"ghcr.io/stacklok/dockyard/npx/sentry-mcp-server:0.51.0"` |  |
| mcp.sentry.mcps | list | `[]` |  |
| mcp.sheets.enabled | bool | `true` |  |
| mcp.sheets.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-google-sheets:latest"` |  |
| mcp.sheets.mcps[0].credentials.key | string | `"toolhive"` |  |
| mcp.sheets.mcps[0].credentials.property | string | `"sheets-mcp"` |  |
| mcp.sheets.mcps[0].name | string | `"sheets"` |  |
| mcp.slack.enabled | bool | `true` |  |
| mcp.slack.image | string | `"ghcr.io/korotovsky/slack-mcp-server:v1.3.0"` |  |
| mcp.slack.mcps[0].name | string | `"slack-cas"` |  |
| mcp.slack.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.slack.mcps[0].token.property | string | `"slack_token_cas"` |  |
| mcp.ssh.enabled | bool | `true` |  |
| mcp.ssh.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-ssh-mcp:1.0.2"` |  |
| mcp.ssh.mcps[0].config | string | `"[[profiles]]\nname = \"ssh-oracle-prod-0\"\nhost = \"CHANGEME\"\nuser = \"mcpview\"\nauth = \"key\"\nkeyRef = \"/mnt/ssh-mcp-input/mcpview_key\"\nrole = \"viewer\"\nreadOnly = true\n"` |  |
| mcp.ssh.mcps[0].keyFiles[0].name | string | `"mcpview_key"` |  |
| mcp.ssh.mcps[0].keyFiles[0].property | string | `"ssh_key_oracle_prod_0"` |  |
| mcp.ssh.mcps[0].name | string | `"ssh-oracle-prod-0"` |  |
| mcp.ssh.mcps[0].vaultKey | string | `"toolhive"` |  |
| mcp.ssh.mcps[1].config | string | `"[[profiles]]\nname = \"ssh-oracle-prod-1\"\nhost = \"CHANGEME\"\nuser = \"mcpview\"\nauth = \"key\"\nkeyRef = \"/mnt/ssh-mcp-input/mcpview_key\"\nrole = \"viewer\"\nreadOnly = true\n"` |  |
| mcp.ssh.mcps[1].keyFiles[0].name | string | `"mcpview_key"` |  |
| mcp.ssh.mcps[1].keyFiles[0].property | string | `"ssh_key_oracle_prod_1"` |  |
| mcp.ssh.mcps[1].name | string | `"ssh-oracle-prod-1"` |  |
| mcp.ssh.mcps[1].vaultKey | string | `"toolhive"` |  |
| mcp.talos.enabled | bool | `false` |  |
| mcp.talos.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-talos-mcp:latest"` |  |
| mcp.talos.mcps | list | `[]` |  |
| mcp.terraformDocs.enabled | bool | `false` |  |
| mcp.terraformDocs.image | string | `"hashicorp/terraform-mcp-server:1.4.1"` |  |
| mcp.terraformDocs.mcps | list | `[]` |  |
| mcp.thegraph.enabled | bool | `true` |  |
| mcp.thegraph.image | string | `"registry.gitlab.com/from-the-lamp/infra/docker-images/lamp-thegraph-mcp:latest"` |  |
| mcp.thegraph.mcps[0].name | string | `"thegraph"` |  |
| mcp.thegraph.mcps[0].token.key | string | `"toolhive"` |  |
| mcp.thegraph.mcps[0].token.property | string | `"thegraph_api_key"` |  |
| mcp.vault.address | string | `"http://vault.vault:8200"` |  |
| mcp.vault.authMount | string | `"kubernetes"` |  |
| mcp.vault.enabled | bool | `false` |  |
| mcp.vault.image | string | `"hashicorp/vault-mcp-server:0.2.0"` |  |
| mcp.vault.mcps | list | `[]` |  |
| mcp.vault.proxy.image | string | `"hashicorp/vault:2.2.2"` |  |
| mcp.vault.proxy.port | int | `8100` |  |
| mcp.victoriametrics.enabled | bool | `false` |  |
| mcp.victoriametrics.image | string | `"ghcr.io/victoriametrics/mcp-victoriametrics:v1.23.0"` |  |
| mcp.victoriametrics.mcps | list | `[]` |  |
| telemetry.configName | string | `"toolhive-prometheus"` |  |
| telemetry.enabled | bool | `false` |  |
# Trivy scan - Helm Chart

## Report Summary

| Target | Type | Misconfigurations |
| --- | --- | --- |
| templates/aave/mcpremoteproxy.yaml | helm | 0 |
| templates/alchemy/externalsecret.yaml | helm | 0 |
| templates/alchemy/mcpserver.yaml | helm | 0 |
| templates/alphavantage/externalsecret.yaml | helm | 0 |
| templates/alphavantage/mcpserver.yaml | helm | 0 |
| templates/atlassian/externalsecret.yaml | helm | 0 |
| templates/atlassian/mcpserver.yaml | helm | 0 |
| templates/coingecko/externalsecret.yaml | helm | 0 |
| templates/coingecko/mcpserver.yaml | helm | 0 |
| templates/defilama-free-api/mcpserver.yaml | helm | 0 |
| templates/defilama-yields/mcpserver.yaml | helm | 0 |
| templates/etherscan/externalsecret.yaml | helm | 0 |
| templates/etherscan/mcpserver.yaml | helm | 0 |
| templates/gitlab/externalsecret.yaml | helm | 0 |
| templates/gitlab/mcpserver.yaml | helm | 0 |
| templates/googlemaps/externalsecret.yaml | helm | 0 |
| templates/googlemaps/mcpremoteproxy.yaml | helm | 0 |
| templates/immich/externalsecret.yaml | helm | 0 |
| templates/immich/mcpserver.yaml | helm | 0 |
| templates/kubernetes/externalsecret.yaml | helm | 0 |
| templates/kubernetes/mcpserver.yaml | helm | 0 |
| templates/kubernetes/rbac.yaml | helm | 1 |
| templates/letsfg/mcpserver.yaml | helm | 0 |
| templates/linkedin/mcpserver.yaml | helm | 0 |
| templates/oracle/externalsecret.yaml | helm | 0 |
| templates/oracle/mcpserver.yaml | helm | 0 |
| templates/s3/externalsecret.yaml | helm | 0 |
| templates/s3/mcpserver.yaml | helm | 0 |
| templates/sheets/externalsecret.yaml | helm | 0 |
| templates/sheets/mcpserver.yaml | helm | 0 |
| templates/slack/externalsecret.yaml | helm | 0 |
| templates/slack/mcpserver.yaml | helm | 0 |
| templates/ssh/configmap.yaml | helm | 0 |
| templates/ssh/externalsecret.yaml | helm | 0 |
| templates/ssh/mcpserver.yaml | helm | 0 |
| templates/thegraph/externalsecret.yaml | helm | 0 |
| templates/thegraph/mcpserver.yaml | helm | 0 |

## templates/kubernetes/rbac.yaml

### KSV-0053 (HIGH): Exec into Pods

ClusterRole 'toolhive-mcp-pods-exec' should not have access to resource '["pods/exec"]' for verbs ["create", "update", "patch", "delete", "deletecollection", "impersonate", "*"]

- Resolution: Remove write permission verbs for resource 'pods/exec'
- See: https://avd.aquasec.com/misconfig/ksv-0053
- Location: `templates/kubernetes/rbac.yaml:7-9`

```
7:   - apiGroups: [""]
8:     resources: ["pods/exec"]
9:     verbs: ["create"]
```
