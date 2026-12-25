"""`--no-docs` and `--team` keep a figure-out session from writing any project document.

Docs mode carries figure-out's project writes, and both flags suppress it. Recall offered its own
capture of a ruling found only in a local log as a decision record "written on acceptance" — and
`--autonomous` self-accepts an offer whose gate fires — so a run under `--no-docs`, such as the
audit-state-machines sweep that must write nothing in the audited project, could still write a
record there. Recall now names the ruling in the read instead under either flag, and so does
autonomous mode's reopen of a decision record, which self-accepts the superseding record otherwise.
"""

from __future__ import annotations

import re
from pathlib import Path

from tests.prose import flat

REFERENCES = (
    Path(__file__).resolve().parent.parent
    / "claude-plugins"
    / "manifest-dev"
    / "skills"
    / "figure-out"
    / "references"
)
AUTONOMOUS = REFERENCES / "autonomous.md"
RECALL = (
    Path(__file__).resolve().parent.parent
    / "claude-plugins"
    / "manifest-dev"
    / "skills"
    / "figure-out"
    / "references"
    / "RECALL.md"
)


def test_recall_writes_no_record_under_no_docs_or_team() -> None:
    text = flat(RECALL.read_text(encoding="utf-8"))
    assert "written on acceptance" in text, "recall no longer offers a captured record"
    rule = re.search(r"[^.]*`--no-docs`[^.]*\.", text)
    assert rule, f"{RECALL.name} must say what its capture does under `--no-docs`"
    assert "`--team`" in rule.group(0) and "offers no write" in rule.group(0), (
        f"{RECALL.name} must offer no project write under `--no-docs` or `--team`: "
        f"{rule.group(0)}"
    )


def test_autonomous_reopen_writes_no_record_under_no_docs_or_team() -> None:
    text = flat(AUTONOMOUS.read_text(encoding="utf-8"))
    assert (
        "self-accept the record offer" in text
    ), "autonomous no longer self-accepts a reopen"
    assert (
        "under `--no-docs` or `--team`, which write no project document, name in the read the"
        " record it would write and the one it would restatus, and offer no write"
        in text
    ), f"{AUTONOMOUS.name} must write no record under `--no-docs` or `--team`"


def test_saved_goals_write_nothing_under_no_docs_team_or_interview_only() -> None:
    skill_text = flat((REFERENCES.parent / "SKILL.md").read_text(encoding="utf-8"))
    assert "`references/SAVED_GOAL.md`" in skill_text
    saved_goal_text = flat((REFERENCES / "SAVED_GOAL.md").read_text(encoding="utf-8"))
    assert (
        "with zero repository writes under `--no-docs`, `--team`, interview-only mode,"
        " `no-repo-writes`, `private` mode, or no writable branch" in saved_goal_text
    ), "figure-out/references/SAVED_GOAL.md must suppress saved-goal repo writes under --no-docs/--team/interview-only"
    interview_text = flat((REFERENCES / "INTERVIEW.md").read_text(encoding="utf-8"))
    assert (
        "Write no project file, and offer no setup, record, glossary entry or saved goal."
        in interview_text
    ), "INTERVIEW.md must suppress saved-goal offers"
