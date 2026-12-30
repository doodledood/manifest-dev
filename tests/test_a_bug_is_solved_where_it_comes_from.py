"""Every bug that figure-out, define or do meets is solved where it comes from.

Holds docs/adr/20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from.md.

The rule stands once in the entry prompt of each of the three skills, because a skill ships alone and
a run reads its entry prompt whatever its topic is. The copies differ only in what the skill does with
a bug: figure-out recommends, define asks for, do builds. Each clause below is a part of the rule, and
a copy that loses one lets that skill patch the case and leave the kind again. Change one copy, change
the others. Only do also says what the weakness is, that the earlier fixes come out first and that a
design that breaks is repaired, because only do builds a design:
docs/adr/20261230-in-do-the-earlier-fixes-come-out-before-the-design-is-built.md.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat_file

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "claude-plugins/manifest-dev/skills"
CODEX = ROOT / "dist/codex/plugins/manifest-dev/skills"

OPENINGS = {
    "figure-out": "**It fixes a bug and leaves its kind.**",
    "define": "**It has a bug fixed and leaves its kind.**",
    "do": "**A bug was fixed and its kind was left.**",
}
SHARED = (
    "Each fix should leave fewer problems to come",
    "what in the design allows the bug, which earlier fixes that weakness needed, where else it"
    " sits, and the design in which it cannot happen",
    "A first of its kind is",
    "in every place it sits. From the second on,",
    "the earlier fixes answered",
    "they come out",
    "a choice somebody",
    "the bug is still fixed in every place it sits, and the",
    "Beyond the fix's own test, a check is only for what no design can hold",
    "A true one-off, which sits nowhere else and is not shown to come back, gets a small fix, and one"
    " line saying so instead of the rest. A project's own rule on how, or how far, a bug is fixed wins",
)


def _rule(skills: Path, name: str) -> str:
    """The rule's own bullet, from its opening to the next one."""
    text = flat_file(skills / name / "SKILL.md")
    opening = OPENINGS[name]
    assert (
        text.count(opening) == 1
    ), f"{name}/SKILL.md states the rule on a bug's kind once"
    return text[text.index(opening) :].split(" - **", 1)[0]


# Holds docs/adr/20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from.md.
@pytest.mark.parametrize("skills", [SOURCE, CODEX], ids=["source", "codex"])
@pytest.mark.parametrize("name", OPENINGS)
def test_each_skill_holds_every_bug_to_the_rule(skills: Path, name: str) -> None:
    rule = _rule(skills, name)
    for clause in SHARED:
        assert clause in rule, f"{name}/SKILL.md lost {clause!r}"


@pytest.mark.parametrize("skills", [SOURCE, CODEX], ids=["source", "codex"])
def test_each_skill_says_which_bugs_it_covers(skills: Path) -> None:
    assert (
        "the one it was asked for, its own, one on the path, or one a review or a person reports"
        in _rule(skills, "do")
    )
    assert "also where the bug is not the topic" in _rule(skills, "figure-out")
    assert "also where the bug is a small part of the work" in _rule(skills, "define")
    # The owner turned the step down for goals: docs/adr/20261224-rejected-the-step-before-a-fix-…
    assert "With `--goal`, add none of this to what the sources settle" in _rule(
        skills, "define"
    )


@pytest.mark.parametrize("skills", [SOURCE, CODEX], ids=["source", "codex"])
def test_nothing_in_do_cuts_a_weakness_short_or_puts_the_check_first(
    skills: Path,
) -> None:
    entry = flat_file(skills / "do/SKILL.md")
    harvest = flat_file(skills / "do/references/HARVEST.md")
    assert "The other places of a fix's own weakness are no different issue" in entry
    assert (
        "is reported as debt, with why and with the design that would end it" in entry
    )
    assert (
        "crosses a hard limit of the Manifest or is a choice somebody retains" in entry
    )
    assert harvest.index("**Design before check:**") < harvest.index("**The bar:**")
    assert "A check covers what no design can hold" in harvest


# Holds docs/adr/20261230-in-do-the-earlier-fixes-come-out-before-the-design-is-built.md.
@pytest.mark.parametrize("skills", [SOURCE, CODEX], ids=["source", "codex"])
def test_do_repairs_a_design_that_breaks_an_earlier_report(skills: Path) -> None:
    rule = _rule(skills, "do")
    for clause in (
        "The weakness is what that part of the design cannot tell or does not know, never this"
        " report's own story",
        "every rule, exception or limit that an earlier report put there to make up for the same gap"
        " is an earlier fix of it",
        "All of them are out before you build it, and it is tried on each of those reports as on the"
        " new one",
        "What breaks then shows what the design still lacks, never that the report has another cause",
        "repair the design or give it another shape, and go on, with no earlier fix put back and no"
        " new rule laid beside it",
        "One stays only where it would be needed with that gap filled too, and the report lists each",
        "That no design holds is shown as a gate out of reach is",
        "names each design tried and the report it broke",
        "or none holds, the earlier fixes stay, or go back if they were out",
    ):
        assert clause in rule, f"do/SKILL.md lost {clause!r}"
