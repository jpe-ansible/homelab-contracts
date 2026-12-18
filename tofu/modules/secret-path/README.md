# Secret path resolver

This module derives an OpenBao KV v2 mount and path from the shared secrets
arrangement. Configure the `hashicorp/vault` provider for OpenBao in the
consumer root. The module reads the arrangement document from
`config/openbao/arrangement` by default; `arrangement_mount` and
`arrangement_name` can point to another KV v2 location.

The provider-backed module passes the document to the pure `resolve`
submodule. That submodule reports invalid requests through its `error` output;
the outer module turns a non-null error into a failed output precondition.
Consumers use the outer module's `mount`, `name`, `field`, and `logical` outputs.

Choose exactly one of `access`, `scope`, or `config = true`. `kind` and
`setting` are optional; when omitted, the `field` output is null. Non-config
service and instance pairs must be declared by exactly one zone. Config paths
also require the service and instance pair to be declared exactly once. A
supplied `zone` must match that declaration. Segment grammar, access values,
and field words are validated against `schemas/secrets-arrangement-v1.json`.

```hcl
module "secret_path" {
  source = "git::https://github.com/jpe-ansible/homelab-contracts.git//tofu/modules/secret-path?ref=v5"

  service  = "example-svc"
  instance = "example-instance"
  access   = "ro"
  kind     = "API_TOKEN"
}

locals {
  mount = module.secret_path.mount
  name  = module.secret_path.name
  field = module.secret_path.field
}
```

The provider reads the arrangement document only. The module does not read a
secret at the resolved path.

The module, pure resolver, and shared-case harness each have OpenTofu tests.
The shared harness checks every case marked for `tofu` in
`tests/secret_path/cases.json`, including both accepted results and refusals.
