# `dryvist.homelab` Ansible collection

Shared Ansible roles consumed by more than one homelab repo. A role lands here
only when a second repo genuinely needs it — this is not a dumping ground for
every role in the estate.

This directory is the collection root: `galaxy.yml` sits beside `roles/`.

## Roles

| Role | Purpose | Consumers |
| --- | --- | --- |
| `catalog_scope` | Validate a catalog and select one application execution scope | `ansible-homelab-apps`, `ansible-homelab-ai` |
| `cribl_edge` | Install and configure Cribl Edge (native, non-Docker) | `ansible-proxmox` (hosts), `ansible-proxmox-apps` (LXC) |
| `cribl_packs` | Install versioned `.crbl` pack assets onto Edge/Stream | `ansible-proxmox`, `ansible-proxmox-apps` |
| `inventory_resolve` | Resolve the published OpenTofu inventory (RustFS/S3) | `ansible-proxmox`, `ansible-proxmox-apps` |
| `docker_engine` | Bootstrap Docker CE + compose plugin in an LXC | `ansible-proxmox-apps`, a private consumer repo |
| `ntp` | Time synchronization via chrony | `ansible-proxmox-apps`, a private consumer repo |
| `ssh_ca_trust` | Guest-side pinned-fingerprint SSH CA trust | `ansible-proxmox-apps`, a private consumer repo |
| `syslog_forwarder` | Forward host + service logs to the central syslog pipeline | `ansible-proxmox-apps`, a private consumer repo |
| `systemd_restart_policy` | systemd unit override enforcing a restart policy | `ansible-proxmox-apps`, a private consumer repo |
| `lxc_mount_masks` | Mask failed mount units in LXC guests | Guest plays opting into the role |
| `openbao_secrets` | Controller-side pre-play fetching per-domain OpenBao KV secrets | `ansible-proxmox-apps`, a private consumer repo |
| `bao_approle_cli` | Install the shared OpenBao AppRole CLI on Debian guests | Shared CLI consumers |
| `llm_model_catalog` | Shared JSON model limits and optional GGUF artifacts | `ansible-proxmox`, `ansible-proxmox-ai`, `nix-ai` |
| `llm_router_key_catalog` | Shared benchmark key field | `ansible-proxmox-apps`, `ansible-proxmox-ai` |

## Plugins

| Plugin | Type | Purpose | Consumers |
| --- | --- | --- | --- |
| `converge_telemetry` | callback | Ship per-host converge-freshness and per-task timing events to Splunk HEC | `ansible-proxmox-ai` |
| `otel_resource_attributes` | filter | Check [telemetry labels](../docs/ai-telemetry-labels.md) and build `OTEL_RESOURCE_ATTRIBUTES` | AI tool roles |
| `secret_path` | filter | Build a validated path or field name from named parts; finds the zone in the arrangement | Collection consumers |

## Installation

`ansible-galaxy role install` cannot address a role that lives in a repo
subdirectory — it installs the repo ROOT as the role. A collection can be
installed from a subdirectory, which is why these roles ship as one.

In a consumer's `requirements.yml`:

```yaml
collections:
  - name: https://github.com/jpe-ansible/homelab-contracts.git#/ansible/
    type: git
    version: <commit SHA>
```

Then:

```sh
ansible-galaxy collection install -r requirements.yml
```

No `ansible-galaxy role install` step is needed for these roles.

## Usage

Reference roles by their fully-qualified collection name:

```yaml
roles:
  - role: dryvist.homelab.cribl_edge
  - role: dryvist.homelab.cribl_packs
```

`ntp`, `syslog_forwarder` and `systemd_restart_policy` run the role of the
same name from the collection that owns it. Install `jacobpevans.platform` for
`ntp` and `systemd_restart_policy`, and `jacobpevans.observability` for
`syslog_forwarder`.

Role variable names are unaffected by the collection move — `cribl_edge_*`,
`cribl_packs_*`, and `inventory_resolve_*` keep their existing names.

`llm_model_catalog` loads `llm_model_catalog_models` from its shared JSON data
file, making it available to every role that runs after it in the same play:

```yaml
roles:
  - role: dryvist.homelab.llm_model_catalog
  - role: llm_model_store_seed # reads llm_model_catalog_models
```

`llm_router_key_catalog` loads the router's benchmark key field from its shared
JSON data. The OpenBao generator uses this field under `benchmark`; request
attribution stays in the router's existing request metadata:

```yaml
roles:
  - role: dryvist.homelab.llm_router_key_catalog
  - role: openbao # reads llm_router_key_catalog_facts.openbao_router_key_catalog
```

Reference the callback plugin the same way, in `ansible.cfg`:

```ini
[defaults]
callbacks_enabled = dryvist.homelab.converge_telemetry
```

It stays inert until a playbook publishes its configuration under the
`converge_telemetry` key via `ansible.builtin.set_stats` — see the plugin's
own `DOCUMENTATION` block for every option and published field.

## License

MIT — see [`LICENSE`](../LICENSE) at the repository root.
