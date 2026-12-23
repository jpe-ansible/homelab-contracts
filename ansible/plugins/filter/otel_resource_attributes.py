DOCUMENTATION = r"""
name: dryvist.homelab.otel_resource_attributes
short_description: Build OTEL_RESOURCE_ATTRIBUTES from the shared AI telemetry labels
description:
  - Checks the labels against C(files/ai_telemetry_labels.json) and joins them into
    the value of C(OTEL_RESOURCE_ATTRIBUTES).
  - Fails on an unknown label, a missing required label, an empty value, or a value
    outside a label's fixed list.
options:
  _input:
    description:
      - Mapping of label names to values.
    type: dict
    required: true
  router:
    description:
      - The labels are for a router, which passes on the caller's value of each
        label marked C("router": false). Such a label is refused here.
    type: bool
    default: false
"""

EXAMPLES = r"""
- name: Build the start setting of an AI tool
  vars:
    labels:
      service.name: example-app
      host.name: example-host
      deployment.environment.name: production
      langfuse.trace.tags: chat
  ansible.builtin.debug:
    msg: "OTEL_RESOURCE_ATTRIBUTES={{ labels | dryvist.homelab.otel_resource_attributes }}"
"""

RETURN = r"""
_value:
  description:
    - The labels as comma-separated C(name=value) pairs, sorted by name, with
      percent-encoded values.
  type: str
  returned: always
  sample: deployment.environment.name=production,host.name=example-host
"""

import json
from collections.abc import Mapping
from pathlib import Path
from urllib.parse import quote

from ansible.errors import AnsibleFilterError

_LABELS_FILE = Path(__file__).resolve().parents[2] / "files" / "ai_telemetry_labels.json"


def otel_resource_attributes(value: object, router: bool = False) -> str:
    """Join validated labels into the value of OTEL_RESOURCE_ATTRIBUTES."""
    if not isinstance(value, Mapping):
        raise AnsibleFilterError("input must be a mapping of label names to values")

    known = json.loads(_LABELS_FILE.read_text(encoding="utf-8"))["resource_attributes"]
    if router:
        known = {name: rule for name, rule in known.items() if rule.get("router", True)}
    if unknown := sorted(str(name) for name in value if name not in known):
        raise AnsibleFilterError(f"unknown labels: {', '.join(unknown)}")
    if missing := [name for name, rule in known.items() if rule["required"] and name not in value]:
        raise AnsibleFilterError(f"missing labels: {', '.join(missing)}")

    for name, text in value.items():
        if not isinstance(text, str) or not text.strip():
            raise AnsibleFilterError(f"{name} must be a non-empty string")
        if text not in known[name].get("values", [text]):
            raise AnsibleFilterError(f"{name} must be one of {', '.join(known[name]['values'])}")

    return ",".join(f"{name}={quote(value[name], safe='/:@')}" for name in sorted(value))


class FilterModule:
    """Expose the otel_resource_attributes filter to Ansible."""

    def filters(self) -> dict[str, object]:
        return {"otel_resource_attributes": otel_resource_attributes}
