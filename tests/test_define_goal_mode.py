"""Deterministic locks for unified `define --goal` mode and `figure-out` outcome interviewing.

Holds docs/adr/20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out.md
and docs/adr/20261224-rejected-the-step-before-a-fix-in-the-goals-write-goal-writes.md.

Guards Turn-0 mode precedence, `--goal` read-only / zero-bloat / portable privacy boundaries,
the overflow Manifest-upgrade offer, unified open-request routing through `figure-out --no-docs --no-log`,
`figure-out/SKILL.md`'s reconciled `OUTCOME_INTERVIEW`, and retirement of `write-goal` and `SCHEMA.md`
across both source and Codex distribution copies.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat_file

ROOT = Path(__file__).resolve().parents[1]
CORE_SOURCE = ROOT / "claude-plugins" / "manifest-dev" / "skills"
CORE_CODEX = ROOT / "dist" / "codex" / "plugins" / "manifest-dev" / "skills"
TOOLS_SOURCE = ROOT / "claude-plugins" / "manifest-dev-tools" / "skills"
TOOLS_CODEX = ROOT / "dist" / "codex" / "plugins" / "manifest-dev-tools" / "skills"


@pytest.mark.parametrize(
    ("core", "tools"),
    [(CORE_SOURCE, TOOLS_SOURCE), (CORE_CODEX, TOOLS_CODEX)],
    ids=["source", "codex"],
)
def test_write_goal_and_schema_md_are_retired(core: Path, tools: Path) -> None:
    assert not (
        tools / "write-goal"
    ).exists(), "write-goal must be deleted with no alias"
    assert not (
        core / "define" / "references" / "SCHEMA.md"
    ).exists(), "SCHEMA.md must be absorbed into MANIFEST.md"
    assert (core / "define" / "references" / "MANIFEST.md").is_file()
    assert (core / "define" / "references" / "GOAL.md").is_file()


@pytest.mark.parametrize("core", [CORE_SOURCE, CORE_CODEX], ids=["source", "codex"])
def test_define_turn_0_mode_precedence_and_isolation(core: Path) -> None:
    skill = flat_file(core / "define" / "SKILL.md")
    babysit = flat_file(core / "define" / "references" / "BABYSIT_MODE.md")

    # Strict Turn-0 precedence: (1) --babysit -> (2) --goal -> (3) <manifest-path> -> (4) default.
    i_babysit = skill.index("1. **`--babysit <pr-url>`**")
    i_goal = skill.index("2. **`--goal`**")
    i_amend = skill.index("3. **`<manifest-path>` without `--goal` or `--babysit`**")
    i_default = skill.index("4. **Default (Manifest mode, including empty `/define`)**")
    assert i_babysit < i_goal < i_amend < i_default

    # Conflict halts and --goal outranking <manifest-path> without mutating it.
    assert "Cannot combine --babysit and --goal." in skill
    assert "Cannot combine --babysit and --goal." in babysit
    assert "Outranks `<manifest-path>`:" in skill
    assert "never routes to `references/AMENDMENT.md` or edits the Manifest" in skill
    assert "never when they ask for a Manifest, a hill-climb" in skill
    assert "do not read `references/MANIFEST.md`" in skill
    assert "or any file under `tasks/`" in skill

    # define/SKILL.md stays clean of Manifest-only bulk so --goal never loads it.
    assert "## Manifest Schema" not in skill
    assert "## Task files" not in skill
    assert "Manifest complete: <manifest-path>" not in skill
    assert skill.count("RECALL.md") == 1
    goal_dispatch = skill.split("2. **`--goal`**", 1)[1].split(
        "3. **`<manifest-path>`", 1
    )[0]
    assert "../figure-out/references/RECALL.md" in goal_dispatch
    assert "Before encoding a new Manifest" not in skill

    # Post-interview task-file deferral in MANIFEST.md.
    manifest = flat_file(core / "define" / "references" / "MANIFEST.md")
    assert (
        "Once the outcome is settled (after any interview or prototypes finish)"
        in manifest
    )
    assert (
        "before the interview, so the dialogue carries the encoding forward"
        not in manifest
    )


@pytest.mark.parametrize("core", [CORE_SOURCE, CORE_CODEX], ids=["source", "codex"])
def test_define_goal_read_only_privacy_and_overflow_invariants(core: Path) -> None:
    skill = flat_file(core / "define" / "SKILL.md")
    goal = flat_file(core / "define" / "references" / "GOAL.md")

    # Read-only, zero-bloat, no step before a bug fix, no /do handoff, no host continuation goal.
    for clause in (
        "write zero repository files",
        "zero Manifest files (unless the user accepts an overflow upgrade to `MANIFEST.md`)",
        "zero saved-goal files",
        "zero `/do` handoff",
        "set no running host continuation goal",
        "Never edit or mutate a passed `<manifest-path>`",
        "Do not load task files under `tasks/` for quality gates",
        "run `RECALL.md` debt-folding",
        "cut a verification-first Deliverable 1",
        "inject the step before a bug fix that `SKILL.md` → *What fails it* asks of a Manifest",
    ):
        assert clause in goal, f"GOAL.md lost read-only/zero-bloat clause: {clause!r}"

    # Portable output-channel privacy.
    for text, label in (
        (skill, "define/SKILL.md"),
        (goal, "define/references/GOAL.md"),
    ):
        assert "personal-<area>-principles" in text, label
        assert "local home-directory paths" in text, label
    assert "never cite `personal-<area>-principles` skills" in goal
    assert "never cite or include `~/.manifest-dev/...` private surfaces" in goal

    # Overflow valve names specific cuts AND offers one-read upgrade to MANIFEST.md with zero re-interviewing.
    assert "do not emit a goal block" in goal
    assert (
        "name the specific obligations that could be cut to fit within 4,000 characters"
        in goal
    )
    assert (
        "offer to upgrade directly to a full Manifest (`MANIFEST.md`) carrying everything already settled with zero re-interviewing"
        in goal
    )
    assert (
        "without editing any read-only input source or re-asking settled questions"
        in goal
    )

    # Unified open-request routing via figure-out --no-docs --no-log + stay-direct seams.
    assert "Invoke `figure-out --no-docs --no-log`" in goal
    assert (
        "visual prototypes for a new or reworked design are delegated to the executing agent downstream"
        in goal
    )
    assert "Stay direct here (do not start `figure-out`)" in goal
    assert "resolving a single sharp gap" in goal
    assert "updating an earlier goal" in goal
    assert "running unattended (`--autonomous`" in goal
    assert "handling a clear, self-contained request" in goal

    # Bare plain-text code fence output contract preserved.
    assert (
        "Return the goal as one paragraph inside a single bare plain-text code fence"
        in goal
    )
    assert "no `/goal` or command prefix" in goal


@pytest.mark.parametrize("core", [CORE_SOURCE, CORE_CODEX], ids=["source", "codex"])
def test_figure_out_outcome_interview_reconciliation_and_caller_agnostic_suppression(
    core: Path,
) -> None:
    fo = flat_file(core / "figure-out" / "SKILL.md")
    outcome = flat_file(core / "figure-out" / "references" / "OUTCOME.md")
    interview = flat_file(core / "figure-out" / "references" / "INTERVIEW.md")
    auto = flat_file(core / "figure-out" / "references" / "autonomous.md")

    # The interview's home reconciles it with how figure-out talks to people, the cases that get no
    # interview, --autonomous, and a caller that leaves prototypes to whoever builds the work.
    for clause in (
        "Those questions go out as `SKILL.md` → *Talking to them* says: the ones that need none of each other's answers together, the rest in later rounds.",
        "A plain fault with one cause, a factual lookup, an aim that is already settled (such as a play-back they confirmed) and harm that is going on get no interview, nor its closing question.",
        "you answer the closing question yourself as `references/autonomous.md` says, and what they required stays hard",
        "settle the outcome and return the read without building any, unless the person asks for them now",
    ):
        assert (
            clause in outcome
        ), f"figure-out/references/OUTCOME.md lost reconciliation clause: {clause!r}"
    assert "Ask through the host's question-selection capability by default" in fo

    # No --goal switchboard leaked into figure-out.
    for text, label in (
        (fo, "figure-out/SKILL.md"),
        (outcome, "figure-out/references/OUTCOME.md"),
        (interview, "figure-out/references/INTERVIEW.md"),
        (auto, "figure-out/references/autonomous.md"),
    ):
        assert (
            "--goal" not in text
        ), f"{label} leaked caller-specific --goal switchboard"

    # INTERVIEW.md points to OUTCOME.md rather than duplicating OUTCOME_INTERVIEW.
    assert (
        "`references/OUTCOME.md` → *Interview until the outcome is precise*"
        in interview
    )
    assert "**Interview until the outcome is precise.**" not in interview

    # autonomous.md keeps caller-agnostic text-only continuation suppression.
    assert (
        "When your caller states that its assignment drafts text only and sets no running goal, "
        "carry the Read contract below as a local checkpoint before returning; do not set or print "
        "a continuation goal." in auto
    )
    assert 'yields its `"Only their answer closes it"` wait to self-answering' in auto
