# cribl_edge

Deploy Cribl Edge log ingestion and processing node.

## Purpose

Installs and configures Cribl Edge to receive syslog data on ports 1514-1518,
process it, and forward to Splunk via HEC. Persists data to 100GB mounted
queue disk at `/opt/cribl/data`.

## Requirements

- Debian-based OS
- 100GB persistent disk mounted at `/opt/cribl/data`
- Network access to Splunk HEC endpoint
- Doppler secrets for HEC token

## Role Variables

All variables in `defaults/main/` are user-configurable.

### Key Variables

| Variable | Default | Purpose |
| --- | --- | --- |
| `cribl_edge_service_state` | started | Service state |
| `cribl_edge_service_enabled` | true | Enable on boot |
| `cribl_edge_listen_ports` | 1514-1518 | Syslog listener ports |
| `cribl_edge_hec_token` | (from Doppler) | Splunk HEC auth |
| `cribl_edge_admin_password` | (empty) | Password that replaces the vendor default admin login; empty leaves the login as it is |
| `cribl_edge_force_restart` | false | Restart the service once this run even with no config change (pass as `-e`, never persist) |
| `cribl_edge_gpu_mode` | disabled | System Metrics GPU group mode (disabled/basic/all/custom); set to `custom` per-host to enable |
| `cribl_edge_gpu_per_gpu` | true | Per-GPU metric events (custom mode) |
| `cribl_edge_gpu_detail` | false | Full/detailed GPU metric set (custom mode) |
| `cribl_edge_node_exporter_scrape_enabled` | false | Scrape the local node_exporter for fan/temperature (hwmon) series; per-host opt-in |
| `cribl_edge_node_exporter_keep_match` | hwmon fan/pwm/temp names | Metric-name regex kept; all other node_exporter series are dropped |
| `cribl_edge_stream_s2s_metrics_host` | `syslog.<PROXMOX_SUBDOMAIN>` | Cribl Stream S2S metrics receiver FQDN |
| `cribl_edge_unifi_fw_metrics_enabled` | true | Fan UniFi firewall event counters to the existing S2S metrics receiver |

UniFi firewall counters are parsed on Edge and sent through the existing
`cribl_stream_s2s_metrics` output. The metric `unifi_fw_events_total` is
grouped by rule, action, ingress/egress network, and Edge publisher. The
Splunk and optional IDS connections remain independent.

## Examples

### Basic Deployment

```yaml
- name: Deploy Cribl Edge
  hosts: cribl_edge
  roles:
    - cribl_edge
```

### Custom HEC Endpoint

```yaml
- name: Deploy with custom endpoint
  hosts: cribl_edge
  vars:
    cribl_edge_hec_url: https://splunk.internal:8088
    cribl_edge_hec_token: "{{ vault_hec_token }}"
  roles:
    - cribl_edge
```

## Post-Installation Configuration

After Ansible deployment, configure listeners and outputs via Cribl Web UI:

1. Access `http://cribl-edge-1:9000` and `http://cribl-edge-2:9000`
2. Configure syslog listeners on ports 1514-1518
3. Configure Splunk HEC output (endpoint and token already set by Ansible)
4. Test log flow

## Tasks

- Install Cribl Edge package
- Ensure service is running
- Configure persistent queue location
- Set HEC output credentials
- Configure network listeners (via templates)

## Version upgrades

The upgrade follows Cribl's [manual Edge Node upgrade procedure](https://docs.cribl.io/edge/upgrade-nodes-manually/).
When an installed Edge version differs from the catalog, the role stops the
service, backs up `local/`, extracts the checksum-verified catalog tarball over
the existing install, restarts Edge, and checks health and the reported version.
An installed version newer than the catalog is left unchanged. Upgrade the
Leader before its Edge Nodes; Edge Nodes must not run a newer version than their Leader.

## Handlers

- `restart cribl edge`: Restart the Cribl Edge service
