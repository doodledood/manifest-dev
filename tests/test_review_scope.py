"""Hold review-code's review scope as the outcome every change state needs.

The skill once shipped the Git commands that collect a change, and this test ran them against
each state a change can be in. The owner's ruling of 2026-12-11
(docs/adr/20261211-review-prompts-state-outcomes-and-the-model-chooses-how.md) leaves how a run
establishes what changed to the run, so the test holds the outcome those commands served: the
scope reaches every state below, new files are read in full, a change with no base or nothing
to review is asked about or reported BLOCKED rather than guessed, and an old issue on a line the
change edited is not reported as the change's.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat_file

ROOT = Path(__file__).resolve().parents[1]
COPIES = (
    ROOT / "claude-plugins/manifest-dev/skills/review-code/SKILL.md",
    ROOT / "dist/codex/plugins/manifest-dev/skills/review-code/SKILL.md",
)

# Each state a change can be in, and the words of the scope that reach it.
STATES = {
    "committed": "everything the branch changes against its base",
    "staged": "committed or not, staged or not",
    "unstaged": "committed or not, staged or not",
    "untracked": "new files read in full",
    "staged-then-reverted": "staged or not",
}


@pytest.mark.parametrize("state", sorted(STATES))
@pytest.mark.parametrize("path", COPIES, ids=("source", "codex"))
def test_review_scope_reaches_each_change_state(path: Path, state: str) -> None:
    text = flat_file(path)
    assert STATES[state] in text, f"{path} no longer reaches {state} work"


@pytest.mark.parametrize("path", COPIES, ids=("source", "codex"))
def test_review_scope_names_its_base_and_what_settles_a_missing_one(path: Path) -> None:
    text = flat_file(path)
    assert "the pull request's target or the repository's default branch" in text
    assert (
        "With no reviewable change or no base you can establish, ask, or with no one to ask"
        " report BLOCKED naming what would settle it." in text
    )
    assert "report only what the change introduces or exposes" in text


@pytest.mark.parametrize("path", COPIES, ids=("source", "codex"))
def test_changing_a_line_does_not_make_its_old_issues_the_changes(path: Path) -> None:
    """A dimension that scopes itself to introduced, modified or changed code must not count an
    old defect toward a verdict because the change edited its line: what the change introduces or
    exposes is what it is judged on.
    """
    assert "Changing a line does not introduce its old issues." in flat_file(path)
