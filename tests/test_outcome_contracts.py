"""A skill's `SKILL.md` states what a run is for and what fails it; what only some runs need stands in a
reference, with the condition it loads on.

Holds docs/adr/20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed.md,
docs/adr/20261228-do-done-and-escalate-are-outcome-contracts-and-direction-is-read-once.md,
docs/adr/20261228-define-states-what-fails-a-contract-and-the-rest-loads-when-needed.md,
docs/adr/20261229-ticket-skills-state-what-fails-them-and-the-rest-loads-when-needed.md,
docs/adr/20261229-design-and-its-reviews-state-what-fails-them-and-the-rest-loads-when-needed.md,
docs/adr/20261229-the-reviews-state-what-fails-them-and-the-rest-loads-when-needed.md and
docs/adr/20261229-setup-and-the-prompt-guide-state-what-fails-them.md.

A cap on words was rejected before (docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md),
so these checks hold where a rule lives, not how long a file is.
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest

from tests.prose import flat, section
from tests.test_shared_blocks import BLOCKS

PLUGINS = Path(__file__).resolve().parent.parent / "claude-plugins"

# The shared blocks that every run of the skill needs, so that its SKILL.md carries them.
EVERY_RUN: dict[str, set[str]] = {
    "figure-out": {"decision-ask"},
    "define": {"decision-ask"},
    "design": set(),
    "do": set(),
    "done": set(),
    "escalate": set(),
    "next-ticket": set(),
    "orchestrate": set(),
    "prompt-engineering": set(),
    "review-design": set(),
    "review-pr": {"direction-review"},
    "review-pr-holistic": set(),
    "review-pr-thread-verify": set(),
    "review-prompt": set(),
    "review-writing": set(),
    "babysit-pr": set(),
    "run-ticket": set(),
    "setup-project": set(),
    "ticket-up": set(),
}
# The heading of the table that says when each reference loads.
LOADS = {
    "figure-out": "Modes and what loads",
    "define": "What loads",
    "design": "What loads",
    "do": "What loads",
    "next-ticket": "What loads",
    "orchestrate": "What loads",
    "prompt-engineering": "What loads",
    "review-design": "What loads",
    "review-pr": "What loads",
    "review-prompt": "What loads",
    "review-writing": "What loads",
    "run-ticket": "What loads",
    "ticket-up": "What loads",
}
# Named beside a reference that has a row and read with it, or with the register that a text has.
READ_WITH_ANOTHER = {
    "references/PRODUCT_KNOWLEDGE.md",
    "references/DOCS-STYLE-REFERENCE.md",
    "references/PROSE-FLOOR-REFERENCE.md",
    "references/WRITING-REFERENCE.md",
}
# Reached from another reference of the same skill, or by another skill, not from its SKILL.md.
NAMED_ELSEWHERE = {
    "figure-out": {"ADR_FORMAT.md", "DRAFT.md", "SAVED_GOAL.md", "slack-mrkdwn.md"},
    "ticket-up": {"AUTHORITY.md", "FILE_STORE.md", "GITHUB_STORE.md"},
}


def _core(skill: str) -> str:
    (path,) = PLUGINS.glob(f"manifest-dev*/skills/{skill}/SKILL.md")
    return path.read_text(encoding="utf-8")


@pytest.mark.parametrize("skill", sorted(EVERY_RUN))
def test_the_core_carries_no_shared_block_that_only_some_runs_need(skill: str) -> None:
    core = flat(_core(skill))
    carried = {name for name, (_, marker, _) in BLOCKS.items() if marker in core}
    assert carried == EVERY_RUN[skill], (
        "a shared block that only some runs need belongs in a reference, with the condition it "
        f"loads on in SKILL.md: {sorted(carried ^ EVERY_RUN[skill])}"
    )


@pytest.mark.parametrize("skill", sorted(LOADS))
def test_every_reference_the_core_loads_has_a_condition(skill: str) -> None:
    core = _core(skill)
    rows = {
        name: condition.strip()
        for name, condition in re.findall(
            r"^\| `(references/[\w-]+\.md)`[^|]*\| ([^|]+) \|",
            section(core, LOADS[skill]),
            re.MULTILINE,
        )
    }
    named = set(re.findall(r"`(references/[\w-]+\.md)`", core))
    missing = sorted(named - rows.keys() - READ_WITH_ANOTHER)
    assert not missing, f"no row in the table says when these load: {missing}"
    assert all(rows.values()), rows


def test_design_says_in_its_core_what_waits_for_a_yes() -> None:
    """A settled request loads no rule on drawing out an outcome, so this limit stands before the table."""
    core = flat(_core("design"))
    limit = (
        "Spending, taking something away from people and what cannot be undone wait for the "
        "person's yes, whoever is there."
    )
    assert limit in core
    assert core.index(limit) < core.index("## What loads")


@pytest.mark.parametrize("skill", sorted(EVERY_RUN))
def test_the_core_names_every_reference_it_ships(skill: str) -> None:
    """A row that is dropped leaves its reference unread, and nothing else would show it."""
    core = _core(skill)
    (folder,) = PLUGINS.glob(f"manifest-dev*/skills/{skill}")
    shipped = {path.name for path in folder.glob("references/*.md")}
    unnamed = {name for name in shipped if f"references/{name}" not in core}
    assert unnamed == NAMED_ELSEWHERE.get(skill, set())
