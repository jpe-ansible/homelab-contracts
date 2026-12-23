# AI telemetry labels

`ansible/files/ai_telemetry_labels.json` is the one definition of the labels
every AI tool sets. The names follow the
[OpenTelemetry conventions for generative AI][genai] at the release in
`semantic_conventions_genai`.

- `resource_attributes` are start settings. `required` labels must be present,
  and a label with `values` accepts only those values.
- A label with `"router": false` belongs to the caller. A router leaves it out
  and passes on what the caller sent.
- `span_attributes` are set per step by the tool or the router.

## Ansible filter

```yaml
OTEL_SERVICE_NAME: example-app
OTEL_RESOURCE_ATTRIBUTES: >-
  {{ {
       'service.name': 'example-app',
       'host.name': inventory_hostname,
       'deployment.environment.name': 'production',
       'langfuse.trace.tags': 'chat',
     } | dryvist.homelab.otel_resource_attributes }}
```

A router uses `otel_resource_attributes(router=true)`.

The filter fails on an unknown label, a missing required label, an empty value,
or a value outside a fixed list. `OTEL_SERVICE_NAME` overrides `service.name`,
so a launcher can share one attribute string between several tools. Labels hold
no personal data and no secrets.

[genai]: https://github.com/open-telemetry/semantic-conventions-genai
