"""Bounded retry and consistency-header contracts for generated-secret seeding."""

from pathlib import Path
import unittest

import yaml


ROLE = Path(__file__).resolve().parents[2] / "ansible/roles/openbao_secrets"
RETRIES_VAR = "{{ openbao_secrets_seed_read_retries }}"
DELAY_VAR = "{{ openbao_secrets_seed_read_delay }}"


def walk(value):
    if isinstance(value, dict):
        yield value
        for child in value.values():
            yield from walk(child)
    elif isinstance(value, list):
        for child in value:
            yield from walk(child)


def all_tasks():
    for task_file in sorted((ROLE / "tasks").rglob("*.yml")):
        yield from walk(yaml.safe_load(task_file.read_text()))


def named_task(name):
    matches = [task for task in all_tasks() if task.get("name") == name]
    if len(matches) != 1:
        raise AssertionError(f"Expected one task named {name!r}, found {len(matches)}")
    return matches[0]


class SeedConsistencyTest(unittest.TestCase):
    def test_stored_secret_read_retries_until_present_or_absent(self):
        task = named_task("Read the stored secret and its version")
        uri = task["ansible.builtin.uri"]
        defaults = yaml.safe_load((ROLE / "defaults" / "main.yml").read_text())

        self.assertEqual(uri["status_code"], [200, 404])
        self.assertEqual(uri["headers"], {"X-Vault-Token": "{{ openbao_secrets_seed_token }}"})
        self.assertIs(task["failed_when"], False)
        self.assertEqual(
            task["until"],
            "openbao_secrets_seed_read.status | default(0) | int in [200, 404]",
        )
        self.assertEqual(task["retries"], RETRIES_VAR)
        self.assertEqual(task["delay"], DELAY_VAR)
        self.assertEqual(defaults["openbao_secrets_seed_read_retries"], 5)
        self.assertEqual(defaults["openbao_secrets_seed_read_delay"], 2)

    def test_new_writer_identity_read_retries_for_http_200(self):
        task = named_task("Read the writer token's identity")
        self.assertEqual(task["ansible.builtin.uri"]["status_code"], [200])
        self.assertEqual(task["until"], "openbao_secrets_seed_identity.status | default(0) | int == 200")
        self.assertEqual(task["retries"], RETRIES_VAR)
        self.assertEqual(task["delay"], DELAY_VAR)
        self.assertNotIn("failed_when", task)

    def test_capability_read_retries_until_the_exact_capabilities_appear(self):
        task = named_task("Read the writer token's capabilities on the data and metadata paths")
        until = " ".join(task["until"].split())
        self.assertEqual(task["ansible.builtin.uri"]["status_code"], [200])
        self.assertIn("openbao_secrets_seed_capabilities.status | default(0) | int == 200", until)
        self.assertIn("== ['create', 'read', 'update']", until)
        self.assertIn("== ['read']", until)
        self.assertEqual(task["retries"], RETRIES_VAR)
        self.assertEqual(task["delay"], DELAY_VAR)
        # The assert that follows fails the run when the capabilities never settle.
        self.assertIs(task["failed_when"], False)
        check = named_task("Require create, read and update on data and read on metadata")
        self.assertIn(
            "openbao_secrets_seed_capabilities.status | default(0) | int == 200",
            check["ansible.builtin.assert"]["that"],
        )

    def test_forwarding_header_is_never_sent_without_an_index(self):
        for task in all_tasks():
            uri = task.get("ansible.builtin.uri")
            if not isinstance(uri, dict):
                continue
            headers = uri.get("headers", {})
            serialized_headers = yaml.safe_dump(headers)
            if "forward-active-node" in serialized_headers:
                with self.subTest(task=task.get("name", "unnamed task")):
                    self.assertIn("X-Vault-Index", serialized_headers)


if __name__ == "__main__":
    unittest.main()
