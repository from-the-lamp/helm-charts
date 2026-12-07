{{- define "lamp-tailscale-nodes.egressSidecarContainer" -}}
Object.spec.initContainers{
  name: {{ .name | quote }},
  image: {{ printf "%s:%s" .root.Values.image.name .root.Values.image.tag | quote }},
  restartPolicy: "Always",
  securityContext: Object.spec.initContainers.securityContext{
    privileged: true,
    runAsUser: 0,
    runAsGroup: 0,
    runAsNonRoot: false
  },
  {{- with .cfg.resources }}
  resources: Object.spec.initContainers.resources{
    requests: {{ toJson (.requests | default dict) }},
    limits: {{ toJson (.limits | default dict) }}
  },
  {{- end }}
  env: [
    Object.spec.initContainers.env{
      name: "TS_HOSTNAME",
      valueFrom: Object.spec.initContainers.env.valueFrom{
        fieldRef: Object.spec.initContainers.env.valueFrom.fieldRef{
          fieldPath: "metadata.name"
        }
      }
    },
    Object.spec.initContainers.env{
      name: "TS_AUTHKEY",
      valueFrom: Object.spec.initContainers.env.valueFrom{
        secretKeyRef: Object.spec.initContainers.env.valueFrom.secretKeyRef{
          name: {{ printf "%s-auth" .name | quote }},
          key: "TS_AUTHKEY"
        }
      }
    },
    Object.spec.initContainers.env{name: "TS_USERSPACE", value: "false"},
    Object.spec.initContainers.env{name: "TS_KUBE_SECRET", value: ""},
    Object.spec.initContainers.env{name: "TS_EXTRA_ARGS", value: {{ join " " .args | quote }}}
    {{- range .cfg.extraEnv }},
    Object.spec.initContainers.env{name: {{ .name | quote }}, value: {{ .value | quote }}}
    {{- end }}
  ]
}
{{- end }}
