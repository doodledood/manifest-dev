"""Locks for single-contract slim Delta Manifests, thin `/do`, lean 3-file standalone
`review-code`, consumer alignment, widened living feature specs (`v51`), and starter principles
(`v52`).

Holds:
- docs/adr/20261227-single-contract-manifests-thin-do-and-four-layer-skill-boundaries.md
- docs/adr/20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test.md
- docs/adr/20261227-starter-principles-test-seam-and-production-diagnosability-surfaces-v52.md
- docs/adr/20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51.md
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
def test_single_contract_slim_manifest_schema_and_legacy_rejection_hold_across_consumers(
    core: Path, tools: Path
) -> None:
    manifest_doc = flat_file(core / "define" / "references" / "MANIFEST.md")
    for clause in (
        "The Manifest is the single complete contract of everything that would make its owner reject the finished work",
        "slim 4-section schema (`## 1. Intent`, optional `## 2. Invariants`, `## 3. Deliverables`, optional `## 4. Assumptions & Notes`)",
        "`Check:` / `Evidence:` is optional",
        "Every gate ends with `Judgment gate.` or `Deterministic gate.`",
        "Clarity of outcome and exact source authority win over brevity or speed",
        "zero `Architecture:` slot and zero deviation-logging duty",
        "**Encoding specialized task-file Defaults.**",
        "- **PR:** [Optional, `--babysit` only",
        "Scope ceiling",
        "GitHub pull request shipping (`../tasks/PR_LIFECYCLE.md`)",
    ):
        assert clause in manifest_doc, clause

    for retired in (
        "## 2. Initial Approach",
        "## 4. Process Guidance",
        "### INV-G1 — The change stops at what this Manifest authorized",
        "standing completion ledger",
        "bearer test",
    ):
        assert (
            retired.lower() not in manifest_doc.lower()
        ), f"MANIFEST.md carries retired {retired!r}"

    # UI task guidance restores the 1-line non-binding Notes: design lead without reviving PG-*.
    ui_task = flat_file(core / "define" / "tasks" / "UI.md")
    assert (
        "Use the design skill when creating or restyling user-visible surfaces"
        in ui_task
    )
    assert "non-binding `Notes:`" in ui_task

    # All Manifest consumers reject pre-slim legacy Manifests fail-closed with zero 16.0.0 shim.
    amendment = flat_file(core / "define" / "references" / "AMENDMENT.md")
    for clause in (
        "`## 2. Initial Approach`",
        "`## 4. Process Guidance` / `PG-*`",
        "a `verify:` block, or a `phase:` field",
        "stop and require fresh generation",
        "Never translate, migrate, or partially preserve it, and offer no migration path.",
    ):
        assert clause in amendment, f"AMENDMENT.md lost {clause!r}"

    babysit_mode = flat_file(core / "define" / "references" / "BABYSIT_MODE.md")
    for clause in (
        "NO `Initial Approach`, NO `Process Guidance`, and NO `verify:`/`phase:` fields",
        "if that recorded Manifest uses a retired legacy schema, `babysit-pr` halts and requires fresh generation rather than silently dropping custom gates",
        "scope-ceiling",
        "Shape A PR Proof",
        "PR Lifecycle via `check-pr`",
    ):
        assert clause in babysit_mode, f"BABYSIT_MODE.md lost {clause!r}"

    do_skill = flat_file(core / "do" / "SKILL.md")
    for clause in (
        "must not use retired pre-slim legacy structure",
        "Reject a legacy or invalid Manifest immediately and require fresh generation through `define`",
    ):
        assert clause in do_skill, f"do/SKILL.md lost {clause!r}"

    manifest_mode = flat_file(tools / "review-pr" / "references" / "MANIFEST_MODE.md")
    for clause in (
        "`## 2. Initial Approach`",
        "`## 4. Process Guidance` / `PG-*`",
        "incompatible legacy Manifest: stop and require fresh definition through `define`",
        "No self-referential `check-pr` loop",
        "No double-running review skills",
        "Activate the `review-pr-judgment` skill",
    ):
        assert clause in manifest_mode, f"MANIFEST_MODE.md lost {clause!r}"

    review_pr_skill = flat_file(tools / "review-pr" / "SKILL.md")
    assert "No-manifest mode only (skipped in manifest mode)" not in review_pr_skill
    assert (
        "In manifest mode, verify the Manifest's contract per `references/MANIFEST_MODE.md` across the reviewed range."
        in review_pr_skill
    )

    ticket_up = flat_file(core / "ticket-up" / "SKILL.md")
    assert "If the passed Manifest uses retired pre-slim legacy structure" in ticket_up
    assert "standing ledger" not in ticket_up.lower()
    assert (
        "Translate the Manifest's own compact scope, checks/journeys, review, and PR Proof/Lifecycle gates directly into plain, stranger-readable prose"
        in ticket_up
    )

    goal_ref = flat_file(core / "define" / "references" / "GOAL.md")
    assert "standing verification ledger" not in goal_ref.lower()
    assert (
        "when the Manifest carries a Shape A PR Proof gate, condense its PR Proof obligations into 1–2 plain-language sentences"
        in goal_ref
    )
    assert (
        "Translate the Manifest's own compact scope, checks/journeys, review, and PR gates directly into plain language"
        in goal_ref
    )
    assert (
        "never copy manifest-dev workflow skill names or PR-media CLI mechanics into the goal"
        in goal_ref
    )

    babysit = flat_file(tools / "babysit-pr" / "SKILL.md")
    for clause in (
        "if it uses retired pre-slim legacy structure",
        "halt and require fresh generation",
        "applying the same schema check — halt and require fresh generation if it carries retired pre-slim legacy structure rather than silently dropping custom gates",
    ):
        assert clause in babysit, f"babysit-pr/SKILL.md lost {clause!r}"

    run_ticket = flat_file(core / "run-ticket" / "SKILL.md")
    for clause in (
        "if it uses a retired legacy schema",
        "do not pass it to `do` — regenerate a fresh slim Manifest through `define` from the Ticket's durable prose anatomy",
    ):
        assert clause in run_ticket, f"run-ticket/SKILL.md lost {clause!r}"


@pytest.mark.parametrize(
    ("core", "tools"),
    [(CORE_SOURCE, TOOLS_SOURCE), (CORE_CODEX, TOOLS_CODEX)],
    ids=["source", "codex"],
)
def test_thin_do_retires_standing_ledger_and_keeps_permanent_github_safety_and_repos(
    core: Path, tools: Path
) -> None:
    do_path = core / "do" / "SKILL.md"
    do_text = flat_file(do_path)

    # Retired hidden standing completion ledger files and section must stay absent.
    assert not (core / "do" / "references" / "STANDING_REVIEWS.md").exists()
    assert not (core / "do" / "references" / "PR_SHIPPING.md").exists()
    for retired in (
        "STANDING_REVIEWS.md",
        "PR_SHIPPING.md",
        "Standing completion ledger",
        "REVIEW:journeys",
        "PR:proof",
        "PR:lifecycle",
    ):
        assert retired not in do_text, f"do/SKILL.md still carries retired {retired!r}"

    # Pre-fix design step stays in figure-out/tasks/BUG.md and NORTH_STAR_FORMAT.md, not /do.
    assert "Fixing a fault" not in do_text
    assert "design where it can't happen" not in do_text

    # Permanent multi-repo Repos: traversal and GitHub runtime safety floor live in do/SKILL.md.
    for clause in (
        "## Multi-repo traversal and runtime GitHub safety",
        "When `Repos:` is declared in Intent, one run covers every listed repository",
        "No force-push, no push to a base branch",
        "matches the PR's current head SHA",
        "If a push is rejected as non-fast-forward, re-fetch the PR and push nothing from the stale checkout",
        "never to an untrusted fork whose code would run with privileged secrets",
        "stop before merging unless the Manifest or assignment explicitly authorizes merging",
        "Load `references/EXTERNAL_REVIEW.md` before acting on external review feedback.",
        "credentials, tokens, env vars, user-level personal principles, private per-repo surfaces, and local home-directory paths in any form",
    ):
        assert (
            clause in do_text
        ), f"do/SKILL.md lost permanent safety/traversal clause {clause!r}"

    # Standalone 3-file review-code holds INV-G1 invariants cleanly.
    review_dir = core / "review-code"
    refs = sorted(p.name for p in (review_dir / "references").glob("*.md"))
    assert refs == ["defect-class.md", "state-machines.md"], refs
    review_text = flat_file(review_dir / "SKILL.md")
    assert "starter-principles" not in review_text
    assert "focus=change-intent" in review_text
    assert "Workaround in project-owned code" in review_text
    assert "do not delete the comment" in review_text
    assert "figure-out" not in review_text.lower()


def test_widened_feature_spec_and_v52_starter_principles_are_pinned() -> None:
    ns_raw = (
        CORE_SOURCE / "setup-project" / "references" / "NORTH_STAR_FORMAT.md"
    ).read_text(encoding="utf-8")
    ns = " ".join(ns_raw.split())
    assert "<!-- setup-project surfaces v52 -->" in ns
    harness_bullet = " ".join(
        ns_raw.split("- **Verification** — `<command>`", 1)[1]
        .split("- **Verification** — how this project checks", 1)[0]
        .split()
    )
    own_way_bullet = " ".join(
        ns_raw.split("- **Verification** — how this project checks", 1)[1]
        .split("```", 1)[0]
        .split()
    )
    for bullet in (harness_bullet, own_way_bullet):
        assert "`## Goal`, optional `## What must hold` and `## Non-goals`" in bullet
        assert "explicit trusted delegation" in bullet
        assert "without silently weakening" in bullet

    vh = flat_file(
        CORE_SOURCE / "setup-project" / "references" / "VERIFICATION_HARNESS.md"
    )
    assert "optional concise `## What must hold`" in vh
    assert "optional concise `## Non-goals`" in vh
    assert "under a named trusted delegation" in vh

    for verify_mts in (
        ROOT / "scripts" / "verify.mts",
        CORE_SOURCE / "setup-project" / "references" / "harness" / "verify.mts",
    ):
        text = flat_file(verify_mts)
        assert "Feature specs:" in text
        assert "optional concise \\`## What must hold\\`" in text
        assert "optional \\`## Non-goals\\`" in text
        assert "\\`## How a user reaches it\\`" in text
        assert (
            "trusted assignment explicitly delegates revising confirmed goals" in text
        )

    create_note = flat_file(
        CORE_SOURCE
        / "setup-project"
        / "references"
        / "harness"
        / "recipes"
        / "create-note.md"
    )
    assert "## What must hold" in create_note
    assert "## Non-goals" in create_note
    assert "## How a user reaches it" in create_note

    # Surfaces v52 verbatim owner-approved starter principles.
    code_starter = flat_file(
        CORE_SOURCE / "setup-project" / "references" / "starter-principles" / "code.md"
    )
    assert (
        "Only where the project keeps automated tests: **Put the test seam where the failure risk "
        "lives.** Keep risky wiring (which source, value, or freshness reaches a decision) behind "
        "one testable boundary rather than extracting easy math into a pure helper while leaving "
        "the risky shell untested — testing only the easy part leaves real failure paths "
        "unverified. Yields for thin pass-through shells with no branching or coordination logic."
        in code_starter
    )
    ops_starter = flat_file(
        CORE_SOURCE
        / "setup-project"
        / "references"
        / "starter-principles"
        / "operations.md"
    )
    assert (
        "**Make failures diagnosable without local reproduction.** Record enough structured "
        "failure context (error class or code and relevant job, request, or entity IDs, never "
        "secrets or private user text) on production and background failure paths to diagnose "
        "incidents from runtime signals alone — bare exceptions or swallowed context turn brief "
        "outages into blind hunts. Yields for expected high-volume client rejections where "
        "aggregate counts suffice, or single-process local paths where plain error output already "
        "names the failure." in ops_starter
    )
    local_code = flat_file(ROOT / ".claude" / "skills" / "code-principles" / "SKILL.md")
    assert "**Put the test seam where the failure risk lives.**" in local_code
    assert "Only where the project keeps automated tests:" not in local_code
