# homelab-contracts

[![CI][ci-badge]][ci]
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Single source of truth for the **dryvist homelab cross-repo contracts** —
both the data shapes and the small shared tools that enforce them:

- JSON Schema for `ansible_inventory.json` (the inventory artifact produced by IaC and
  consumed downstream) — including the `constants` block that carries the service /
  syslog / NetFlow / notification / vector-DB port values
- Versioned history under `versions/<vX.Y.Z>/` so breaking changes are structurally enforceable
- `bin/flow-lock` — the OpenBao-backed lease for coordinated non-IaC mutation
  tools such as `deployment.json` edits
- `bin/bao-approle` — shared OpenBao AppRole login, token revocation and GitHub installation-token CLI
- `bin/deployment-json` — locked, schema-gated access to the canonical
  `deployment.json` object
- `bin/secret-path` and `tofu/modules/secret-path/` — shared resolvers for
  validated OpenBao paths and field names
- `ansible/roles/bao_approle_cli` — installs the shared AppRole CLI on Debian guests
- `scripts/semaphore-run` — managed Semaphore task dispatch (`list`, `start`,
  `wait`, `log`, `stop`); the API token is read from OpenBao once per call
- `scripts/run-ansible` — one `ansible-playbook` run with an OpenBao-signed SSH certificate; each per-caller behaviour
  is an opt-in `RUN_ANSIBLE_*` option, documented in the script header
- `ansible/roles/inventory_resolve` — the shared inventory-resolution role
  consumed by the ansible repos (replaces per-repo copy-paste)
- `ansible/roles/apt_cache_client` — the shared apt cache client (apt
  `Proxy-Auto-Detect` hook + `apt.conf.d` drop-in) so every guest installs
  packages through the homelab's internal apt caches, first live cache wins
- `ansible/roles/cribl_edge` — native Cribl Edge install (tarball, `mode-edge`,
  systemd). Needed by both `ansible-proxmox-apps` (Edge containers) and
  `ansible-proxmox` (every Proxmox host), so it lives here rather than in
  either
- `ansible/roles/cribl_packs` — installs versioned Cribl packs from GitHub
  releases into the local config tree. Packs are the unit of Cribl config;
  prefer them over templating `inputs.yml` / `routes.yml` per node
- `ansible/roles/converge_gate` (also `ansible/playbooks/converge_gate.yml`,
  usable directly as `import_playbook: dryvist.homelab.converge_gate`) — the
  converge wall-clock budget gate, checked between stages of a site
  playbook. Derives its cap from Semaphore's forwarded per-task duration
  ceiling minus a margin, so a run stops cleanly, with a PLAY RECAP and a
  scoped rerun hint, before Semaphore's own kill fires

Formerly `homelab-schemas`; renamed when the shared flow tooling moved in
(the contract repo now ships the enforcement, not just the shape).

## Locking boundaries

Terrakube serializes OpenTofu runs with its native per-workspace lock. Do not
wrap a Terrakube or local OpenTofu run in the global `flow-lock` lease.

## Deletion guard on `deployment-json put`

`put` compares the file against the currently published object and **refuses**
when any `containers.*` key would disappear, unless every vanishing key is named:

```sh
deployment-json put FILE --schema SCHEMA --allow-delete NAME[,NAME...]
```

The lease guarantees exclusivity, not correctness, and schema validation cannot
see a deletion — so a file re-based off a stale working copy silently drops every
guest added since. This is the non-empty-but-lossy sibling of the existing
"a blank input must never plan a destroy" check. An unreadable or empty published
object refuses rather than assuming nothing is lost, and a `containers`-less one
refuses unless FILE also lacks `containers`; an absent object, or neither file having
a `containers` key, skips the guard.
`FLOW_LOCK_BOOTSTRAP=1` skips it, as it skips the lease.

For the remaining non-IaC multi-step mutation tools, one OpenBao KV v2 lease
(`secret/data/locks/global`, create-if-absent via
`cas=0`, TTL + background renewal, CAS takeover of expired leases) is the only
path to runtime credentials. `flow-lock status` shows the holder;
`flow-lock break --reason ...` force-breaks with an audit entry. Consumers pin
this repo by release tag (Nix flake input) and get `flow-lock` in their dev
shell.

## Installation

This repo is consumed, not installed. There is nothing to install locally except validation tooling:

```sh
# One-time: install check-jsonschema (via Nix, no global install needed)
nix run nixpkgs#check-jsonschema -- --version

# Mermaid CLI (used by docs/assets/ rendering)
nix run nixpkgs#mermaid-cli -- --version
```

## Usage

```sh
# Validate the example fixture against the schema
bash tests/validate.sh

# Re-render mermaid diagrams (the CI gate enforces this)
nix run nixpkgs#mermaid-cli -- -i docs/assets/ecosystem-context.mmd -o docs/assets/ecosystem-context.svg --quiet
```

A consumer pins this repo by tag or full SHA and reads the schema from the
pinned checkout — for example, a JSON Schema validation step against
`schemas/ansible-inventory-v1.json`. Port values are not a separate file; they
ride in the inventory artifact's `constants` block, validated by that schema.
Pinning by tag or SHA keeps the resolution deterministic.

### Application deployment catalog

`schemas/apps-catalog-v1.json` defines a version 1 file contract for application
selection, infrastructure references, and flat shared dependencies. Each app
declares its area, enabled state, role, inventory group, infrastructure keys, and
dependency keys. Every field is required; reference lists may be empty but cannot
contain duplicates. Dependency records declare infrastructure, role, and group
only, so dependencies cannot form cycles.

App, area, role, group, and dependency identifiers use lowercase Ansible names.
Infrastructure-unit IDs match `^[a-z][a-z0-9_]*$`: a lowercase letter followed by
lowercase letters, digits, or underscores.
Consumers check that referenced dependencies, infrastructure, roles, and inventory
groups exist. The schema validates the document shape without resolving these
references. The example contains synthetic names only.

`examples/apps_catalog.json` is the shared selection fixture: `all` selects
`example_app`, `example_worker`, and `other_app`; `area/example_area` selects the
first 2; `app/example_area/example_app` selects only `example_app`.
`example_optional` is disabled. The first 2 apps share `example_database`;
`example_worker` also needs `example_shared`, whose infrastructure list is empty.

```sh
check-jsonschema --schemafile schemas/apps-catalog-v1.json examples/apps_catalog.json
check-jsonschema --schemafile tests/apps_catalog/invalid.schema.json tests/apps_catalog/fixtures/*.json
```

## Secret path resolvers

The `dryvist.homelab.secret_path` Ansible filter, `bin/secret-path` command,
and `tofu/modules/secret-path` module resolve paths from named components and
the secrets arrangement's `services` list. They use the grammar and closed
field vocabularies in `schemas/secrets-arrangement-v1.json`; consumers do not
need to embed an OpenBao mount or path.

The filter accepts a mapping and can resolve the zone from the arrangement:

```yaml
secret_parts:
  service: example-svc
  instance: example-instance
  access: ro
```

```jinja2
{{ secret_parts | dryvist.homelab.secret_path(services=arrangement.services) }}
```

The command prints the selected form. It reads an arrangement document from a
file or stdin, or fetches `openbao/arrangement` from the `config` mount using
the caller's `bao` environment:

```sh
bin/secret-path --service example-svc --instance example-instance --access ro \
  --arrangement examples/secrets_arrangement.json
bin/secret-path --service example-svc --instance example-instance --access ro \
  --kind API_TOKEN --form field --arrangement - < arrangement.json
```

The OpenTofu module uses a consumer-configured `hashicorp/vault` provider and
reads the same arrangement document. It returns `mount`, mount-relative `name`,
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

All three resolvers reject malformed segments, invalid field words, and invalid
selector combinations. The CLI and OpenTofu module also require the service and
instance to resolve to exactly one declared zone and verify a supplied zone
against that declaration. The CLI does not print the arrangement or any secret
value.

## Model ID ownership scan

Consumer repositories can call the shared workflow to reject model IDs copied
outside their model catalog, policy, and role-map files. List those SSOT paths
and intentional history paths as newline-separated globs; `catalog_ref`
defaults to the floating `v5` release tag.

```yaml
jobs:
  model-id-contract:
    uses: jpe-ansible/homelab-contracts/.github/workflows/model-id-retype-scan.yml@v5
    with:
      ssot_globs: |
        config/model-catalog.json
        config/model-policy.json
        config/model-roles.json
      exempt_globs: |
        docs/model-history/**
        CHANGELOG.md
```

## Why

Before this repo existed, the inventory shape was duplicated across multiple
places and drift between copies was caught only at runtime, usually mid-deploy.

Centralising the schema gives us:

| Benefit | Mechanism |
| --- | --- |
| Compile-time parity | One published schema, pinned by tag or SHA, validated wherever the inventory is read |
| Single constants surface | Port values ride in the inventory's `constants` block (schema-validated), defined once upstream and never duplicated here |
| Breaking-change gate | CI diffs `schemas/` vs `versions/<vX.Y.Z>/`; shape changes need a snapshot (ADR 0003), major bumps human-reviewed via release-please |
| One human-edit surface | The schema and port constants are edited here once, then republished |

## Repository layout

```text
schemas/
  ansible-inventory-v1.json    # JSON Schema (draft 2020-12) for the inventory artifact, incl. the `constants` port block
  secrets-arrangement-v1.json  # JSON Schema (draft 2020-12) for an OpenBao secrets arrangement document
bin/
  flow-lock                    # Non-IaC mutation lease + gated credential injection
  bao-approle                  # Shared AppRole login, revoke-self and GitHub installation-token CLI
  deployment-json              # Locked, schema-gated deployment.json fetch/edit/put
  secret-path                  # Arrangement-backed OpenBao path and field resolver
tofu/modules/secret-path/      # OpenTofu resolver module
scripts/
  semaphore-run                # Managed Semaphore task dispatch (list, start, wait, log, stop)
  run-ansible                  # One ansible-playbook run with an OpenBao-signed SSH certificate
ansible/
  roles/inventory_resolve/     # Shared inventory-resolution role (pin via requirements.yml)
  roles/apt_cache_client/      # Shared apt cache client (Proxy-Auto-Detect hook + 00proxy drop-in)
  roles/cribl_edge/            # Cribl Edge install — hosts AND containers
  roles/cribl_packs/           # Versioned Cribl packs from GitHub releases
  roles/converge_gate/         # Converge wall-clock budget gate, checked between stages
  playbooks/converge_gate.yml  # import_playbook: dryvist.homelab.converge_gate passthrough
examples/
  ansible_inventory.json       # Reference example matching the v1 schema (used as CI fixture)
versions/
  v1.0.0/
    ansible-inventory.json     # Frozen v1.0.0 schema (compared against schemas/ on every PR)
tests/
  validate.sh                  # One-line check-jsonschema invocation
  flow-lock.bats               # CLI-contract tests for bin/
  semaphore-run.bats           # CLI-contract tests for scripts/semaphore-run
  run-ansible.bats             # CLI-contract tests for scripts/run-ansible
docs/
  adr/                         # Architectural decision records
  assets/                      # Mermaid `.mmd` sources + rendered `.svg`
flake.nix                      # packages.bao-approle, packages.flow-lock, packages.semaphore-run, packages.run-ansible + dev shell (consumers pin by tag)
.github/workflows/
  ci-gate.yml                  # Thin caller of the org CI gate (profile: ansible)
  ci.yml                       # Schema checks, shape-snapshot gate, shellcheck, bats, ansible-lint, role contract tests
  release-please.yml           # release-please managed CHANGELOG + tags
  mermaid-render-check.yml     # Re-renders .mmd; fails PR on diff
  review-thread-resolver.yml   # Resolves stale bot review threads on PR events
```

## How to bump the schema

1. **Patch / additive change** (new optional field, new constant): bump `1.0.x` → `1.0.x+1`.
   - Edit `schemas/ansible-inventory-v1.json`
   - Copy current `schemas/` contents to `versions/v1.0.x+1/`
   - release-please picks up the `fix:` commit and tags
2. **Minor / additive in a backward-compatible way** (new required field with a default in consumers,
   new optional cluster block): bump `1.x.y` → `1.x+1.0`.
   - Same workflow, but commit prefix is `feat:`
3. **Major / breaking change** (rename, removal, type change): bump `x.y.z` → `x+1.0.0`.
   - Major bumps are **human-only**: edit `.release-please-manifest.json` manually
   - Add a `versions/v2.0.0/` directory with the new shape
   - Add a `docs/adr/<NNNN>-v2-migration.md` explaining the break + migration path
   - Open a tracking issue in every consumer before merging

CI gate:

```sh
diff -u versions/v1.0.0/ansible-inventory.json schemas/ansible-inventory-v1.json
# Any diff requires a corresponding versions/<bump>/ directory or CI fails
```

## Local development

```sh
# Validate example fixture against the schema
bash tests/validate.sh

# Re-render mermaid diagrams (CI gate enforces this)
nix run nixpkgs#mermaid-cli -- -i docs/assets/ecosystem-context.mmd -o docs/assets/ecosystem-context.svg --quiet
```

## License

MIT — see [LICENSE](LICENSE).

---

> Part of a [larger ecosystem of ~40 repos](https://docs.jacobpevans.com) — see how it all fits together.

[ci]: https://github.com/jpe-ansible/homelab-contracts/actions/workflows/ci.yml
[ci-badge]: https://github.com/jpe-ansible/homelab-contracts/actions/workflows/ci.yml/badge.svg
