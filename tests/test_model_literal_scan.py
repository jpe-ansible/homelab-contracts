import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SCRIPT = ROOT / ".github/scripts/model-literal-scan.py"


class ModelLiteralScanTest(unittest.TestCase):
    def setUp(self) -> None:
        self.temp = tempfile.TemporaryDirectory()
        base = Path(self.temp.name)
        self.root = base / "repo"
        self.root.mkdir()
        self.catalog = base / "model-catalog.json"
        self.policy = base / "model-policy.json"
        self.catalog.write_text(
            json.dumps(
                {
                    "llm_model_catalog_models": [
                        {"name": "sample-model", "aliases": ["alias-model"], "hf_repo": "example/model-repo"}
                    ]
                }
            ),
            encoding="utf-8",
        )
        self.policy.write_text(
            json.dumps({"models": [{"id": "policy/model-id", "upstream_id": "provider/model-id"}]}),
            encoding="utf-8",
        )

    def tearDown(self) -> None:
        self.temp.cleanup()

    def run_scan(self, exempt_globs: str = "", *extra: str) -> subprocess.CompletedProcess[str]:
        return subprocess.run(
            [
                sys.executable,
                str(SCRIPT),
                "--root",
                str(self.root),
                "--catalog",
                str(self.catalog),
                "--policy",
                str(self.policy),
                "--exempt-globs",
                exempt_globs,
                *extra,
            ],
            check=False,
            capture_output=True,
            text=True,
        )

    def test_literal_in_non_exempt_file_fails(self) -> None:
        (self.root / "settings.yml").write_text("model: sample-model\n", encoding="utf-8")

        result = self.run_scan()

        self.assertEqual(result.returncode, 1)
        self.assertEqual(result.stdout, "settings.yml:1: literal sample-model\n")

    def test_literal_in_exempt_path_passes(self) -> None:
        fixture = self.root / "fixtures" / "nested" / "settings.yml"
        fixture.parent.mkdir(parents=True)
        fixture.write_text("model: sample-model\n", encoding="utf-8")

        result = self.run_scan("fixtures/**")

        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout, "")

    def test_lane_vocabulary_alias_is_not_a_finding(self) -> None:
        lanes = Path(self.temp.name) / "lanes.json"
        lanes.write_text(json.dumps({"vocabulary": ["alias-model"]}), encoding="utf-8")
        (self.root / "settings.yml").write_text("lane: alias-model\nmodel: sample-model\n", encoding="utf-8")

        result = self.run_scan("", "--lanes", str(lanes))

        self.assertEqual(result.returncode, 1)
        self.assertEqual(result.stdout, "settings.yml:2: literal sample-model\n")

    def test_clean_tree_passes(self) -> None:
        (self.root / "settings.yml").write_text("model: selected-at-runtime\n", encoding="utf-8")

        result = self.run_scan()

        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout, "")

    def test_alias_catalog_and_policy_forms_are_caught(self) -> None:
        (self.root / "settings.yml").write_text(
            "alias: alias-model\nrepository: example/model-repo\n"
            "provider-prefixed: provider/sample-model\n"
            "policy: policy/model-id\nupstream: provider/model-id\n",
            encoding="utf-8",
        )

        result = self.run_scan()

        self.assertEqual(result.returncode, 1)
        self.assertEqual(
            result.stdout.splitlines(),
            [
                "settings.yml:1: literal alias-model",
                "settings.yml:2: literal example/model-repo",
                "settings.yml:3: literal sample-model",
                "settings.yml:4: literal policy/model-id",
                "settings.yml:5: literal provider/model-id",
            ],
        )

    def test_matching_is_case_sensitive_and_requires_token_boundaries(self) -> None:
        (self.root / "settings.yml").write_text(
            "prefix: xsample-model\nsuffix: sample-modelish\ncase: SAMPLE-MODEL\n",
            encoding="utf-8",
        )

        result = self.run_scan()

        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_git_directory_and_binary_files_are_skipped(self) -> None:
        git_file = self.root / ".git" / "hidden.txt"
        git_file.parent.mkdir()
        git_file.write_text("sample-model\n", encoding="utf-8")
        (self.root / "asset.bin").write_bytes(b"\0sample-model")

        result = self.run_scan()

        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertEqual(result.stdout, "")


if __name__ == "__main__":
    unittest.main()
