"""A deferred reference does not state when to read it.

Progressive disclosure keeps a reference's trigger in the file that loads it (`CONTEXT.md` →
*Progressive Disclosure*). A condition written inside the deferred file can only be read after the
load it was meant to gate, so it gates nothing, and as a second copy of the real trigger it drifts:
issue #492's review found one such opener already narrower than the trigger in `SKILL.md`. A
reference opens by saying what it holds; the loading file says when to read it.
"""

from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
REFERENCES = sorted(ROOT.glob("claude-plugins/*/skills/*/references/**/*.md"))
# An opening sentence that tells the reader when to read or load this file.
LOAD_CONDITION = re.compile(
    r"(?:Read|Load)\b[^.]*?\b(?:when|before|after|once|if|only)\b"
)


def _opening(path: Path) -> str:
    """The first line of prose after the title: no heading, rule or blank line."""
    for line in path.read_text(encoding="utf-8").splitlines():
        text = line.strip()
        if text and not text.startswith(("#", "---")):
            return text
    return ""


def test_references_exist() -> None:
    assert REFERENCES, "no reference files found"


# Holds in part docs/adr/20261211-personal-and-private-direction-loads-only-where-that-setup-exists.md.
def test_no_reference_opens_with_its_own_load_condition() -> None:
    offenders = {
        path.relative_to(ROOT).as_posix(): opening
        for path in REFERENCES
        if LOAD_CONDITION.match(opening := _opening(path))
    }
    assert not offenders, (
        "a reference states when to read it, which only the file that loads it can do; open "
        f"with what it holds instead: {offenders}"
    )


def test_load_condition_catches_after_and_once_and_allows_purpose_openers() -> None:
    for bad in (
        "Load after `figure-out` returns its read.",
        "Read once the review finishes.",
        "Load before writing any repository file.",
    ):
        assert LOAD_CONDITION.match(bad), f"missed deferred trigger: {bad!r}"
    for good in (
        "Post-read follow-up offers and rejection-record rules for after `figure-out`'s read.",
        "Standards for reviewing code bugs and state transitions.",
    ):
        assert not LOAD_CONDITION.match(good), f"false positive: {good!r}"
