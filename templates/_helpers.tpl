{{- define "openscad.labels" -}}
app.kubernetes.io/name: openscad
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version }}
{{- end }}

{{- define "openscad.guiSelector" -}}
app.kubernetes.io/name: openscad
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: gui
{{- end }}

{{- define "openscad.containerSecurity" -}}
allowPrivilegeEscalation: false
capabilities:
  drop: ["ALL"]
{{- end }}

{{- define "openscad.mcpSelector" -}}
app.kubernetes.io/name: openscad
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: mcp
{{- end }}

{{- define "openscad.exportsSelector" -}}
app.kubernetes.io/name: openscad
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: exports
{{- end }}
