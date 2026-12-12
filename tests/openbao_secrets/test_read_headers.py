"""Every KV read made through uri must request a consistent response."""

from pathlib import Path
import re
import unittest

import yaml


ROLE = Path(__file__).resolve().parents[2] / "ansible/roles/openbao_secrets"


def kv_reads(tasks, inherited_vars=None):
    """Find KV GETs, including URLs built from enclosing block variables."""
    for task in tasks:
        variables = {**(inherited_vars or {}), **task.get("vars", {})}
        uri = task.get("ansible.builtin.uri", {})
        if uri and uri.get("method", "GET") == "GET":
            url = re.sub(
                r"{{\s*(\w+)\s*}}",
                lambda match: str(variables.get(match[1], match[0])),
                uri["url"],
            )
            if re.search(r"/v1/.+/(?:data|metadata)/", url):
                yield task
        for section in ("block", "rescue", "always"):
            yield from kv_reads(task.get(section, []), variables)


class ReadHeadersTest(unittest.TestCase):
    def test_every_kv_uri_read_forwards_to_the_active_node(self):
        reads = [
            (path.name, task)
            for path in sorted((ROLE / "tasks").glob("*.yml"))
            for task in kv_reads(yaml.safe_load(path.read_text()))
        ]
        self.assertTrue(reads, "No KV uri reads were found")
        for filename, task in reads:
            with self.subTest(file=filename, task=task["name"]):
                headers = task["ansible.builtin.uri"].get("headers", {})
                self.assertEqual(
                    headers.get("X-Vault-Inconsistent"), "forward-active-node"
                )
                self.assertIn("X-Vault-Token", headers)
