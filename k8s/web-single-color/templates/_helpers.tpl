{{/*
Lista de versões: cada arquivo em versions/*.yaml é mesclado por cima
dos padrões do values.yaml. Retorna um YAML com a chave "apps".
*/}}
{{- define "webcolors.apps" -}}
{{- $defaults := .Values | toYaml | fromYaml -}}
{{- $apps := list -}}
{{- range $path, $_ := .Files.Glob "versions/*.yaml" -}}
{{- $version := $.Files.Get $path | fromYaml -}}
{{- if not $version.name -}}
{{- fail (printf "%s: o campo 'name' é obrigatório" $path) -}}
{{- end -}}
{{- $apps = append $apps (mergeOverwrite (deepCopy $defaults) $version) -}}
{{- end -}}
{{- dict "apps" $apps | toYaml -}}
{{- end -}}
