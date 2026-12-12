"""Seed read-after-write requests use the preceding write's index when present."""

from pathlib import Path
import re
import unittest

import yaml


ROLE = Path(__file__).resolve().parents[2] / "ansible/roles/openbao_secrets"


def kv_data_requests(tasks, inherited_vars=None):
    """Find KV data requests, including URLs built from enclosing block variables."""
    for task in tasks:
        variables = {**(inherited_vars or {}), **task.get("vars", {})}
        uri = task.get("ansible.builtin.uri", {})
        if uri:
            url = re.sub(
                r"{{\s*(\w+)\s*}}",
                lambda match: str(variables.get(match[1], match[0])),
                uri["url"],
            )
            if re.search(r"/v1/.+/(?:data|metadata)/", url):
                yield task, uri
        for section in ("block", "rescue", "always"):
            yield from kv_data_requests(task.get(section, []), variables)


class ReadHeadersTest(unittest.TestCase):
    def test_seed_read_uses_the_registered_write_index_when_available(self):
        seed_file = ROLE / "tasks" / "seed_generated.yml"
        requests = list(kv_data_requests(yaml.safe_load(seed_file.read_text())))
        reads = [(task, uri) for task, uri in requests if uri.get("method", "GET") == "GET"]
        writes = [(task, uri) for task, uri in requests if uri.get("method") == "POST"]

        self.assertEqual(len(reads), 1, "Expected one seed KV read")
        self.assertEqual(len(writes), 1, "Expected one seed KV write")
        write_register = writes[0][0].get("register")
        self.assertTrue(write_register, "The seed KV write must register its response")

        headers = reads[0][1].get("headers", "")
        self.assertIsInstance(headers, str, "Expected a conditional headers expression")
        expression = re.sub(r"\s+", " ", headers)

        self.assertIn("X-Vault-Index", expression)
        self.assertIn(f"{write_register}.x_vault_index", expression)
        self.assertIn("X-Vault-Inconsistent", expression)
        self.assertIn("forward-active-node", expression)
        self.assertIn("is defined", expression)
        self.assertIn("else {}", expression)
        self.assertRegex(expression, r"length\s*>\s*0")

    def test_reads_without_a_seed_write_do_not_request_forwarding(self):
        read_files = ("login_and_read.yml", "main.yml", "publish.yml", "isolate_domain.yml")
        for filename in read_files:
            with self.subTest(file=filename):
                source = (ROLE / "tasks" / filename).read_text()
                self.assertNotIn("X-Vault-Inconsistent", source)
