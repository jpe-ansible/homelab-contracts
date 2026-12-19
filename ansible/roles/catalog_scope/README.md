# catalog_scope

The `catalog_scope` role validates a version 1 application catalog, resolves one
execution scope from the Ansible tag or `catalog_scope_scope`, and publishes the
selected applications, dependencies, and hosts as `catalog_scope_*` facts.

The role requires `catalog_scope_catalog`, a mapping with `version`, `apps`,
and `dependencies`. Application and dependency entries declare a `host_group`;
each selected group must contain at least one host. The role collects those
hosts into `catalog_scope_selected_hosts` and adds them to the group named by
`catalog_scope_selected_hosts_group`, which defaults to
`catalog_scope_selected_hosts`.

Use `catalog_scope_runtime` and `catalog_scope_dependency_runtime` for per-app
and per-dependency settings. Optional OpenBao coordinates use
`catalog_scope_runtime_secret_path` and `catalog_scope_runtime_secret_mount`;
set both or leave both empty. `catalog_scope_area_tag_prefix` and
`catalog_scope_app_tag_prefix` default to `area_` and `app_`.

The `dispatch` task file includes each selected application role only on hosts
in that application's declared `host_group`. It passes
`catalog_scope_current_id` and `catalog_scope_current_settings`. The
`dependency` task file includes one dependency role only on hosts in that
dependency's declared `host_group`. It passes
`catalog_scope_current_dependency_id` and
`catalog_scope_current_dependency_settings`.

## Calling the role

Run `tasks_from: runtime_source` before inventory resolution; the main
entrypoint does not run that check. Tag the play `always` and apply the `always`
tag to each included role so a scope tag such as `app_biz_example_app` selects
tasks inside the play instead of skipping it. The selector sets
`catalog_scope_selected` on `localhost`, so the dispatch play reads it from
`hostvars['localhost']`.

```yaml
---
- name: Resolve and select the catalog scope
  hosts: localhost
  gather_facts: false
  tags: always
  tasks:
    - name: Validate runtime source coordinates
      ansible.builtin.include_role:
        name: catalog_scope
        tasks_from: runtime_source
        apply:
          tags: always

    - name: Resolve the inventory
      ansible.builtin.include_role:
        name: dryvist.homelab.inventory_resolve
        apply:
          tags: always

    - name: Load the trusted catalog
      ansible.builtin.set_fact:
        catalog_scope_catalog: '{{ tofu_data.apps_catalog }}'

    - name: Select the requested catalog scope
      ansible.builtin.include_role:
        name: catalog_scope
        apply:
          tags: always

- name: Dispatch selected applications
  hosts: catalog_scope_selected_hosts
  gather_facts: false
  tags: always
  tasks:
    - name: Dispatch each selected application role
      ansible.builtin.include_role:
        name: catalog_scope
        tasks_from: dispatch
        apply:
          tags: always
      vars:
        catalog_scope_selected: >-
          {{ hostvars['localhost'].catalog_scope_selected }}

## Consumer name migration

The application consumer maps its existing variables to the role inputs and
updates references to these renamed public facts:

| Old consumer name | New role name |
| --- | --- |
| `apps_catalog` | `catalog_scope_catalog` |
| `apps_scope` | `catalog_scope_scope` |
| `apps_runtime` | `catalog_scope_runtime` |
| `apps_dependency_runtime` | `catalog_scope_dependency_runtime` |
| `apps_runtime_secret_path` | `catalog_scope_runtime_secret_path` |
| `apps_runtime_secret_mount` | `catalog_scope_runtime_secret_mount` |
| `apps_requested_tags` | `catalog_scope_requested_tags` |
| `apps_scope_options` | `catalog_scope_scope_options` |
| `apps_tag_matches` | `catalog_scope_tag_matches` |
| `apps_tag_scope` | `catalog_scope_tag_scope` |
| `apps_effective_scope` | `catalog_scope_effective_scope` |
| `apps_selected` | `catalog_scope_selected` |
| `apps_dependency_ids` | `catalog_scope_dependency_ids` |
| `apps_selected_dependencies` | `catalog_scope_selected_dependencies` |
| `apps_selected_hosts` | `catalog_scope_selected_hosts` |
| `apps_current_id` | `catalog_scope_current_id` |
| `apps_current_settings` | `catalog_scope_current_settings` |
| `apps_current_dependency_id` | `catalog_scope_current_dependency_id` |
| `apps_current_dependency_settings` | `catalog_scope_current_dependency_settings` |

The `catalog_scope_selected_hosts_group` input controls the inventory group
name that contains the selected hosts.
