# Secret path resolvers

The `dryvist.homelab.secret_path` Ansible filter, `bin/secret-path` command,
and `tofu/modules/secret-path` module resolve paths from named components,
using the secrets arrangement's `services` list for non-config paths. They use
the grammar and closed field vocabularies in
`schemas/secrets-arrangement-v1.json`.

## Ansible filter

Pass a mapping and the arrangement's service declarations. For ordinary paths
without a supplied zone, the filter determines the zone from the arrangement.
Config paths never require a service and instance declaration; they resolve
from those two components alone:

```yaml
secret_parts:
  service: example-svc
  instance: example-instance
  access: ro
```

```jinja2
{{ secret_parts | dryvist.homelab.secret_path(services=arrangement.services) }}
```

## CLI

The command reads an arrangement from a file or standard input. Without
`--arrangement`, it fetches `openbao/arrangement` from the config mount through
the caller's `bao` environment. It prints only the requested path or field:

```sh
bin/secret-path --service example-svc --instance example-instance --access ro \
  --arrangement arrangement.json
bin/secret-path --service example-svc --instance example-instance --access ro \
  --kind API_TOKEN --form field --arrangement - < arrangement.json
```

## OpenTofu module

The module uses the consumer-configured `hashicorp/vault` provider and reads
the same arrangement document. It returns `mount`, mount-relative `name`,
optional `field`, and `logical` outputs:

```hcl
module "secret_path" {
  source   = "git::https://github.com/jpe-ansible/homelab-contracts.git//tofu/modules/secret-path?ref=v5"
  service  = "example-svc"
  instance = "example-instance"
  access   = "ro"
  kind     = "API_TOKEN"
}
```

All three resolvers reject malformed segments, invalid field words, and
incompatible selectors. Config paths never require an arrangement declaration
and resolve from service and instance alone. For ordinary paths without a
zone, the filter uses services to find the declared zone; the CLI and OpenTofu
module require each service and instance to resolve to exactly one declared
zone and validate any supplied zone against it. The CLI never prints the
arrangement or secret values.
