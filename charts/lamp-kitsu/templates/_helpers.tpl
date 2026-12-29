{{/*
Expand the name of the chart.
*/}}
{{- define "kitsu.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "kitsu.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "kitsu.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "kitsu.labels" -}}
helm.sh/chart: {{ include "kitsu.chart" . }}
{{ include "kitsu.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "kitsu.selectorLabels" -}}
app.kubernetes.io/name: {{ include "kitsu.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "kitsu.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "kitsu.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Env vars every zou process (API, events, migrate/bootstrap Jobs) needs to
reach Postgres and Redis and to sign tokens. SECRET_KEY/DB_PASSWORD/KV
password come from envFrom in the Deployment/Job itself - this only covers
the plain values.
*/}}
{{- define "kitsu.zouEnv" -}}
- name: DB_HOST
  value: {{ .Values.postgres.host | quote }}
- name: DB_PORT
  value: {{ .Values.postgres.port | quote }}
- name: DB_USERNAME
  value: {{ .Values.postgres.user | quote }}
- name: DB_DATABASE
  value: {{ .Values.postgres.database | quote }}
{{- if .Values.redis.enabled }}
- name: KV_HOST
  value: {{ .Values.redis.fullnameOverride }}-master
- name: KV_PORT
  value: "6379"
{{- end }}
- name: DOMAIN_NAME
  value: {{ .Values.domainName | quote }}
- name: DOMAIN_PROTOCOL
  value: {{ .Values.domainProtocol | quote }}
{{- if .Values.redis.enabled }}
- name: KV_PASSWORD
  valueFrom:
    secretKeyRef:
      name: {{ .Values.redis.auth.existingSecret }}
      key: {{ .Values.redis.auth.existingSecretPasswordKey }}
{{- end }}
{{- end }}

{{- define "kitsu.jobQueueEnv" -}}
- name: ENABLE_JOB_QUEUE
  value: "True"
- name: TMP_DIR
  value: /opt/zou/previews/tmp
{{- end }}
