#!/usr/bin/env python3
"""Repository validator adapted from OpenAI's Codex skill-creator validator."""

# Modified for this repository's strict two-field skill frontmatter contract.
# Upstream source: https://github.com/openai/skills/blob/49f948faa9258a0c61caceaf225e179651397431/skills/.system/skill-creator/scripts/quick_validate.py
# See THIRD_PARTY_LICENSES.md for attribution and Apache-2.0 license text.
# Licensed under the Apache License, Version 2.0.

import re
import sys
from pathlib import Path

import yaml


def fail(message: str) -> None:
    print(message)
    raise SystemExit(1)


def main() -> None:
    if len(sys.argv) != 2:
        fail("Usage: python quick_validate.py <skill-directory>")

    skill_file = Path(sys.argv[1]) / "SKILL.md"
    if not skill_file.is_file():
        fail("SKILL.md not found")

    content = skill_file.read_text(encoding="utf-8")
    match = re.match(r"^---\n(.*?)\n---", content, re.DOTALL)
    if not match:
        fail("Invalid YAML frontmatter")

    try:
        frontmatter = yaml.safe_load(match.group(1))
    except yaml.YAMLError as error:
        fail(f"Invalid YAML: {error}")

    if not isinstance(frontmatter, dict) or set(frontmatter) != {"name", "description"}:
        fail("Frontmatter must contain only name and description")

    name = frontmatter["name"]
    description = frontmatter["description"]
    if not isinstance(name, str) or not re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", name):
        fail("name must be lowercase hyphen-case")
    if len(name) > 64:
        fail("name exceeds 64 characters")
    if not isinstance(description, str) or not description.strip() or len(description) > 1024:
        fail("description must be nonempty and at most 1024 characters")

    print("Skill is valid!")


if __name__ == "__main__":
    main()
