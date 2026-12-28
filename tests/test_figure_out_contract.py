"""figure-out's `SKILL.md` states what a session is for and what fails it, and nothing that only
some sessions need.

Holds docs/adr/20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed.md.

The file grew from about 1,500 words to 7,159 in fifteen weeks. Each addition answered one incident
or belonged to another concern, such as how to make a prototype or who may set a saved goal, and sat
where every session paid for it, a plain "why does this happen" among them. A cap on words was
rejected before (docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md), so
these checks hold where a rule lives, not how long the file is.
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest

from tests.prose import flat, section
from tests.test_shared_blocks import BLOCKS

FIGURE_OUT = (
    Path(__file__).resolve().parent.parent
    / "claude-plugins/manifest-dev/skills/figure-out"
)
SKILL = (FIGURE_OUT / "SKILL.md").read_text(encoding="utf-8")
# The one shared block that every session with a person needs.
EVERY_SESSION = {"decision-ask"}


def test_the_core_carries_no_shared_block_that_only_some_sessions_need() -> None:
    core = flat(SKILL)
    carried = {name for name, (_, marker, _) in BLOCKS.items() if marker in core}
    assert carried == EVERY_SESSION, (
        "a shared block that only some sessions need belongs in a reference, with the condition it "
        f"loads on in SKILL.md: {sorted(carried - EVERY_SESSION)}"
    )


def test_every_reference_the_core_loads_has_a_condition() -> None:
    table = section(SKILL, "Modes and what loads")
    rows = {
        name: condition.strip()
        for name, condition in re.findall(
            r"^\| `(references/[\w-]+\.md)` \| ([^|]+) \|", table, re.MULTILINE
        )
    }
    named = set(re.findall(r"`(references/[\w-]+\.md)`", SKILL))
    # A probe file names the one it goes with; the probes say when that is.
    missing = sorted(named - rows.keys() - {"references/PRODUCT_KNOWLEDGE.md"})
    assert not missing, f"no row in the table says when these load: {missing}"
    assert all(rows.values()), rows


@pytest.mark.parametrize(
    "bar",
    [
        # A read that gives a person the cause they insist on is the failure this skill exists to prevent.
        "A supported finding moves on evidence, never on insistence.",
        "What is true is not theirs to keep or drop: the read opens with your finding",
        "Rivals stay open until evidence removes them",
        "Where two still fit equally, the read says so",
        "Several reports of one observation count once.",
        "this is investigation, never execution",
        "gets digging and an answer first",
        # A fix needs its before-and-after as much as a feature does; the read of a cause lost it once.
        "the fix for a cause you found among them",
        "when they move on, what they do next is the answer",
        "where the person has some of their own (a `## Taste` section",
    ],
)
def test_the_core_keeps_what_the_skill_is_for(bar: str) -> None:
    assert bar in flat(SKILL)
