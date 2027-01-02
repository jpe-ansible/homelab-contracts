# inventory_resolve

Shared resolution of the published OpenTofu inventory, replacing a
copy-pasted resolution block in each ansible repo's `load_tofu.yml`.

Source priority (first match wins):

1. `TOFU_INVENTORY_PATH` — explicit local path (tests, pins)
2. OpenBao KV v2 — `config/data/iac/proxmox`, whose `json` field contains the
   base inventory document. Set `inventory_resolve_kv_name: ""` to skip this
   source when the S3 object holds keys that the KV document does not
3. Published S3 artifact — the homelab RustFS object, using credentials read
   natively from OpenBao `secret/platform/object-storage`, when KV returns 404,
   OpenBao is unreachable, or `BAO_ADDR` / `BAO_TOKEN` is empty
4. Runner cache — `$HOME/.cache/inventory_resolve/ansible_inventory.json`, the
   last artifact this runner downloaded successfully, used only while it is
   younger than `inventory_resolve_cache_max_age_hours` (72 by default)

The S3 artifact is tried before the runner cache for each of those KV fallback
conditions. The role retries a KV HTTP 5xx for about 30 seconds. Any KV HTTP
status other than 200 or 404 then fails the resolution. When `tofu_data` is
not already defined from a validated KV response, `include_vars` loads the
selected file at `tofu_inventory_resolved`; that guard preserves inventory data
already loaded from KV.

With a base from KV or the S3 artifact, the role adds the guests of every object
under `inventory_resolve_tier_prefix` in the same bucket.

The published object is the only source of live infrastructure data. The cache
is not a second opinion about currency — it exists so that a store outage does
not take every run down with it, including the runs that would repair the
store. It is written only after a store download passes the role's own
validation (parse plus required keys), a hit is announced in the play output
with its age and the store error, and the apply-owed detector below still runs
on a cached artifact and fails open exactly as it does for a store download.
An inventory that resolves from none of the three is a hard failure naming
each source and what went wrong.

This list is the canonical statement of the resolution order. Consumer repos
link here rather than restating it.

On success the role leaves two facts for the consumer:

- `tofu_inventory_resolved` — the path that won
- `tofu_data` — the parsed inventory (via `include_vars`)

Repo-specific validation and `add_host` group mapping stay in the consumer —
pass `inventory_resolve_required_keys` for top-level key checks.
Set `inventory_resolve_fail_when_unresolved: false` only when the consumer has
its own explicit static or DNS fallback.

The controller supplies only `BAO_ADDR` and `BAO_TOKEN`. The OpenBao path must
contain `S3_ENDPOINT`, `S3_ACCESS_KEY_ID`, `S3_SECRET_ACCESS_KEY`, and optionally
`S3_REGION`. Object-store credentials remain in Ansible memory and are never
exported into the shell.

## Installation

Pin via `requirements.yml`:

```yaml
roles:
  - name: inventory_resolve
    src: https://github.com/jpe-ansible/homelab-contracts.git
    scm: git
    version: <release tag>
```

## Usage

```yaml
# consumer playbook (localhost play)
- name: Resolve the published inventory
  ansible.builtin.include_role:
    name: inventory_resolve
  vars:
    inventory_resolve_required_keys: [containers, nodes, domain]
```

## Optional private ingress sources

`inventory_resolve_ingress_sources` defaults to `[]`. Each source has one absolute
`path` or exact `s3_uri`:

```yaml
inventory_resolve_ingress_sources:
  - s3_uri: s3://example-inventory/apps/biz/docker/inventory.json
```

Local fixtures use `- path: /absolute/path/inventory.json`. S3 uses existing store
credentials and `amazon.aws.s3_object`, without discovery or cache fallback.
Missing, unreadable, or malformed configured sources fail.

Sources require the base's guest `domain`, a `containers` map of backend `fqdn`
values, and `ingress`. Required route fields: `name`, single-label `hostname`,
`group`, `ip`, integer `port`, HTTP(S) `scheme`, `sso: true`, and `public: false`;
only `ui` is optional. `public` is an input-only marker, removed from the common
route output. Imports control one frontend and backend without ownership:
`fqdn`, `apex`, `host_aliases`, `backends`, `owner`, and other fields are unsupported.
The backend must match a
source guest FQDN; shared `authelia` is required. Only ingress is appended.

`inventory_resolve_ingress_base_domain` is required for imports and defaults to
`PROXMOX_SUBDOMAIN`, matching Traefik. Override it when Traefik's base differs.
Collisions compare full frontend names and aliases, ignoring DNS case and a final
dot. Existing `fqdn` wins, then apex, then nonempty `hostname`/`name` under that
base. Route names still compare exactly. Guest maps,
nodes, constants, public-ingress settings, and tier merging remain unchanged.

## Containers that are ready for ssh

`tasks_from: container_ssh_ready` answers which containers a consumer can reach
over ssh. It needs `tofu_data` and sets `inventory_resolve_ssh_ready`, the list
of keys from `tofu_data.containers` that declare `ansible_connection: ssh` and
present an Ed25519 host key on port 22. One `ssh-keyscan` process asks all of
them at once, also in check mode. It names the declared containers that
presented no key and never fails; the consumer keeps its own connection for
those.

```yaml
- name: Find the containers that are ready for ssh
  ansible.builtin.include_role:
    name: dryvist.homelab.inventory_resolve
    tasks_from: container_ssh_ready
```

The controller needs `ssh-keyscan` (OpenSSH client). Without it the list is empty.

## Containers as inventory hosts

`tasks_from: add_containers` turns containers into hosts. The consumer names the
groups it needs and the tags a container must carry for each; a container joins
a group when it has all of them. It needs `tofu_data` and adds each match also
to `lxc_containers`.

```yaml
- name: Add the containers this repository works with
  ansible.builtin.include_role:
    name: dryvist.homelab.inventory_resolve
    tasks_from: add_containers
  vars:
    inventory_resolve_container_groups:
      haproxy_group: [haproxy]
      cribl_edge: [cribl, edge]
```

A container that is ready for ssh is reached at its own name, any other through
its declared node with `community.proxmox.proxmox_pct_remote`. Every host gets
`container_ip` and `proxmox_vmid`. Containers tagged `oci-app` are left out. A
requested group without a container fails the run. The key file for both
connections comes from the environment variable `PROXMOX_SSH_KEY_PATH`.

## Virtual machines as inventory hosts

`tasks_from: add_vms` turns the machines under `tofu_data.docker_vms` into
hosts. The consumer names the groups it needs and the tags a machine must
carry for each; a machine joins a group when it has all of them. It needs
`tofu_data` and adds each match also to `docker_vms`.

```yaml
- name: Add the virtual machines this repository works with
  ansible.builtin.include_role:
    name: dryvist.homelab.inventory_resolve
    tasks_from: add_vms
  vars:
    inventory_resolve_vm_groups:
      build_farm: [builder]
      data_frontend: [database, frontend]
```

A machine is reached at its `ip` over `ssh` unless its entry declares another
`ansible_connection`, logs in as `debian`, and gets `container_ip` and
`proxmox_vmid`. The key file comes from the environment variable
`PROXMOX_SSH_KEY_PATH`. A requested group without a machine fails the run.

When the run wrapper exports `SSH_KNOWN_HOSTS_FILE`, every added machine whose
host vars carry a reviewed `ssh_host_key` is pinned into that per-run file with
`ansible.builtin.known_hosts`, in check mode too; when the variable is empty
there is no such file and the step is skipped. The controller needs
`ssh-keygen` (OpenSSH client) for the pin.

## Is an apply owed?

After loading the artifact, the role answers one more question: was this
artifact built from the desired state that exists *right now*?

That link has no other signal. An apply only re-renders the artifact, and a
converge only consumes whatever the artifact currently says, so a desired-state
edit that was never applied leaves every converge acting on an artifact that
contradicts it — producing a confidently wrong result rather than an error. The
ordering that avoids it is **apply, then converge**; doing them the other way
round is silently wrong.

The producer stamps a fingerprint of the desired-state document into the
artifact (`desired_state.etag`, schema 2.1.0+): the object's ETag, or `kv:<time>`
for the OpenBao KV copy. The role re-reads the live document with the
credentials it already holds and compares. Only the fingerprint is published:
the timestamp worth reporting is when desired state last *changed*, which the
same live read returns, whereas a copy inside the artifact could only describe
the state it was already built from. Exports:

| Fact | Meaning |
| --- | --- |
| `tofu_desired_state_published` | fingerprint the artifact was rendered from |
| `tofu_desired_state_live` | fingerprint of desired state right now |
| `tofu_desired_state_changed_at` | when desired state changed (live read) |
| `tofu_desired_state_current` | `false` when an apply is owed |

It **warns, never fails** — a detector that can block every converge is a worse
outage than the drift it watches for — and it **fails open** at every step (no
credentials, no fingerprint in the artifact, an unreadable object): the facts
are left unset rather than reporting "current", because a check that could not
run must never be reported as a check that passed.
`tests/inventory_resolve/apply_owed_fail_open.yml` pins that.

The fingerprint names its source. `kv:<time>` is the creation time of the
current revision of the desired-state document in OpenBao KV
(`inventory_resolve_desired_state_kv_mount` and `_kv_path`); the role reads it
from the document's metadata, so the identity running it needs no access to the
content. Any other value is the ETag of the S3 copy, compared as before.
`apply_owed_kv_fail_open.yml` pins the same fail-open contract for the `kv:`
form.

A fingerprint of the document rather than a plain timestamp, deliberately: the
publish rewrites the artifact only when its content changes, so a desired-state
edit that altered nothing else would never move a timestamp and the artifact
would read as permanently stale. The fingerprint is part of the published
content, so every desired-state change changes it. (The `kv:<time>` form carries
a time, but it is the revision's creation time, which moves on every write.)
