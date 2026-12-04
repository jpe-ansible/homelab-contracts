#!/usr/bin/env python3
"""Reject catalog model identifiers retyped outside caller-owned SSOT files."""

from __future__ import annotations

import argparse
import json
from pathlib import Path
import re
import sys


CATALOG_MODELS_KEY = "llm_model_catalog_models"
REPOSITORY_FIELDS = {"hf_repo", "repo_id"}
POLICY_IDENTIFIER_FIELDS = {"id", "upstream_id", "superseded_by"}


def _add_strings(value: object, values: set[str]) -> None:
    if isinstance(value, str) and value.strip():
        values.add(value.strip())
    elif isinstance(value, list):
        for item in value:
            _add_strings(item, values)


def _collect_repository_ids(node: object, values: set[str]) -> None:
    if isinstance(node, dict):
        for key, value in node.items():
            if key in REPOSITORY_FIELDS:
                _add_strings(value, values)
            _collect_repository_ids(value, values)
    elif isinstance(node, list):
        for item in node:
            _collect_repository_ids(item, values)


def _collect_policy_ids(node: object, values: set[str]) -> None:
    if isinstance(node, dict):
        for key, value in node.items():
            if key in POLICY_IDENTIFIER_FIELDS:
                _add_strings(value, values)
            elif key == "models" and isinstance(value, dict):
                values.update(str(model_key) for model_key in value)
            _collect_policy_ids(value, values)
    elif isinstance(node, list):
        for item in node:
            _collect_policy_ids(item, values)


def load_identifiers(catalog_path: Path) -> set[str]:
    """Load model names, repository IDs, catalog references, and policy IDs."""
    catalog = json.loads(catalog_path.read_text(encoding="utf-8"))
    if not isinstance(catalog, dict):
        raise ValueError("catalog must contain a JSON object")
    models = catalog.get(CATALOG_MODELS_KEY)
    if not isinstance(models, list):
        raise ValueError(f"catalog must contain a {CATALOG_MODELS_KEY} array")

    values: set[str] = set()
    for model in models:
        if not isinstance(model, dict):
            raise ValueError("catalog model entries must be JSON objects")
        _add_strings(model.get("name"), values)
        _add_strings(model.get("catalog_model"), values)
        _collect_repository_ids(model, values)

    policy_path = catalog_path.with_name("model-policy.json")
    policy = json.loads(policy_path.read_text(encoding="utf-8"))
    if not isinstance(policy, dict):
        raise ValueError("model policy must contain a JSON object")
    _collect_policy_ids(policy, values)
    return values


def _excluded_paths(root: Path, globs: list[str]) -> tuple[set[Path], set[Path]]:
    """Expand caller globs into excluded files and directory subtrees."""
    files: set[Path] = set()
    directories: set[Path] = set()
    for pattern in globs:
        if not pattern:
            continue
        for match in root.glob(pattern):
            if match.is_symlink():
                continue
            relative = match.relative_to(root)
            if match.is_dir():
                directories.add(relative)
            elif match.is_file():
                files.add(relative)
    return files, directories


def _is_excluded(relative: Path, files: set[Path], directories: set[Path]) -> bool:
    return relative in files or any(
        directory == relative or directory in relative.parents
        for directory in directories
    )


def _identifier_pattern(values: set[str]) -> re.Pattern[str] | None:
    if not values:
        return None
    identifiers = "|".join(
        re.escape(value) for value in sorted(values, key=len, reverse=True)
    )
    # A slash-prefixed provider form is accepted like the reference scanner.
    # Slash and the usual model-name punctuation remain part of the token, so
    # a shorter ID cannot match inside a longer model ID.
    return re.compile(
        r"(?<![A-Za-z0-9_.:@+-])(?:[A-Za-z0-9_.:@+-]+/)?"
        rf"(?P<identifier>{identifiers})"
        r"(?![A-Za-z0-9_./:@+-])"
    )


def scan(
    root: Path,
    values: set[str],
    ssot_globs: list[str],
    exempt_globs: list[str],
) -> list[str]:
    pattern = _identifier_pattern(values)
    if pattern is None:
        return []

    excluded_files, excluded_directories = _excluded_paths(
        root, ssot_globs + exempt_globs
    )
    findings: list[str] = []
    for path in sorted(root.rglob("*")):
        relative = path.relative_to(root)
        if not path.is_file() or path.is_symlink() or ".git" in relative.parts:
            continue
        if _is_excluded(relative, excluded_files, excluded_directories):
            continue

        content = path.read_bytes()
        if b"\0" in content:
            continue
        try:
            text = content.decode("utf-8")
        except UnicodeDecodeError:
            continue

        for line_number, line in enumerate(text.splitlines(), start=1):
            for match in pattern.finditer(line):
                findings.append(
                    f"{relative.as_posix()}:{line_number}: {match.group('identifier')}"
                )
    return findings


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, required=True, help="caller repository root")
    parser.add_argument(
        "--ssot-glob", action="append", default=[], help="caller-owned SSOT path glob"
    )
    parser.add_argument(
        "--exempt-glob", action="append", default=[], help="history or other exempt path glob"
    )
    parser.add_argument("--catalog", type=Path, required=True, help="shared model-catalog.json path")
    args = parser.parse_args(argv)

    try:
        root = args.root.resolve(strict=True)
        catalog_path = args.catalog.resolve(strict=True)
        if not root.is_dir():
            raise ValueError("--root must be a directory")
        values = load_identifiers(catalog_path)
        findings = scan(root, values, args.ssot_glob, args.exempt_glob)
    except (OSError, ValueError, json.JSONDecodeError) as error:
        print(f"model-id-retype-scan: {error}", file=sys.stderr)
        return 2

    for finding in findings:
        print(finding)
    return 1 if findings else 0


if __name__ == "__main__":
    raise SystemExit(main())
