#!/usr/bin/env bash
# Lints the shared roles and the converge_gate playbook.
set -euo pipefail

exec ansible-lint \
  ansible/roles/inventory_resolve \
  ansible/roles/apt_cache_client \
  ansible/roles/bao_approle_cli \
  ansible/roles/openbao_secrets \
  ansible/roles/converge_gate \
  ansible/roles/llm_model_catalog \
  ansible/roles/llm_router_key_catalog \
  ansible/roles/llm_roles \
  ansible/roles/langfuse_project_keys \
  ansible/playbooks/converge_gate.yml
