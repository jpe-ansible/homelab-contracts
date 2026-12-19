# Secret path resolvers

The `dryvist.homelab.secret_path` Ansible filter, `bin/secret-path` command,
and `tofu/modules/secret-path` module resolve paths from named components,
using the secrets arrangement's `services` list for ordinary paths and
mirrored config paths when their zone is omitted. They use the grammar and
closed field vocabularies in
`schemas/secrets-arrangement-v1.json`.

## Ansible filter

Pass a mapping and the arrangement's service declarations. For ordinary paths
without a supplied zone, the filter determines the zone from the arrangement.
The two-part config form remains available for `config/<service>/<instance>`
and does not require a service declaration. Non-secret values belong in the
`config` mount; secret values stay in their secret leaves. A config leaf can
also mirror a secret leaf's zone, service, instance, and access path:

```yaml
config_parts:
  config: true
  zone: ext-saas
  service: example-device
  instance: main
  access: rw
  setting: SERIAL_NUMBER
```

The mirrored form resolves as `config/ext-saas/example-device/main/rw`. When a
path form omits `zone`, pass the arrangement's `services` list to resolve it,
just as for an ordinary secret path. The field form does not need a zone and
includes access for a mirrored config leaf:

```yaml
config_field:
  config: true
  service: example-svc
  instance: example-instance
  access: ro
  setting: URL
```

```jinja2
{{ config_parts | dryvist.homelab.secret_path(services=arrangement.services) }}
{{ config_field | dryvist.homelab.secret_path(form='field') }}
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

The module needs a resolvable zone for mirrored config because it returns every
form together.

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
incompatible selectors. The two-part config form resolves from service and
instance alone; the mirrored form requires an access value and resolves its
zone from the arrangement when a path form omits it. Config mappings reject
`scope`. For the logical, path, data and metadata forms without a zone, the
filter and the CLI use the arrangement to find the declared zone and validate
any supplied zone against it; the mount and field forms need no zone. The
OpenTofu module returns every form together, so it requires each service and
instance to resolve to exactly one declared zone. The CLI never prints the
arrangement or secret values.
