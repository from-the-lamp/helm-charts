{{- define "lamp-litellm.remoteRef" -}}
{{- if not .key }}{{ fail (printf "lamp-litellm: %s needs .key" .name) }}{{ end -}}
key: {{ .key }}
{{- with .property }}
property: {{ . }}
{{- end }}
{{- end -}}

{{- define "lamp-litellm.chatgptAuthPvcName" -}}
{{- $claimName := "" -}}
{{- range (index .Values "litellm-helm" "volumes") -}}
{{- if eq .name "chatgpt-auth-persistent" -}}
{{- $claimName = .persistentVolumeClaim.claimName -}}
{{- end -}}
{{- end -}}
{{- if not $claimName -}}
{{- fail "lamp-litellm: litellm-helm.volumes has no entry named \"chatgpt-auth-persistent\" with persistentVolumeClaim.claimName set - that entry is the single source of truth for the PVC this chart creates" -}}
{{- end -}}
{{- $claimName -}}
{{- end -}}
