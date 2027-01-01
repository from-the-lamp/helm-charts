{{- define "stress.image" -}}
{{ .Values.image.name }}:{{ .Values.image.tag }}
{{- end -}}

{{- define "stress.nodeNames" -}}
{{- $names := list -}}
{{- range .Values.nodes }}
{{- $names = append $names .name -}}
{{- end -}}
{{- toJson $names -}}
{{- end -}}

{{- define "stress.validate" -}}
{{- $modes := list "once" "sustained" -}}
{{- $names := include "stress.nodeNames" . | fromJsonArray -}}
{{- range .Values.nodes }}
{{- if or (not .name) (not .ip) }}
{{- fail "every nodes entry needs both name and ip" }}
{{- end }}
{{- end }}
{{- if and .Values.cpu.enabled .Values.network.enabled (not .Values.allowCombined) }}
{{- fail "cpu.enabled and network.enabled together require allowCombined: true" }}
{{- end }}
{{- if .Values.cpu.enabled }}
{{- if not (has .Values.cpu.mode $modes) }}
{{- fail (printf "cpu.mode must be once or sustained, got %q" .Values.cpu.mode) }}
{{- end }}
{{- if not .Values.cpu.nodes }}
{{- fail "cpu.enabled requires an explicit cpu.nodes list" }}
{{- end }}
{{- range .Values.cpu.nodes }}
{{- if not (has . $names) }}
{{- fail (printf "cpu.nodes entry %q is not listed in nodes" .) }}
{{- end }}
{{- end }}
{{- if lt (int .Values.cpu.workers) 1 }}
{{- fail "cpu.workers must be at least 1" }}
{{- end }}
{{- end }}
{{- if .Values.network.enabled }}
{{- if not (has .Values.network.mode $modes) }}
{{- fail (printf "network.mode must be once or sustained, got %q" .Values.network.mode) }}
{{- end }}
{{- if lt (len .Values.nodes) 2 }}
{{- fail "network.enabled requires at least two nodes" }}
{{- end }}
{{- if not .Values.network.paths }}
{{- fail "network.enabled requires at least one entry in network.paths" }}
{{- end }}
{{- range .Values.network.paths }}
{{- if not (has . (list "host" "pod")) }}
{{- fail (printf "network.paths entry must be host or pod, got %q" .) }}
{{- end }}
{{- end }}
{{- if lt (int .Values.network.streams) 1 }}
{{- fail "network.streams must be at least 1" }}
{{- end }}
{{- end }}
{{- end -}}

{{- define "stress.podSecurityContext" -}}
runAsNonRoot: true
runAsUser: 10001
runAsGroup: 10001
seccompProfile:
  type: RuntimeDefault
{{- end -}}

{{- define "stress.containerSecurityContext" -}}
allowPrivilegeEscalation: false
capabilities:
  drop:
    - ALL
{{- end -}}

{{- define "stress.nodeAffinity" -}}
nodeAffinity:
  requiredDuringSchedulingIgnoredDuringExecution:
    nodeSelectorTerms:
      - matchExpressions:
          - key: kubernetes.io/hostname
            operator: In
            values:
              {{- toYaml . | nindent 14 }}
{{- end -}}

{{- define "stress.bitrate" -}}
{{- $mbps := int (index . 0) -}}
{{- $streams := int (index . 1) -}}
{{- if eq $mbps 0 -}}
0
{{- else -}}
{{ div (mul $mbps 1000) $streams }}K
{{- end -}}
{{- end -}}

{{- define "stress.netClientContainer" -}}
- name: iperf3
  image: {{ include "stress.image" .root }}
  command:
    - /bin/sh
    - /scripts/net-client.sh
  env:
    - name: MODE
      value: {{ .root.Values.network.mode | quote }}
    - name: RUN_ID
      value: {{ .root.Values.network.runId | quote }}
    - name: NET_PATH
      value: {{ .path | quote }}
    - name: SOURCE
      valueFrom:
        fieldRef:
          fieldPath: spec.nodeName
    - name: PORT
      value: {{ .root.Values.network.port | quote }}
    - name: DURATION
      value: {{ .root.Values.network.durationSeconds | quote }}
    - name: WARMUP
      value: {{ .root.Values.network.warmupSeconds | quote }}
    - name: REPETITIONS
      value: {{ .root.Values.network.repetitions | quote }}
    - name: STREAMS
      value: {{ .root.Values.network.streams | quote }}
    - name: BITRATE
      value: {{ .bitrate | quote }}
    - name: BACKOFF
      value: {{ .root.Values.network.backoffSeconds | quote }}
    - name: IMAGE
      value: {{ include "stress.image" .root | quote }}
    {{- with .extraEnv }}
    {{- toYaml . | nindent 4 }}
    {{- end }}
  securityContext:
    {{- include "stress.containerSecurityContext" . | nindent 4 }}
  resources:
    {{- toYaml .root.Values.network.resources | nindent 4 }}
  volumeMounts:
    - name: scripts
      mountPath: /scripts
      readOnly: true
{{- end -}}
