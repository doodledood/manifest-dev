"""Helpers for tests that assert phrases in shipped prose."""

from __future__ import annotations

import re
from pathlib import Path


def flat(text: str) -> str:
    """Collapse whitespace so a phrase assertion survives prose re-wrapping."""
    return " ".join(text.split())


def flat_file(path: Path) -> str:
    """A file's text with its whitespace collapsed, as `flat` does."""
    return flat(path.read_text(encoding="utf-8"))


def section(text: str, heading: str) -> str:
    """One `## heading` section of Markdown `text`: its heading line and body, up to the next
    `## ` heading. Fails when the section is missing, so a renamed heading cannot pass as an empty
    section."""
    match = re.search(
        rf"^## {re.escape(heading)}[ \t]*$.*?(?=^## |\Z)",
        text,
        re.MULTILINE | re.DOTALL,
    )
    assert match, f"no `## {heading}` section"
    return match.group(0)
