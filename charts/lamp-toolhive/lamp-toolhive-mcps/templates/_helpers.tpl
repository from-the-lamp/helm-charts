{{/*
Pod-template annotations applied to every MCPServer this chart renders, so
that the backing Secret (ExternalSecrets-synced from Vault) rotating or being
recreated always triggers a pod restart via Reloader - without this, a
rotated/recreated secret leaves the running pod on its old (now invalid)
value until someone restarts it by hand. VirtualMCPServer resources
(lamp-toolhive-vmcps) and the toolhive-operator's own checksum-based restart
for them are a separate, already-covered mechanism; backend MCPServer pods
(this chart) have no equivalent built-in, so Reloader is the only thing that
closes this gap for them.
*/}}
{{- define "lamp-toolhive-mcps.podAnnotations" -}}
reloader.stakater.com/auto: "true"
{{- end -}}

{{/*
telemetryConfigRef applied to every MCPServer this chart renders, pointing at
the single shared MCPTelemetryConfig (templates/telemetry/mcptelemetryconfig.yaml)
so all backends expose Prometheus metrics on the toolhive-operator's diagnostics
port (9464) without an OTel collector in between. No-op when telemetry.enabled
is false.
*/}}
{{- define "lamp-toolhive-mcps.telemetryConfigRef" -}}
{{- if .Values.telemetry.enabled -}}
telemetryConfigRef:
  name: {{ .Values.telemetry.configName }}
{{- end -}}
{{- end -}}

{{- define "lamp-toolhive-mcps.proxySpread" -}}
resourceOverrides:
  proxyDeployment:
    affinity:
      podAntiAffinity:
        preferredDuringSchedulingIgnoredDuringExecution:
          - weight: 100
            podAffinityTerm:
              topologyKey: kubernetes.io/hostname
              labelSelector:
                matchLabels:
                  app: {{ .name }}
    {{- with .proxyRequestTimeout }}
    env:
      - name: TOOLHIVE_PROXY_REQUEST_TIMEOUT
        value: {{ . | quote }}
    {{- end }}
{{- end -}}

{{- define "lamp-toolhive-mcps.commonSpec" -}}
groupRef:
  name: {{ .item.groupRef | default .root.Values.mcp.defaults.groupRef }}
permissionProfile:
  type: builtin
  name: {{ .root.Values.mcp.defaults.permissionProfile }}
{{- with (include "lamp-toolhive-mcps.telemetryConfigRef" .root) }}
{{ . }}
{{- end }}
{{ include "lamp-toolhive-mcps.proxySpread" (dict "name" "mcpserver" "proxyRequestTimeout" .item.proxyRequestTimeout) }}
audit:
  enabled: true
{{- end -}}

{{/*
The MCPToolConfig document optionally attached to an item via item.toolConfig
(toolsFilter/toolsOverride). Shared by lamp-toolhive-mcps.server (every
MCPServer type) and templates/remote/mcpremoteproxy.yaml (the only
MCPRemoteProxy type that supports it).
*/}}
{{- define "lamp-toolhive-mcps.toolConfig" -}}
{{- with .item.toolConfig }}
---
apiVersion: toolhive.stacklok.dev/v1beta1
kind: MCPToolConfig
metadata:
  name: {{ $.item.name }}-tool-config
spec:
  {{- with .toolsFilter }}
  toolsFilter:
    {{- toYaml . | nindent 4 }}
  {{- end }}
  {{- with .toolsOverride }}
  toolsOverride:
    {{- toYaml . | nindent 4 }}
  {{- end }}
{{- end }}
{{- end -}}

{{/*
Single data-driven renderer for every templates/<type>/mcpserver.yaml.

Called as:
  {{- include "lamp-toolhive-mcps.servers" (dict "root" $ "type" "<valuesKey>") }}

<valuesKey> is the key under .Values.mcp for this type (e.g. "s3",
"kelosConsole"). It must also be the suffix of a "lamp-toolhive-mcps.<type>"
define in the same file, which receives (dict "root" $ "item" $item "type"
$cfg) - $cfg being .Values.mcp.<type> itself, for type-wide settings like
.image - and returns YAML (not a Helm map) with the keys:

  spec:    MCPServer.spec fields this type owns outright: image (required),
           transport (default "stdio"), args, mcpPort, proxyPort,
           serviceAccount, secrets (toolhive's own secretKeyRef-less
           mechanism), env (literal name/value pairs; item.env is appended
           to this, never replaces it).
  container: additions to the "mcp" container beyond image/resources:
           env (e.g. valueFrom.secretKeyRef, unlike spec.env above),
           volumeMounts, livenessProbe.
  pod:     additions to the pod spec: volumes, serviceAccountName,
           nodeSelector.
  sidecars: extra containers after "mcp" (only templates/vault).
  podLabels: labels on the pod template (only templates/gitlab).
  name:    full object name override, skipping the "mcp-" prefix (only
           templates/gcloud).

item.resources (if set) becomes the "mcp" container's resources.
*/}}
{{- define "lamp-toolhive-mcps.servers" -}}
{{- $root := .root -}}
{{- $typeKey := .type -}}
{{- $cfg := index $root.Values.mcp $typeKey -}}
{{- if $cfg.enabled -}}
{{- range $item := $cfg.mcps -}}
{{- if ne $item.enabled false -}}
{{- $raw := include (printf "lamp-toolhive-mcps.%s" $typeKey) (dict "root" $root "item" $item "type" $cfg) -}}
{{- $data := $raw | fromYaml -}}
{{- if hasKey $data "Error" -}}
{{- fail (printf "lamp-toolhive-mcps.%s rendered invalid YAML for item %s: %s" $typeKey $item.name $data.Error) -}}
{{- end -}}
{{ include "lamp-toolhive-mcps.server" (dict "root" $root "item" $item "data" $data) }}
{{- end -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{- define "lamp-toolhive-mcps.server" -}}
{{- $root := .root -}}
{{- $item := .item -}}
{{- $data := .data -}}
{{- $spec := $data.spec | default dict -}}
{{- $container := $data.container | default dict -}}
{{- $pod := $data.pod | default dict -}}
{{- $hasMcpContainer := or $item.resources $container.env $container.volumeMounts $container.livenessProbe -}}
---
apiVersion: toolhive.stacklok.dev/v1beta1
kind: MCPServer
metadata:
  name: {{ $data.name | default (printf "mcp-%s" $item.name) }}
spec:
  image: {{ $spec.image }}
  transport: {{ $spec.transport | default "stdio" }}
  {{- with $spec.args }}
  args:
    {{- toYaml . | nindent 4 }}
  {{- end }}
  {{- with $spec.mcpPort }}
  mcpPort: {{ . }}
  {{- end }}
  {{- with $spec.proxyPort }}
  proxyPort: {{ . }}
  {{- end }}
  {{- with $spec.serviceAccount }}
  serviceAccount: {{ . }}
  {{- end }}
  {{- include "lamp-toolhive-mcps.commonSpec" (dict "root" $root "item" $item) | nindent 2 }}
  {{- with $item.toolConfig }}
  toolConfigRef:
    name: {{ $item.name }}-tool-config
  {{- end }}
  {{- with ($item.authzConfigRef | default $root.Values.mcp.defaults.authzConfigRef) }}
  authzConfigRef:
    name: {{ . }}
  {{- end }}
  {{- with $spec.secrets }}
  secrets:
    {{- toYaml . | nindent 4 }}
  {{- end }}
  podTemplateSpec:
    metadata:
      annotations:
        {{- include "lamp-toolhive-mcps.podAnnotations" $root | nindent 8 }}
      {{- with $data.podLabels }}
      labels:
        {{- toYaml . | nindent 8 }}
      {{- end }}
    {{- if or $pod.serviceAccountName $pod.nodeSelector $hasMcpContainer $data.sidecars $pod.volumes }}
    spec:
      {{- with $pod.serviceAccountName }}
      serviceAccountName: {{ . }}
      {{- end }}
      {{- with $pod.nodeSelector }}
      nodeSelector:
        {{- toYaml . | nindent 8 }}
      {{- end }}
      {{- if or $hasMcpContainer $data.sidecars }}
      containers:
        {{- if $hasMcpContainer }}
        - name: mcp
          {{- with $item.resources }}
          resources:
            {{- toYaml . | nindent 12 }}
          {{- end }}
          {{- with $container.env }}
          env:
            {{- toYaml . | nindent 12 }}
          {{- end }}
          {{- with $container.volumeMounts }}
          volumeMounts:
            {{- toYaml . | nindent 12 }}
          {{- end }}
          {{- with $container.livenessProbe }}
          livenessProbe:
            {{- toYaml . | nindent 12 }}
          {{- end }}
        {{- end }}
        {{- with $data.sidecars }}
        {{- toYaml . | nindent 8 }}
        {{- end }}
      {{- end }}
      {{- with $pod.volumes }}
      volumes:
        {{- toYaml . | nindent 8 }}
      {{- end }}
    {{- end }}
  {{- $envList := concat ($spec.env | default list) ($item.env | default list) }}
  {{- with $envList }}
  env:
    {{- toYaml . | nindent 4 }}
  {{- end }}
{{ include "lamp-toolhive-mcps.toolConfig" (dict "item" $item) }}
{{- end -}}
