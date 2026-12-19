import json
import subprocess
import tempfile
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
CLI = ROOT / "bin" / "secret-path"
CASES = json.loads((Path(__file__).with_name("cases.json")).read_text(encoding="utf-8"))


class SecretPathCliTests(unittest.TestCase):
    def test_shared_words_match_the_schema(self):
        schema = json.loads(
            (ROOT / "schemas" / "secrets-arrangement-v1.json").read_text(
                encoding="utf-8"
            )
        )
        definitions = schema["$defs"]
        self.assertEqual(
            CASES["schema_words"]["kinds"],
            [item["const"] for item in definitions["secretKind"]["oneOf"]],
        )
        self.assertEqual(
            CASES["schema_words"]["settings"],
            [item["const"] for item in definitions["configSetting"]["oneOf"]],
        )

    def test_shared_cases(self):
        cases = [case for case in CASES["cases"] if "cli" in case["resolvers"]]
        for index, case in enumerate(cases):
            with self.subTest(case=case["name"]):
                arguments = [
                    str(CLI),
                    "--service",
                    str(case["input"]["service"]),
                    "--instance",
                    str(case["input"]["instance"]),
                ]
                if case["input"].get("access") is not None:
                    arguments.extend(["--access", str(case["input"]["access"])])
                if case["input"].get("scope") is not None:
                    arguments.extend(["--scope", str(case["input"]["scope"])])
                if case["input"].get("config"):
                    arguments.append("--config")
                if case["input"].get("kind") is not None:
                    arguments.extend(["--kind", str(case["input"]["kind"])])
                if case["input"].get("setting") is not None:
                    arguments.extend(["--setting", str(case["input"]["setting"])])
                if case["input"].get("zone") is not None:
                    arguments.extend(["--zone", str(case["input"]["zone"])])
                arguments.extend(["--form", case["form"]])

                if index == 0:
                    arguments.extend(["--arrangement", "-"])
                    arrangement_input = json.dumps(CASES["arrangement"])
                    result = subprocess.run(
                        arguments,
                        input=arrangement_input,
                        capture_output=True,
                        text=True,
                        check=False,
                    )
                else:
                    with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8") as arrangement:
                        json.dump(CASES["arrangement"], arrangement)
                        arrangement.flush()
                        arguments.extend(["--arrangement", arrangement.name])
                        result = subprocess.run(
                            arguments, capture_output=True, text=True, check=False
                        )

                if "expected" in case:
                    self.assertEqual(result.returncode, 0, result.stderr)
                    self.assertEqual(result.stdout, f"{case['expected']}\n")
                    self.assertEqual(result.stderr, "")
                else:
                    self.assertNotEqual(result.returncode, 0)
                    self.assertEqual(result.stdout, "")
                    self.assertEqual(
                        len(result.stderr.strip().splitlines()), 1, result.stderr
                    )
                    self.assertIn(case["refusal"], result.stderr)


if __name__ == "__main__":
    unittest.main()
