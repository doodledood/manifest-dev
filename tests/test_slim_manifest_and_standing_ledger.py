"""Locks for the slim Delta Manifest schema, built-in /do standing ledger, consumer
reconciliation, and widened living feature specs (surfaces v51).

Holds:
- docs/adr/20261226-slim-delta-manifests-and-builtin-do-standing-completion-ledger.md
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
def test_slim_delta_manifest_schema_and_legacy_rejection_hold_across_consumers(
    core: Path, tools: Path
) -> None:
    manifest_doc = flat_file(core / "define" / "references" / "MANIFEST.md")
    for clause in (
        "four sections (`## 1. Intent`, optional `## 2. Invariants`, `## 3. Deliverables`, optional `## 4. Assumptions & Notes`)",
        "never by naming `/do`-internal flags",
        "`Check:` / `Evidence:` is optional",
        "Every gate ends with `Judgment gate.` or `Deterministic gate.`",
        "Clarity of outcome and exact source authority win over brevity or speed",
        "zero `Architecture:` slot and zero deviation-logging duty",
    ):
        assert clause in manifest_doc, clause

    for retired in (
        "## 2. Initial Approach",
        "## 4. Process Guidance",
        "### INV-G1 — The change stops at what this Manifest authorized",
    ):
        assert retired not in manifest_doc, f"MANIFEST.md still carries {retired!r}"

    # All five Manifest consumers reject legacy Manifests fail-closed rather than translating
    # or running legacy stamped gates beside /do's built-in standing ledger.
    amendment = flat_file(core / "define" / "references" / "AMENDMENT.md")
    for clause in (
        "`## 2. Initial Approach`",
        "`## 4. Process Guidance` / `PG-*`",
        "the retired verbatim `INV-G1` scope-ceiling invariant",
        "stop and require fresh generation",
        "Never translate, migrate, or partially preserve it, and offer no migration path.",
    ):
        assert clause in amendment, f"AMENDMENT.md lost {clause!r}"

    babysit_mode = flat_file(core / "define" / "references" / "BABYSIT_MODE.md")
    for clause in (
        "retired verbatim `INV-G1` scope-ceiling invariant",
        "if that recorded Manifest uses a retired legacy schema, `babysit-pr` halts and requires fresh generation rather than silently dropping custom gates",
    ):
        assert clause in babysit_mode, f"BABYSIT_MODE.md lost {clause!r}"

    do_skill = flat_file(core / "do" / "SKILL.md")
    for clause in (
        "must not use the retired legacy schema",
        "the retired verbatim `INV-G1` scope-ceiling invariant",
        "Reject a legacy or invalid Manifest immediately and require fresh generation through `define`",
        "never translate, migrate, or run legacy stamped gates beside `/do`'s standing obligations",
        "Whenever any modified project repository's `origin` points at `github.com`",
        "an override or Taste entry dropping only `check-pr` still loads `references/PR_SHIPPING.md`",
    ):
        assert clause in do_skill, f"do/SKILL.md lost {clause!r}"

    manifest_mode = flat_file(tools / "review-pr" / "references" / "MANIFEST_MODE.md")
    for clause in (
        "`## 2. Initial Approach`",
        "`## 4. Process Guidance` / `PG-*`",
        "the retired verbatim `INV-G1` scope-ceiling invariant",
        "incompatible legacy Manifest: stop and require fresh definition through `define`",
    ):
        assert clause in manifest_mode, f"MANIFEST_MODE.md lost {clause!r}"

    review_pr_skill = flat_file(tools / "review-pr" / "SKILL.md")
    assert "No-manifest mode only (skipped in manifest mode)" not in review_pr_skill
    assert (
        "In manifest mode, run the widened review fleet per `references/MANIFEST_MODE.md` across the reviewed range."
        in review_pr_skill
    )

    define_manifest = flat_file(core / "define" / "references" / "MANIFEST.md")
    assert "**Encoding specialized task-file Defaults.**" in define_manifest
    assert "- **PR:** [Optional, `--babysit` only" in define_manifest

    standing_reviews = flat_file(core / "do" / "references" / "STANDING_REVIEWS.md")
    assert (
        "When a Manifest scopes the run strictly to work added on top of an inherited diff"
        in standing_reviews
    )

    ticket_up = flat_file(core / "ticket-up" / "SKILL.md")
    assert "If the passed Manifest uses the retired legacy schema" in ticket_up
    assert "Register: docs" in ticket_up

    goal_ref = flat_file(core / "define" / "references" / "GOAL.md")
    assert "Register: docs" in goal_ref

    babysit = flat_file(tools / "babysit-pr" / "SKILL.md")
    for clause in (
        "if it uses a retired legacy schema",
        "halt and require fresh generation rather than running legacy stamped gates",
        "applying the same slim-schema check — halt and require fresh generation if it carries a retired legacy schema rather than silently dropping custom gates or running legacy stamped gates",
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
def test_do_standing_completion_ledger_stays_lean_and_discloses_references(
    core: Path, tools: Path
) -> None:
    do_path = core / "do" / "SKILL.md"
    do_text = flat_file(do_path)
    reviews_path = core / "do" / "references" / "STANDING_REVIEWS.md"
    pr_path = core / "do" / "references" / "PR_SHIPPING.md"
    assert reviews_path.is_file(), reviews_path
    assert pr_path.is_file(), pr_path

    # Lean body check: do/SKILL.md discloses STANDING_REVIEWS.md and PR_SHIPPING.md rather
    # than inlining their checklists or PR proof templates.
    assert "load `references/STANDING_REVIEWS.md`" in do_text
    assert "load `references/PR_SHIPPING.md`" in do_text
    assert "`pr-media/<pull request number>`" not in do_text
    assert "REVIEW:journeys" not in do_text

    # Built-in SCOPE, multi-repo Repos: traversal, whole-tree checks, and standing obligations.
    for clause in (
        "## Standing completion ledger",
        "**Scope ceiling (`SCOPE`, hard Judgment gate):**",
        "When `Repos:` is declared in Intent, one run covers every listed repository",
        "pass every whole-tree check (lint, types, tests, build) and update and run every touched verification recipe",
        "standing verification obligation hold, each with fresh evidence",
    ):
        assert clause in do_text, f"do/SKILL.md lost {clause!r}"

    # Trigger-disclosed STANDING_REVIEWS.md covers every deterministic review & user-journey rule,
    # preserving docs/adr/20261102 and the disposable-draft exemption, without pre-fix BUG design.
    reviews_text = flat_file(reviews_path)
    for clause in (
        "**Disposable draft exemption.**",
        "Code diff (`REVIEW:code`)",
        "`defect-class` whenever the change fixes a defect",
        "Runnable user-facing feature (`REVIEW:journeys`)",
        "**Journeys driven as the person:**",
        "Rendered visual UI (`REVIEW:design`)",
        "Prompt, skill, or agent diff (`REVIEW:prompt`)",
        "Prose deliverable (`REVIEW:writing`)",
        "Uncovered touched area principles (`REVIEW:principles`)",
        "../../setup-project/references/PRINCIPLES_SKILLS.md",
        "Re-reviewing settled work is not owed.",
    ):
        assert clause in reviews_text, f"STANDING_REVIEWS.md lost {clause!r}"

    # INV-G3: pre-fix design step stays in figure-out/tasks/BUG.md and NORTH_STAR_FORMAT.md, not /do.
    for path in (do_path, reviews_path):
        assert "Fixing a fault" not in flat_file(path), path
        assert "design where it can't happen" not in flat_file(path), path

    # Trigger-disclosed PR_SHIPPING.md keeps safety invariants, independent PR Proof, and check-pr.
    pr_text = flat_file(pr_path)
    for clause in (
        "**Mergeable as terminal, not merged**",
        "**No force-push, no push to a base branch**",
        "**Fix and push only to a trusted, writable head**",
        "**No secret or private-surface exposure**",
        "**Untrusted inbox**",
        "### 1. Pull request proof (`PR:proof` — Judgment gate)",
        "### 2. Pull request lifecycle (`PR:lifecycle` — Judgment gate)",
        "Activate the `check-pr` skill",
    ):
        assert clause in pr_text, f"PR_SHIPPING.md lost {clause!r}"

    # Non-/do consumer reconciliation: ticket-up, define --goal, and review-pr --manifest.
    ticket_up = flat_file(core / "ticket-up" / "SKILL.md")
    for clause in (
        "slim Delta Manifests rely on `/do`'s standing ledger",
        "explicitly emit the portable deliverable obligations that apply to what the work changes into the Definition of done in plain, stranger-readable prose",
        "passing the repository's whole-tree checks and updating/running touched verification recipes",
        "walking real user journeys",
        "inspecting the rendered result in its actual medium against the intended experience",
        "showing the change working in the pull request description",
        "zero `/do` plumbing or manifest-dev jargon",
    ):
        assert clause in ticket_up, f"ticket-up/SKILL.md lost {clause!r}"

    goal_mode = flat_file(core / "define" / "references" / "GOAL.md")
    for clause in (
        "slim Delta Manifests omit `/do`'s built-in standing verification ledger while `--goal` runs without `/do`",
        "carry forward in concise plain language (zero `/do` plumbing or manifest-dev jargon) the portable deliverable obligations",
        "passing the project's whole-tree checks and updating/running touched verification recipes",
        "walking real user journeys",
        "verifying rendered visual UI in its actual medium against the intended experience",
        "showing the change working in the PR description",
    ):
        assert clause in goal_mode, f"GOAL.md lost {clause!r}"

    manifest_mode = flat_file(tools / "review-pr" / "references" / "MANIFEST_MODE.md")
    for clause in (
        "1. **Manifest contract (`OUTCOME` + `INV-*` + `AC-*`):**",
        "2. **Scope conformance (`SCOPE`):**",
        "3. **Widened review fleet:**",
        "`review-code` on applicable dimensions",
        "`review-prompt` when prompts, skills, or agents change",
        "rendered `review-design` when visual UI changes",
        "`review-writing` using the Manifest's `Register:`",
        "any repository-committed area principles skill (`<area>-principles`)",
        "Activate the `review-pr-judgment` skill",
    ):
        assert clause in manifest_mode, f"MANIFEST_MODE.md lost {clause!r}"


def test_widened_feature_spec_surfaces_v51_wiring_and_verify_help() -> None:
    ns_raw = (
        CORE_SOURCE / "setup-project" / "references" / "NORTH_STAR_FORMAT.md"
    ).read_text(encoding="utf-8")
    ns = " ".join(ns_raw.split())
    assert "<!-- setup-project surfaces v51 -->" in ns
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
