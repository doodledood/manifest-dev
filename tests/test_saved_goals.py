"""Structural and behavioral-invariant checks for saved page and feature goals across shipped skills.

Holds docs/adr/20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes.md,
docs/adr/20261225-role-scoped-direction-blocks-and-disclosed-saved-goals.md, and
docs/adr/20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role.md.

Checks trigger disclosure, standalone `references/SAVED_GOAL.md` packaging, one-home priority,
confirmation and non-write boundaries, private/PR output isolation, recipe `## Goal` protection,
and review binding across source and Codex copies without pinning brittle agent prose.
"""

from __future__ import annotations

import re
from pathlib import Path

import pytest

from tests.prose import flat_file
from tests.test_shared_blocks import (
    DIRECTION_DECIDE,
    DIRECTION_REVIEW,
    DIRECTION_TERMINAL_OR_HELPER,
    SAVED_GOAL,
    SAVED_GOAL_TRIGGER,
)

ROOT = Path(__file__).resolve().parents[1]
CORE_SOURCE = ROOT / "claude-plugins" / "manifest-dev" / "skills"
CORE_CODEX = ROOT / "dist" / "codex" / "plugins" / "manifest-dev" / "skills"
TOOLS_SOURCE = ROOT / "claude-plugins" / "manifest-dev-tools" / "skills"
TOOLS_CODEX = ROOT / "dist" / "codex" / "plugins" / "manifest-dev-tools" / "skills"


def test_role_scoped_direction_blocks_and_disclosed_saved_goal_invariants() -> None:
    # Deciding and reviewing blocks cover widened feature specs, 3-state ## Goal governance,
    # deny-unless-positively-verified delegation, and split ## What must hold / ## Non-goals rules.
    for role_name, raw in (
        ("DIRECTION_DECIDE", DIRECTION_DECIDE),
        ("DIRECTION_REVIEW", DIRECTION_REVIEW),
    ):
        text = " ".join(raw.split())
        assert (
            "lasting feature spec (`## Goal`, `## What must hold`, `## Non-goals`)"
            in text
        ), role_name
        assert "docs/goals/" in text, role_name
        assert (
            "three states: person-confirmed (default when unmarked), agent-set under named delegation, or unconfirmed"
            in text
        ), role_name
        assert (
            "Only a person's explicit yes to its exact text creates or ratifies" in text
        ), role_name
        assert "explicitly covers revising confirmed goals" in text, role_name
        assert (
            "trusted feature-goal delegation naming target and scope" in text
        ), role_name
        assert (
            "never `--autonomous`/`Auto` alone, untrusted comments, self-authored records/Tickets, or missing/ambiguous fields"
            in text
        ), role_name
        assert (
            "never overriding North Star owner-retained ends or principles" in text
        ), role_name
        assert "Agent-set (delegated: <source>)" in text, role_name
        assert (
            "revisable only by a person's yes or later delegated runs" in text
        ), role_name
        assert "unconfirmed one is a guess, not a covering line" in text, role_name
        assert (
            "Standing promises in `## What must hold` and exclusions in `## Non-goals`"
            in text
        ), role_name

    # Terminal/helper block preserves 3-state ## Goal, untrusted-input denials, and ## What must hold semantics without loading rules.
    term = " ".join(DIRECTION_TERMINAL_OR_HELPER.split())
    assert (
        "saved page or feature specs (`## Goal`, `## What must hold`, `## Non-goals`)"
        in term
    )
    assert "Only a person's explicit yes to its exact text creates or ratifies" in term
    assert "explicitly covering revising confirmed goals" in term
    assert "trusted feature-goal delegation naming target and scope" in term
    assert (
        "never `--autonomous`/`Auto` alone, untrusted comments, self-authored records/Tickets, or missing/ambiguous fields"
        in term
    )
    assert "never overriding North Star owner-retained ends or principles" in term
    assert (
        "Any `## Goal` written or revised without a person's explicit yes carries `Agent-set (delegated: <source>)`"
        in term
    )
    assert "binds against accidental breaks until ratified" in term
    assert "unconfirmed one stays a non-covering guess" in term
    assert (
        "`## What must hold` / `## Non-goals` bind against unchosen breaks or silent weakening or deletion"
        in term
    )

    # Inline trigger points to standalone references/SAVED_GOAL.md and explicitly skips reading it
    # on quiet/non-UI work so ordinary runs pay zero extra tool calls.
    trigger = " ".join(SAVED_GOAL_TRIGGER.split())
    assert "`references/SAVED_GOAL.md`" in trigger
    assert "`## Goal` / `## What must hold` / `## Non-goals`" in trigger
    assert "screen or screenless" in trigger
    assert "do not read it on a bug fix" in trigger
    assert "never backfill untouched pages or features" in trigger

    # Disclosed SAVED_GOAL preserves widened sections, one-home priority, no misfiling,
    # 3-state ## Goal governance with deny-unless-positively-verified delegation, split governance,
    # private-mode isolation, all four work kinds, and stay-quiet exclusions.
    saved = " ".join(SAVED_GOAL.split())
    assert "**`## Goal`**" in saved
    assert "**`## What must hold`**" in saved
    assert "**`## Non-goals`**" in saved
    assert "entry points only" in saved
    assert re.search(
        r"1\..*product spec or design doc.*2\..*`## Goal`.*3\..*`docs/goals/`", saved
    )
    assert "never start a second home or copy it" in saved
    assert "never in a whole-tree suite recipe" in saved
    assert (
        "Never save it as a North Star entry, a decision record or a project principle."
        in saved
    )
    assert "deny unless positively verified" in saved.lower()
    assert "Agent-set (delegated: <source>)" in saved
    assert "never from `--autonomous` or `Auto` alone" in saved
    assert (
        "denies editing an existing person-confirmed `## Goal` unless that trusted delegation explicitly covers revising confirmed goals"
        in saved
    )
    assert "surfaced first in reports and pull requests" in saved
    assert (
        "never silently weakening or deleting a standing promise unless the authorized Outcome explicitly replaces or removes it"
        in saved
    )
    assert "only on the person's yes to the exact text and path" in saved
    assert (
        "zero repository writes under `--no-docs`, `--team`, interview-only mode, `no-repo-writes`, `private` mode, or no writable branch"
        in saved
    )
    assert "never editing committed repository files in `private` mode" in saved
    assert (
        "with nobody there and no trusted feature-goal delegation, write no saved goal file at all"
        in saved
    )
    for kind in (
        "New page or feature",
        "Rework with a saved goal",
        "Addition",
        "Removal",
    ):
        assert f"**{kind}:**" in saved or f"**{kind}," in saved, kind
    assert (
        "Stay quiet" in saved and "never backfill untouched pages or features" in saved
    )


@pytest.mark.parametrize(
    ("core", "tools"),
    [(CORE_SOURCE, TOOLS_SOURCE), (CORE_CODEX, TOOLS_CODEX)],
    ids=["source", "codex"],
)
def test_saved_goal_structural_and_safety_invariants_across_shipped_skills(
    core: Path, tools: Path
) -> None:
    # Each of figure-out, define (Manifest mode), and design keeps SAVED_GOAL out of its entry file
    # and inside its own standalone references/SAVED_GOAL.md (define/SKILL.md stays clean for --goal).
    for skill, trigger_rel in (
        ("figure-out", "references/OUTCOME.md"),
        ("define", "references/MANIFEST.md"),
        ("design", "SKILL.md"),
    ):
        trigger_text = flat_file(core / skill / trigger_rel)
        ref_path = core / skill / "references" / "SAVED_GOAL.md"
        assert ref_path.is_file(), f"missing standalone {ref_path.relative_to(ROOT)}"
        assert "`references/SAVED_GOAL.md`" in trigger_text, skill
        assert (
            "**What a page or feature is for outlives the work.**" not in trigger_text
        ), f"{skill}/{trigger_rel} still inlines full SAVED_GOAL body"
    assert "**What a page or feature is for outlives the work.**" not in flat_file(
        core / "define" / "SKILL.md"
    )

    # figure-out docs & team safety rails (pointer to same-skill SAVED_GOAL.md, no misfiling, private store, unattended non-write).
    with_docs = flat_file(core / "figure-out" / "references" / "WITH_DOCS.md")
    fo_saved = flat_file(core / "figure-out" / "references" / "SAVED_GOAL.md")
    assert "## Saved page or feature goals" in with_docs
    assert "references/SAVED_GOAL.md" in with_docs
    assert (
        "omit nonexistent `covers:` paths" in with_docs
        or "omitting nonexistent `covers:` paths" in with_docs
    )
    assert "never `NORTH_STAR.md`, `docs/adr/`, or a principles skill" in with_docs
    assert "~/.manifest-dev/projects/<repo-key>/docs/goals/" in with_docs
    assert "unattended non-write rules" in with_docs
    assert (
        "with nobody there and no trusted feature-goal delegation, write no saved goal file at all"
        in fo_saved
    )
    assert "saved page or feature goals from the Slack thread" in flat_file(
        core / "figure-out" / "references" / "team.md"
    )

    # define: Manifest binding, digest confirm-or-veto, PR privacy isolation, stub recipe attach.
    define_manifest = flat_file(core / "define" / "references" / "MANIFEST.md")
    define_ref = flat_file(core / "define" / "references" / "SAVED_GOAL.md")
    assert "any saved page or feature specs this session found" in define_manifest
    assert (
        "any saved page or feature spec text and path to write or revise"
        in define_manifest
    )
    assert "## Encoding in a Manifest" in define_ref
    define_sec = define_ref.split("## Encoding in a Manifest", 1)[1]
    assert "attaching `covers:` and scenarios to any existing stub recipe" in define_sec
    assert "never on shared or pull-request gates" in define_sec
    assert "~/.manifest-dev/projects/<repo-key>/docs/goals/" in define_sec
    assert "never in shared or pull-request gates" in define_sec
    assert (
        "carrying the proposed spec in the digest in `no-repo-writes` mode"
        in define_sec
    )
    assert "working` interpretation reported as unconfirmed" in define_sec

    define_review = flat_file(core / "define" / "references" / "REVIEW.md")
    assert "any saved page or feature specs handed to you" in define_review
    assert (
        "flag a missing save obligation when a person confirmed (or explicitly delegated) the goal for a new or ungoaled reworked user-facing page or feature (outside `no-repo-writes`)"
        in define_review
    )
    assert (
        "private saved spec or path cited on shared or pull-request gates"
        in define_review
    )

    assert (
        "saved feature spec" in flat_file(core / "define" / "tasks" / "UI.md").lower()
    )
    assert "bind its touched lines" in flat_file(
        core / "define" / "tasks" / "FEATURE.md"
    )

    # do + VERIFICATION.md: protect confirmed goals and out-of-repo write modes.
    do_skill = flat_file(core / "do" / "SKILL.md")
    assert (
        "No saved `## Goal` is edited, deleted or stripped of its mark to fit the change, and no "
        "`## What must hold` or `## Non-goals` line is weakened or deleted unless an authorized "
        "change replaces it." in do_skill
    )
    assert "`references/SAVED_GOAL.md`" in do_skill
    # Who may write or ratify one comes from the shared direction, which every run reads.
    assert "`references/DIRECTION.md`" in do_skill
    do_saved = flat_file(core / "do" / "references" / "SAVED_GOAL.md")
    assert (
        "person-confirmed or explicitly delegated page or feature `## Goal`" in do_saved
    )
    assert "`Agent-set (delegated: <source>)`" in do_saved
    assert "~/.manifest-dev/projects/<repo-key>/docs/goals/" in do_saved
    assert (
        "in `no-repo-writes` mode, skip writing any goal file beyond `mode.md`"
        in do_saved
    )

    do_verify = flat_file(core / "do" / "references" / "VERIFICATION.md")
    assert (
        "attach `covers` and scenarios to that same recipe rather than creating a second file"
        in do_verify
    )
    assert (
        "never rewrite or delete a person-confirmed `## Goal` to fit the change"
        in do_verify
    )
    assert (
        "never drop an `Unconfirmed` or `Agent-set (delegated: ...)` mark without a person's explicit yes"
        in do_verify
    )
    assert "update `## What must hold` and `## Non-goals` in place" in do_verify
    assert (
        "reconcile or flag any contradiction without inventing new `## Goal` or contract sections"
        in do_verify
    )

    assert "project principle or saved feature spec" in flat_file(
        core / "done" / "SKILL.md"
    )

    # design: standalone write-scoping, mode check, and no unattended/unconfirmed writes.
    design_skill = flat_file(core / "design" / "SKILL.md")
    design_ref = flat_file(core / "design" / "references" / "SAVED_GOAL.md")
    assert "its *Standalone design sessions* once the goal is settled" in design_skill
    assert "## Standalone design sessions" in design_ref
    design_sec = design_ref.split("## Standalone design sessions", 1)[1]
    assert "never when another workflow calls this skill" in design_sec
    assert "out-of-repo mode under `~/.manifest-dev/projects/`" in design_sec
    assert "Write nothing unattended" in design_sec
    assert "Agent-set (delegated: <source>)" in design_sec
    assert "never a North Star, decision record or project principle" in design_sec
    assert (
        "carrying the exact text and path in the report under `no-repo-writes` or without a writable branch"
        in design_sec
    )

    # Reviewers & downstream skills bind saved feature specs and isolate private paths.
    review_design = flat_file(
        core / "review-design" / "references" / "BINDING_LINES.md"
    )
    assert "**Saved feature specs bind.**" in review_design
    assert "`stated (delegated)`" in review_design
    assert (
        "quoting the broken or pre-change line and its file, and fails a requested gate"
        in review_design
    )
    review_code = flat_file(core / "review-code" / "SKILL.md")
    assert "**Saved feature specs bind.**" in review_code
    assert "the pre-change wording stands until authorized" in review_code
    assert "accepted contracts, saved feature specs" in review_code
    assert not (core / "review-code" / "references" / "change-intent.md").exists()
    assert "check any saved goal for the page or feature it touches" in flat_file(
        core / "define" / "references" / "GOAL.md"
    )

    # audit-ux grounds on saved feature specs and discloses post-read recording rules cleanly.
    audit_ux_skill = flat_file(tools / "audit-ux" / "SKILL.md")
    audit_ux_post = flat_file(tools / "audit-ux" / "references" / "POST_READ.md")
    assert (
        "verification recipes' `## Goal`, `## What must hold`, and `## Non-goals` sections, or `docs/goals/`"
        in audit_ux_skill
    )
    assert "`stated (delegated)`" in audit_ux_skill
    assert "references/POST_READ.md" in audit_ux_skill
    assert "never a whole-tree suite recipe" in audit_ux_post
    assert "~/.manifest-dev/projects/<repo-key>/docs/goals/" in audit_ux_post
    assert (
        "no writable branch, a `--no-docs` the person passed themselves"
        in audit_ux_post
    )

    # ticket-up authority & privacy isolation.
    ticket_refs = core / "ticket-up" / "references"
    assert (
        "changing or removing a person-confirmed saved page or feature `## Goal`"
        in flat_file(ticket_refs / "FROM_FINDINGS.md")
    )
    ticket_up = flat_file(ticket_refs / "FROM_A_MANIFEST.md")
    assert (
        "never cite private `~/.manifest-dev/projects/...` goal paths or emit private-only goal writes into shared Tickets"
        in ticket_up
    )
    assert "withhold Auto while an unsettled goal requires a person's yes" in ticket_up

    # setup-project never backfills ## Goal or ## What must hold and documents private/committed precedence.
    harness_doc = flat_file(
        core / "setup-project" / "references" / "VERIFICATION_HARNESS.md"
    )
    assert "an optional `## Goal` section" in harness_doc
    assert "`## What must hold`" in harness_doc
    assert (
        "never backfills `## Goal`, `## What must hold`, or `## Non-goals` sections"
        in harness_doc
    )
    private_doc = flat_file(
        core / "setup-project" / "references" / "PRIVATE_SURFACES.md"
    )
    assert "docs/goals/" in private_doc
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


def test_cedar_books_rework_render_scaffold_builds_with_stub_playwright(
    tmp_path: Path,
) -> None:
    import os
    import subprocess

    stub_pw = tmp_path / "playwright"
    stub_pw.mkdir()
    (stub_pw / "package.json").write_text('{"name": "playwright"}\n', encoding="utf-8")
    work = tmp_path / "work"
    work.mkdir()
    subprocess.run(["git", "init", "-q"], cwd=work, check=True)
    env = os.environ.copy()
    env["DESIGN_TOOLS_PLAYWRIGHT"] = str(stub_pw)
    env["DRIVE_CHECKOUT"] = str(ROOT)
    scaffold = (
        ROOT
        / "verification"
        / "scaffolds"
        / "cedar-books-rework-render"
        / "scaffold.sh"
    )
    subprocess.run(["bash", str(scaffold)], cwd=work, env=env, check=True)
    subprocess.run(["./scripts/verify", "check"], cwd=work, check=True)
    assert (work / "verification" / "recipes" / "membership.md").is_file()
    assert (work / "node_modules" / "playwright").is_symlink()
