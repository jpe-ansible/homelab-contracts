"""Exercise the same templating and validation as validate_argument_spec."""

from pathlib import Path

import pytest
import yaml
from ansible.module_utils.common.arg_spec import ArgumentSpecValidator
from ansible.parsing.dataloader import DataLoader
from ansible.plugins.loader import init_plugin_loader
from ansible.release import __version__
from ansible.template import Templar
from ansible.utils.collection_loader import AnsibleCollectionConfig

ROLES = Path(__file__).resolve().parents[1] / "ansible" / "roles"
ROLE_DIRS = sorted(path for path in ROLES.iterdir() if path.is_dir())
REQUIRED = {
    "agent_callers_registry": {},
    "catalog_scope_catalog": {"version": 1, "apps": {}, "dependencies": {}},
    "catalog_scope_dependency": {"key": "example", "value": {}},
    "catalog_scope_selected": [],
    "inventory_resolve_container_groups": {},
    "inventory_resolve_vm_groups": {},
    "inventory_resolve_ingress_source": {"path": "/tmp/example.json"},
    "openbao_secrets_required_vars": ["example"],
    "openbao_secrets_publish_app": "example",
    "openbao_secrets_publish_data": {"field": "example"},
    "openbao_secrets_seed_path": "example",
    "openbao_secrets_seed_fields": [{"name": "example"}],
    "tofu_data": {},
}


@pytest.mark.parametrize("role", ROLE_DIRS, ids=lambda role: role.name)
def test_role_argument_specs(role):
    if AnsibleCollectionConfig.collection_finder is None:
        init_plugin_loader()
    loader = DataLoader()
    defaults = {}
    # Ansible 2.19 introduced template trust for files loaded outside a play.
    version = tuple(map(int, __version__.split(".")[:2]))
    kwargs = {"trusted_as_template": True} if version >= (2, 19) else {}
    for path in sorted((role / "defaults").rglob("*.yml")):
        defaults.update(loader.load_from_file(str(path), **kwargs))

    specs = yaml.safe_load((role / "meta/argument_specs.yml").read_text())["argument_specs"]
    assert "main" in specs
    for entry, spec in specs.items():
        options = spec.get("options", {})
        variables = defaults.copy()
        if role.name == "syslog_forwarder":
            # The caller supplies the port through the inventory, as a number or a string.
            variables["tofu_data"] = {"constants": {"syslog_ports": {"linux": 1234}}}
        for name, option in options.items():
            if option.get("required"):
                if name in defaults:
                    pytest.fail(f"{entry}: {name} is required despite having a role default")
                if role.name == "langfuse_project_keys":
                    variables[name] = "example"
                else:
                    variables[name] = REQUIRED[name]
            if "default" in option:
                assert option["default"] == defaults[name], name

        templar = Templar(loader=loader, variables=variables)
        args = templar.template({key: variables[key] for key in options if key in variables})
        result = ArgumentSpecValidator(options).validate(args, validate_role_argument_spec=True)
        assert not result.error_messages, (entry, result.error_messages)
