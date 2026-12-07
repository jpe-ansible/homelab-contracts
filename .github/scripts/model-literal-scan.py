#!/usr/bin/env python3
"""Find model identifiers written literally in repository files."""

from __future__ import annotations

import argparse
import fnmatch
import json
import os
import re
import sys
from pathlib import Path
from typing import Any


TOKEN_CHARS = "A-Za-z0-9_./-"


def read_json(path: Path) -> Any:
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise ValueError(f"cannot read JSON file {path}: {exc}") from exc


def entries(document: Any, key: str, path: Path) -> list[Any]:
    if not isinstance(document, dict) or not isinstance(document.get(key), list):
        raise ValueError(f"{path}: {key} must be a JSON array")
    return document[key]


def identifier(value: Any, path: Path, field: str) -> str:
    if not isinstance(value, str) or not value.strip():
        raise ValueError(f"{path}: {field} must be a non-empty string")
    return value


def load_identifiers(catalog_path: Path, policy_path: Path, lanes_path: Path | None = None) -> set[str]:
    catalog = read_json(catalog_path)
    policy = read_json(policy_path)
    result: set[str] = set()

    for item in entries(catalog, "llm_model_catalog_models", catalog_path):
        if not isinstance(item, dict):
            raise ValueError(f"{catalog_path}: model entries must be JSON objects")
        result.add(identifier(item.get("name"), catalog_path, "name"))
        aliases = item.get("aliases", [])
        if not isinstance(aliases, list):
            raise ValueError(f"{catalog_path}: aliases must be a JSON array")
        result.update(identifier(alias, catalog_path, "aliases entry") for alias in aliases)
        if "hf_repo" in item:
            result.add(identifier(item["hf_repo"], catalog_path, "hf_repo"))

    for item in entries(policy, "models", policy_path):
        if not isinstance(item, dict):
            raise ValueError(f"{policy_path}: model entries must be JSON objects")
        result.add(identifier(item.get("id"), policy_path, "id"))
        result.add(identifier(item.get("upstream_id"), policy_path, "upstream_id"))

    if lanes_path is not None:
        # Lane and role names (judge, embeddings, ...) are what consumers are meant to write.
        vocabulary = read_json(lanes_path)
        if not isinstance(vocabulary, dict) or not isinstance(vocabulary.get("vocabulary"), list):
            raise ValueError(f"{lanes_path}: vocabulary must be a JSON array")
        result -= set(vocabulary["vocabulary"])

    if not result:
        raise ValueError("catalog and policy contain no model identifiers")
    return result


def scan(root: Path, identifiers: set[str], exempt_globs: list[str]) -> list[tuple[str, int, str]]:
    alternatives = "|".join(re.escape(value) for value in sorted(identifiers, key=lambda value: (-len(value), value)))
    matcher = re.compile(rf"(?<![A-Za-z0-9_.-])(?:{alternatives})(?![{TOKEN_CHARS}])")
    findings: set[tuple[str, int, str]] = set()

    for directory, subdirectories, filenames in os.walk(root):
        # .homelab-contracts is the workflow's sparse checkout of the catalog itself.
        subdirectories[:] = sorted(name for name in subdirectories if name not in {".git", ".homelab-contracts"})
        for filename in sorted(filenames):
            path = Path(directory) / filename
            relative = path.relative_to(root)
            if any(fnmatch.fnmatchcase(relative.as_posix(), pattern) for pattern in exempt_globs):
                continue
            content = path.read_bytes()
            if b"\0" in content:
                continue
            try:
                text = content.decode("utf-8")
            except UnicodeDecodeError:
                continue
            for line_number, line in enumerate(text.splitlines(), 1):
                findings.update(
                    (relative.as_posix(), line_number, match.group())
                    for match in matcher.finditer(line)
                )

    return sorted(findings)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path.cwd(), help="caller repository root")
    parser.add_argument("--catalog", required=True, type=Path, help="model-catalog.json path")
    parser.add_argument("--policy", required=True, type=Path, help="model-policy.json path")
    parser.add_argument("--lanes", type=Path, help="lanes.json path; its vocabulary is never a finding")
    parser.add_argument("--exempt-globs", default="", help="newline-separated paths to exempt")
    args = parser.parse_args()

    try:
        if not args.root.is_dir():
            raise ValueError(f"repository root is not a directory: {args.root}")
        model_ids = load_identifiers(args.catalog, args.policy, args.lanes)
        patterns = [line.strip() for line in args.exempt_globs.splitlines() if line.strip()]
        findings = scan(args.root, model_ids, patterns)
    except (OSError, ValueError) as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 2

    for path, line, model_id in findings:
        print(f"{path}:{line}: literal {model_id}")
    return 1 if findings else 0


if __name__ == "__main__":
    raise SystemExit(main())
