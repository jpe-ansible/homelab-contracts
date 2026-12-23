DOCUMENTATION = r"""
name: dryvist.homelab.secret_path
short_description: Build a validated OpenBao path or field name from named components
description:
  - Builds logical and KV v2 API paths from named OpenBao path components.
  - Builds a leaf's field name from the same components plus C(kind), or
    C(setting) for a config leaf, with I(form=field).
  - Finds the zone from the arrangement's services list when the input has no
    zone and I(services) is given.
  - Validates each caller-provided segment against the secrets arrangement
    schema grammar. C(kind) and C(setting) come from the schema's
    C(secretKind) and C(configSetting) lists.
options:
  _input:
    description:
      - Mapping containing the named parts of an ordinary secret, admin secret,
        or two-part or mirrored config path, and optionally C(kind) or C(setting).
    type: dict
    required: true
  form:
    description:
      - Selects the logical path, mount, mount-relative path, KV v2 data path,
        KV v2 metadata path, or field name.
    type: str
    choices:
      - logical
      - mount
      - path
      - data
      - metadata
      - field
    default: logical
  services:
    description:
      - The arrangement's C(services) list. When a path form has no zone, the
        filter uses the one zone that declares the service and instance pair,
        and fails when zero or several zones declare it. A field form does not
        require a zone.
    type: list
    elements: dict
"""

EXAMPLES = r"""
- name: Build an ordinary logical path
  vars:
    secret_parts:
      zone: int
      service: example-app
      instance: main
      access: ro
  ansible.builtin.debug:
    msg: "{{ secret_parts | dryvist.homelab.secret_path }}"

- name: Build an admin KV v2 data path
  vars:
    secret_parts:
      zone: ext-saas
      service: example-app
      instance: main
      scope: owner
  ansible.builtin.debug:
    msg: "{{ secret_parts | dryvist.homelab.secret_path(form='data') }}"

- name: Build a config metadata path
  vars:
    secret_parts:
      config: true
      service: example-app
      instance: main
  ansible.builtin.debug:
    msg: "{{ secret_parts | dryvist.homelab.secret_path(form='metadata') }}"

- name: Build a mirrored config path
  vars:
    config_parts:
      config: true
      zone: ext-saas
      service: example-device
      instance: main
      access: rw
      setting: SERIAL_NUMBER
  ansible.builtin.debug:
    msg: "{{ config_parts | dryvist.homelab.secret_path }}"

- name: Read a field by its four words; the arrangement supplies the zone
  vars:
    credential:
      service: example-app
      instance: example-consumer
      access: ro
      kind: API_TOKEN
  ansible.builtin.debug:
    msg: >-
      {{ credential | dryvist.homelab.secret_path(services=arrangement.services) }}
      holds {{ credential | dryvist.homelab.secret_path(form='field') }}
"""

RETURN = r"""
_value:
  description:
    - The validated path in the requested form, or the field name.
  type: str
  returned: always
  sample: int/example-app/main/ro
"""

import re
from collections.abc import Mapping

try:
    from ansible.errors import AnsibleFilterError
except ModuleNotFoundError:
    class AnsibleFilterError(ValueError):
        """Keep the filter callable when Ansible is not installed."""


_SEGMENT_PATTERN = re.compile(r"^[a-z0-9][a-z0-9-]*$")
_RESERVED_ZONES = frozenset(
    {"admin", "config", "state", "sys", "auth", "identity", "cubbyhole", "secret"}
)
_ACCESS_VALUES = ("ro", "rw", "self")
_SCOPE_VALUES = ("admin", "management", "owner", "root")
# Must equal $defs.secretKind and $defs.configSetting in secrets-arrangement-v1.json;
# tests/secret_path/test_contract.yml fails when they drift.
_KIND_VALUES = (
    "API_KEY", "API_TOKEN", "BOT_TOKEN", "APP_TOKEN", "USERNAME", "PASSWORD",
    "PRIVATE_KEY", "CLIENT_ID", "CLIENT_SECRET", "SIGNING_SECRET", "WEBHOOK_URL",
)
_SETTING_VALUES = (
    "URL", "HOSTNAME", "PORT", "PATH", "ACCOUNT_ID", "APP_ID", "ORG_ID", "PROJECT_ID",
    "FREE_RESPONSE_CHANNELS", "SERIAL_NUMBER", "LIST_CHANNELS",
)
_FORMS = ("logical", "mount", "path", "data", "metadata", "field")


def _zone_from_services(value: Mapping, services: object) -> str:
    """Find the one zone that declares this service and instance pair."""
    if not isinstance(services, list):
        raise AnsibleFilterError(
            "zone is required unless services is the arrangement's services list"
        )
    zones = sorted(
        {
            entry.get("zone")
            for entry in services
            if isinstance(entry, Mapping)
            and entry.get("service") == value.get("service")
            and value.get("instance") in (entry.get("instances") or [])
        }
    )
    if len(zones) != 1:
        raise AnsibleFilterError(
            f"zone: the arrangement declares {value.get('service')!r} instance "
            f"{value.get('instance')!r} in {len(zones)} zones; exactly one is required"
        )
    return zones[0]


def secret_path(value: object, form: str = "logical", services: object = None) -> str:
    """Build a validated OpenBao KV v2 path, or its field name, from named components."""
    if not isinstance(value, Mapping):
        raise AnsibleFilterError("input must be a mapping of named path parts")

    allowed_keys = {
        "zone", "service", "instance", "access", "scope", "config", "kind", "setting",
    }
    for key in value:
        if not isinstance(key, str) or key not in allowed_keys:
            raise AnsibleFilterError(
                f"unknown input key {key!r}: only zone, service, instance, "
                "access, scope, config, kind, and setting are allowed"
            )

    if not isinstance(form, str) or form not in _FORMS:
        raise AnsibleFilterError(
            "form must be one of logical, mount, path, data, metadata, or field"
        )

    if (
        "config" not in value
        and "zone" not in value
        and services is not None
        and form != "field"
    ):
        value = {**value, "zone": _zone_from_services(value, services)}

    if "config" in value:
        if value["config"] is not True:
            raise AnsibleFilterError("config must be true to select the config form")

        if "scope" in value:
            raise AnsibleFilterError(
                "scope is not allowed when config is true; config paths accept only "
                "config, zone, service, instance, access, and setting"
            )

        extra_key = next(
            (key for key in value if key not in {
                "config", "zone", "service", "instance", "access", "setting",
            }),
            None,
        )
        if extra_key is not None:
            raise AnsibleFilterError(
                f"{extra_key!r} is not allowed when config is true; "
                "config paths accept only config, zone, service, instance, access, and setting"
            )

        for key in ("service", "instance"):
            if key not in value:
                raise AnsibleFilterError(
                    f"{key} is required for config paths"
                )

        mirrored = "access" in value
        if "zone" in value and not mirrored:
            raise AnsibleFilterError(
                "zone requires access when config is true; config paths accept only "
                "config, service, instance, and setting without access"
            )
        if mirrored and "zone" not in value and form in {
            "logical", "path", "data", "metadata",
        }:
            if services is not None:
                value = {**value, "zone": _zone_from_services(value, services)}
            elif form != "field":
                raise AnsibleFilterError(
                    "zone is required for mirrored config paths unless services "
                    "is the arrangement's services list"
                )

        if mirrored and "access" in value and (
            not isinstance(value["access"], str)
            or value["access"] not in _ACCESS_VALUES
        ):
            raise AnsibleFilterError("access must be one of ro, rw, or self")

        zone = value.get("zone")
        if "zone" in value and (
            not isinstance(zone, str) or _SEGMENT_PATTERN.fullmatch(zone) is None
        ):
            raise AnsibleFilterError(
                "zone must be a string matching the segment pattern "
                "^[a-z0-9][a-z0-9-]*$"
            )
        if zone in _RESERVED_ZONES:
            raise AnsibleFilterError("zone must not be a reserved mount name")

        mount = "config"
        parts = (
            ("zone", "service", "instance", "access")
            if mirrored and form != "field"
            else ("service", "instance", "access")
            if mirrored
            else ("service", "instance")
        )
    else:
        selectors = tuple(key for key in ("access", "scope") if key in value)
        if len(selectors) == 0:
            raise AnsibleFilterError(
                "access or scope is required; exactly one must be provided"
            )
        if len(selectors) == 2:
            raise AnsibleFilterError(
                "access and scope are both present; exactly one may be provided"
            )

        # A field name carries no zone, so only the path forms require one.
        required = ("service", "instance") if form == "field" else ("zone", "service", "instance")
        for key in required:
            if key not in value:
                raise AnsibleFilterError(f"{key} is required for secret paths")

        zone = value.get("zone")
        if "zone" in value and (
            not isinstance(zone, str) or _SEGMENT_PATTERN.fullmatch(zone) is None
        ):
            raise AnsibleFilterError(
                "zone must be a string matching the segment pattern "
                "^[a-z0-9][a-z0-9-]*$"
            )
        if zone in _RESERVED_ZONES:
            raise AnsibleFilterError("zone must not be a reserved mount name")

        if selectors[0] == "access":
            if (
                not isinstance(value["access"], str)
                or value["access"] not in _ACCESS_VALUES
            ):
                raise AnsibleFilterError("access must be one of ro, rw, or self")
            mount = zone
            parts = ("service", "instance", "access")
        else:
            if (
                not isinstance(value["scope"], str)
                or value["scope"] not in _SCOPE_VALUES
            ):
                raise AnsibleFilterError(
                    "scope must be one of admin, management, owner, or root"
                )
            mount = "admin"
            parts = ("zone", "service", "instance", "scope")

    for key in parts:
        if key in {"access", "scope"} or key not in value:
            continue
        segment = value[key]
        if (
            not isinstance(segment, str)
            or _SEGMENT_PATTERN.fullmatch(segment) is None
        ):
            raise AnsibleFilterError(
                f"{key} must be a string matching the segment pattern "
                "^[a-z0-9][a-z0-9-]*$"
            )

    if mount != "config" and "setting" in value:
        raise AnsibleFilterError("'setting' is allowed only when config is true")
    word_key, words = ("setting", _SETTING_VALUES) if mount == "config" else ("kind", _KIND_VALUES)
    if word_key in value and value[word_key] not in words:
        raise AnsibleFilterError(f"{word_key} must be one of {', '.join(words)}.")

    if form == "field":
        if word_key not in value:
            raise AnsibleFilterError(f"{word_key} is required for the field form")
        level = (
            (value["access"],)
            if mount == "config" and "access" in value
            else ()
            if mount == "config"
            else (value.get("access") or value.get("scope"),)
        )
        segments = (value["service"], value["instance"], *level)
        return "_".join(s.upper().replace("-", "_") for s in segments) + "_" + value[word_key]
    if form == "mount":
        return mount
    path = "/".join(value[key] for key in parts)
    if form == "path":
        return path
    if form == "data":
        return f"{mount}/data/{path}"
    if form == "metadata":
        return f"{mount}/metadata/{path}"
    return f"{mount}/{path}"


class FilterModule:
    """Expose the secret_path filter to Ansible."""

    def filters(self) -> dict[str, object]:
        return {"secret_path": secret_path}
