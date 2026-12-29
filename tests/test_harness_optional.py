"""The verification harness is the project's choice, never a run's. Each workflow skill that
builds, gates on or offers a harness keeps the condition that it does so only where the project
chose one, and names the project's own way of verifying as the other path. Keeping the project's
checks sound is every run's duty, whatever form they take.

Holds the decision in docs/adr/20261015-the-verification-harness-is-optional.md.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat

SKILLS = Path(__file__).resolve().parent.parent / "claude-plugins/manifest-dev/skills"

# Per file: the clause making harness work conditional on the project's choice, and the clause
# naming the project's own way as the other path.
CONDITIONS = {
    "define/references/MANIFEST.md": (
        "harness is the project's choice, never the run's",
        "no gate or Deliverable builds a harness the project did not choose",
    ),
    "do/SKILL.md": (
        "One on disk counts as chosen where the project-surfaces section of its context file names no way of verifying",
        "Its verification harness is its own choice: build none where it has none.",
    ),
    "do/references/VERIFICATION.md": (
        "this file applies where the project keeps a verification harness, which is the "
        "project's choice and never the run's",
        "Build what the change needs that the harness lacks",
    ),
    "figure-out/references/READ.md": (
        "never a harness the project did not choose",
        "or the project's own commands and steps",
    ),
    "figure-out/tasks/CODING.md": (
        "Where the project chose the harness, a touched path with no recipe",
        "the project verifies its own way, or never chose",
    ),
    "setup-project/references/INSTALL.md": (
        "install it unless the user opts out to keep verifying the project's own way",
        "record them in the own-way form of the verification bullet",
    ),
    "setup-project/references/NORTH_STAR_FORMAT.md": (
        "That entry is where the choice lives",
        "verifies its own way by choice: add no separate verification tool to it",
    ),
}

# Per file: the clause keeping the project's own checks sound. The line is build versus maintain,
# so dropping repair for checks outside a harness reopens the class the record closed.
REPAIR = {
    "define/references/MANIFEST.md": "Building is the choice's; keeping sound is every run's",
    "do/SKILL.md": "repair one you meet that is broken or not fit to trust",
    "figure-out/tasks/CODING.md": (
        "A check of theirs that is broken or not fit to trust is repaired as part of the work, in "
        "its own form"
    ),
    "setup-project/references/VERIFICATION_HARNESS.md": (
        "every run keeps sound the checks the project has, in whatever form"
    ),
}

# Sentences that built or seeded a harness wherever the project named none.
UNCONDITIONAL = (
    "build one from what is found, or from nothing",
    "a new verification harness the user may remove",
    "Where it is missing, or a recipe the work touches is drifting",
)


def _text(path: str) -> str:
    return flat((SKILLS / path).read_text(encoding="utf-8"))


@pytest.mark.parametrize(("path", "clauses"), CONDITIONS.items())
def test_harness_work_is_conditional_on_the_projects_choice(
    path: str, clauses: tuple[str, str]
) -> None:
    text = _text(path)
    for clause in clauses:
        assert clause in text, f"{path} lost the optional-harness clause: {clause!r}"


@pytest.mark.parametrize(("path", "clause"), REPAIR.items())
def test_runs_keep_the_projects_own_checks_sound(path: str, clause: str) -> None:
    assert clause in _text(
        path
    ), f"{path} lost the duty to repair checks in any form: {clause!r}"


@pytest.mark.parametrize("phrase", UNCONDITIONAL)
def test_no_skill_builds_a_harness_unconditionally(phrase: str) -> None:
    hits = [
        str(p.relative_to(SKILLS))
        for p in SKILLS.rglob("*.md")
        if phrase in flat(p.read_text(encoding="utf-8"))
    ]
    assert (
        not hits
    ), f"{phrase!r} builds a harness the project did not choose, in {hits}"
