#!/usr/bin/env python3
"""Run lightweight publication checks without third-party dependencies."""

from __future__ import annotations

import re
import sys
from pathlib import Path
from urllib.parse import unquote


ROOT = Path(__file__).resolve().parent.parent
IGNORED_PARTS = {".git", "__pycache__"}
BINARY_SUFFIXES = {
    ".7z", ".class", ".doc", ".docx", ".gif", ".gz", ".jar", ".jpeg",
    ".jpg", ".mat", ".pdf", ".png", ".pyc", ".tar", ".zip",
}
FORBIDDEN_SOURCE_IDENTIFIERS = {
    "ArrayUtils", "ProblemaMochila", "SolucionMochila",
}
SECRET_PATTERNS = {
    "private key": re.compile(rb"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----"),
    "AWS access key": re.compile(rb"\b(?:AKIA|ASIA)[A-Z0-9]{16}\b"),
    "GitHub token": re.compile(rb"\bgh[opsu]_[A-Za-z0-9]{30,}\b"),
}
MARKDOWN_LINK = re.compile(r"!?\[[^]]*\]\(([^)]+)\)")


def files() -> list[Path]:
    return sorted(
        path for path in ROOT.rglob("*")
        if path.is_file() and not any(part in IGNORED_PARTS for part in path.parts)
    )


def validate() -> list[str]:
    errors: list[str] = []
    for path in files():
        relative = path.relative_to(ROOT)
        try:
            relative.as_posix().encode("ascii")
        except UnicodeEncodeError:
            errors.append(f"non-ASCII path: {relative}")

        data = path.read_bytes()
        if path.suffix.lower() in BINARY_SUFFIXES or b"\x00" in data:
            errors.append(f"binary file: {relative}")
            continue
        try:
            text = data.decode("utf-8")
        except UnicodeDecodeError:
            errors.append(f"non-UTF-8 text: {relative}")
            continue

        for label, pattern in SECRET_PATTERNS.items():
            if pattern.search(data):
                errors.append(f"possible {label}: {relative}")
        if path.suffix in {".java", ".m"}:
            for identifier in FORBIDDEN_SOURCE_IDENTIFIERS:
                if re.search(rf"\b{re.escape(identifier)}\b", text):
                    errors.append(f"course dependency {identifier}: {relative}")

        if path.suffix.lower() == ".md":
            for raw_target in MARKDOWN_LINK.findall(text):
                target = raw_target.strip().split(maxsplit=1)[0].strip("<>")
                if not target or target.startswith(("#", "http://", "https://", "mailto:")):
                    continue
                local_target = unquote(target.split("#", 1)[0])
                resolved = (path.parent / local_target).resolve()
                try:
                    resolved.relative_to(ROOT)
                except ValueError:
                    errors.append(f"link leaves repository in {relative}: {target}")
                    continue
                if not resolved.exists():
                    errors.append(f"broken link in {relative}: {target}")
    return errors


def main() -> int:
    errors = validate()
    if errors:
        for error in errors:
            print(f"ERROR: {error}")
        return 1
    print(f"Validation passed ({len(files())} files checked).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
