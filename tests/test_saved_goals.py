"""Property checks for saved page and feature goals across shipped skills.

Holds docs/adr/20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes.md.

Ensures every shipped skill that settles, encodes, builds, reviews, audits or hands off work on
user-facing pages or features carries the shared one-home, confirmation, protection, review-binding
and stay-quiet rules, and that distribution copies stay in sync.
"""

from __future__ import annotations

from pathlib import Path

import pytest

from tests.prose import flat_file
from tests.test_shared_blocks import DIRECTION, SAVED_GOAL

ROOT = Path(__file__).resolve().parents[1]
CORE_SOURCE = ROOT / "claude-plugins" / "manifest-dev" / "skills"
CORE_CODEX = ROOT / "dist" / "codex" / "plugins" / "manifest-dev" / "skills"
TOOLS_SOURCE = ROOT / "claude-plugins" / "manifest-dev-tools" / "skills"
TOOLS_CODEX = ROOT / "dist" / "codex" / "plugins" / "manifest-dev-tools" / "skills"


def test_shared_blocks_cover_saved_goals_and_stay_quiet() -> None:
    direction = " ".join(DIRECTION.split())
    for clause in (
        "any confirmed goal saved for a page or feature the work touches",
        "any saved goal that bears on the work (in its recipe, product spec, design doc or `docs/goals/`)",
        "counts as confirmed unless marked unconfirmed",
        "changes only on a person's yes to its exact text (or their yes to retiring the whole page or feature)",
        "an unconfirmed one is a guess, not a covering line",
    ):
        assert clause in direction, clause

    saved = " ".join(SAVED_GOAL.split())
    for clause in (
        "screen or screenless, such as a command or email",
        "the project's existing goal, product spec or design doc for that page or feature",
        "never start a second home or copy it",
        "that page or feature's own recipe under `## Goal`",
        "never in a whole-tree suite recipe",
        "a plain file under `docs/goals/` naming the paths or surfaces it covers",
        "Never save it as a North Star entry, a decision record or a project principle.",
        "persist it to its one home (or, in a plan or Manifest, encode saving it as a hard requirement) only on the person's yes to the exact text and path, following this skill's project-write rules",
        "with zero repository writes under `--no-docs`, `--team`, interview-only mode, `no-repo-writes`, `private` mode, or no writable branch",
        "never write a confirmed goal to project files",
        "name each thing people have today that the rework removes, hides or moves out of the way and what they lose",
        "state which part of it the addition serves and ask nothing about the goal unless the request conflicts with it",
        "state that no saved goal exists and go on without waiting for one",
        "state what the saved goal loses",
        "Stay quiet — ask, write and add nothing about saved goals — on a bug fix, a wording or spacing tweak, a refactor, a disposable draft or throwaway work, a session with no project, or a project with nothing people use; never backfill untouched pages or features.",
    ):
        assert clause in saved, clause


@pytest.mark.parametrize(
    ("core", "tools"),
    [(CORE_SOURCE, TOOLS_SOURCE), (CORE_CODEX, TOOLS_CODEX)],
    ids=["source", "codex"],
)
def test_saved_goal_rules_across_shipped_skills(core: Path, tools: Path) -> None:
    with_docs = flat_file(core / "figure-out" / "references" / "WITH_DOCS.md")
    for clause in (
        "A write to a principles skill or a saved page or feature goal that the user accepted is the action too",
        "saved page or feature goals (`docs/goals/` or recipe `## Goal` edits)",
        "accepted saved page or feature goals under `docs/goals/`",
        "## Saved page or feature goals (offered, written on a yes)",
        "omit nonexistent `covers:` paths so `verify check` passes",
        "Never offer to save a page or feature goal in `NORTH_STAR.md`, `docs/adr/`, or a principles skill.",
        "~/.manifest-dev/projects/<repo-key>/docs/goals/",
        "An unattended run (`--autonomous`) writes no new confirmed goal to repository files",
    ):
        assert clause in with_docs, f"WITH_DOCS.md missing {clause!r}"

    define = flat_file(core / "define" / "SKILL.md")
    for clause in (
        "**Saved page or feature goals bind and persist.**",
        "encode saving that exact confirmed goal text to its one lasting home",
        "attaching `covers:` and scenarios to any existing stub recipe rather than creating a second file",
        "never routing a page or feature goal into `NORTH_STAR.md`, `docs/adr/`, or a principles skill",
        "keep the goal as a `working` interpretation reported as unconfirmed",
        "any saved page or feature goals this session found",
        "any saved page or feature goal text and path to write or revise",
    ):
        assert clause in define, f"define/SKILL.md missing {clause!r}"

    define_review = flat_file(core / "define" / "references" / "REVIEW.md")
    assert "any saved page or feature goals handed to you" in define_review
    assert (
        "flag a missing save obligation on a new or ungoaled reworked user-facing page or feature"
        in define_review
    )

    define_ui = flat_file(core / "define" / "tasks" / "UI.md")
    assert "A confirmed saved goal for the surface" in define_ui
    define_feature = flat_file(core / "define" / "tasks" / "FEATURE.md")
    assert (
        "bind its touched lines directly on the feature's existing review and exercise gates"
        in define_feature
    )

    do_skill = flat_file(core / "do" / "SKILL.md")
    for clause in (
        "a confirmed saved page or feature goal",
        "never edit or delete one (or drop an unconfirmed mark) to fit the change",
        "whether or not the project keeps a verification harness",
        "in `private` mode, write under `~/.manifest-dev/projects/<repo-key>/docs/goals/` rather than inside the repository",
    ):
        assert clause in do_skill, f"do/SKILL.md missing {clause!r}"

    do_verify = flat_file(core / "do" / "references" / "VERIFICATION.md")
    for clause in (
        "Update each touched recipe's `covers`, scenarios, entry points and gotchas to match the change",
        "attach `covers` and scenarios to that same recipe rather than creating a second file",
        "never rewrite or delete a confirmed `## Goal` (or drop an unconfirmed mark) to fit the change",
    ):
        assert clause in do_verify, f"do/references/VERIFICATION.md missing {clause!r}"

    done = flat_file(core / "done" / "SKILL.md")
    assert "a request set aside for a project principle or confirmed saved goal" in done

    design = flat_file(core / "design" / "SKILL.md")
    assert (
        "offer to write that exact goal text to its one lasting home (never a North Star, decision record or project principle)"
        in design
    )

    review_design = flat_file(core / "review-design" / "SKILL.md")
    assert "**Confirmed saved goals bind.**" in review_design
    assert (
        "quoting the broken or pre-change line and its file, and fails a requested gate"
        in review_design
    )

    review_code = flat_file(core / "review-code" / "SKILL.md")
    assert "**Confirmed saved goals bind.**" in review_code
    assert "the pre-change wording stands until a person says yes" in review_code

    change_intent = flat_file(core / "review-code" / "references" / "change-intent.md")
    assert "**Saved page or feature goals**" in change_intent

    audit_ux = flat_file(tools / "audit-ux" / "SKILL.md")
    for clause in (
        "verification recipes' `## Goal` sections, or `docs/goals/`",
        "that surface's own verification recipe under `## Goal` (never a whole-tree suite recipe)",
        "such as under `docs/goals/`",
        "no writable branch, a `--no-docs` the person passed themselves",
        "~/.manifest-dev/projects/<repo-key>/docs/goals/",
    ):
        assert clause in audit_ux, f"audit-ux/SKILL.md missing {clause!r}"

    write_goal = flat_file(tools / "write-goal" / "SKILL.md")
    assert "check any saved goal for the page or feature it touches" in write_goal

    ticket_up = flat_file(core / "ticket-up" / "SKILL.md")
    assert (
        "changing or removing a confirmed saved page or feature goal always is"
        in ticket_up
    )
    assert "withhold Auto while an unsettled goal requires a person's yes" in ticket_up

    harness_doc = flat_file(
        core / "setup-project" / "references" / "VERIFICATION_HARNESS.md"
    )
    assert "an optional `## Goal` section" in harness_doc
    assert (
        "Setup never backfills `## Goal` sections for existing pages or features"
        in harness_doc
    )

    private_doc = flat_file(
        core / "setup-project" / "references" / "PRIVATE_SURFACES.md"
    )
    assert "docs/goals/" in private_doc
    assert (
        "saved page or feature goals inside existing product specs, design docs, or verification recipes (`## Goal`)"
        in private_doc
    )
    assert (
        "committed saved page or feature goals likewise override private `docs/goals/`"
        in private_doc
    )


def test_saved_goal_followup_continuation_prompts_exist_and_are_documented() -> None:
    recipe = (ROOT / "verification" / "recipes" / "figure-out.md").read_text(
        encoding="utf-8"
    )
    for rel in (
        "verification/prompts/goal-new-page-followup.md",
        "verification/prompts/goal-no-harness-followup.md",
    ):
        assert (ROOT / rel).is_file(), f"missing continuation prompt {rel}"
        assert rel in recipe, f"figure-out recipe no longer documents {rel}"
