"""figure-out's `SKILL.md` states what a session is for and what fails it, and nothing that only
some sessions need.

Holds docs/adr/20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed.md.

The file grew from about 1,500 words to 7,159 in fifteen weeks. Each addition answered one incident
or belonged to another concern, such as how to make a prototype or who may set a saved goal, and sat
where every session paid for it, a plain "why does this happen" among them. A cap on words was
rejected before (docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md), so
`tests/test_outcome_contracts.py` holds where a rule lives, not how long the file is. This file pins what
the skill is for.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat

FIGURE_OUT = (
    Path(__file__).resolve().parent.parent
    / "claude-plugins/manifest-dev/skills/figure-out"
)
SKILL = (FIGURE_OUT / "SKILL.md").read_text(encoding="utf-8")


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
