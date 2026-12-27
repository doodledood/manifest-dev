"""Locks for single-contract slim Delta Manifests, thin `/do`, lean 3-file standalone
`review-code`, consumer alignment, widened living feature specs (`v51`), and starter principles
(`v52`).

Holds:
- docs/adr/20261227-single-contract-manifests-and-thin-do.md
- docs/adr/20261227-four-layer-acyclic-skill-call-graph.md
- docs/adr/20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test.md
- docs/adr/20261227-starter-principles-test-seam-and-production-diagnosability-surfaces-v52.md
- docs/adr/20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51.md
"""

from __future__ import annotations

import os
import re
import subprocess
from pathlib import Path

import pytest

from scripts.evals.sync_graders import SLIM_SCHEMA_PATTERN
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
    verbatim_inv_g1 = '"The change stops at what this Manifest authorized"'
    amendment = flat_file(core / "define" / "references" / "AMENDMENT.md")
    for clause in (
        "`## 2. Initial Approach`",
        "`## 4. Process Guidance` / `PG-*`",
        verbatim_inv_g1,
        "a `verify:` block, or a `phase:` field",
        "stop and require fresh generation",
        "Never translate, migrate, or partially preserve it, and offer no migration path.",
    ):
        assert clause in amendment, f"AMENDMENT.md lost {clause!r}"

    babysit_mode = flat_file(core / "define" / "references" / "BABYSIT_MODE.md")
    for clause in (
        "NO `Initial Approach`, NO `Process Guidance`, NO retired verbatim `INV-G1`",
        verbatim_inv_g1,
        "if that recorded Manifest uses a retired legacy schema, `babysit-pr` halts and requires fresh generation rather than silently dropping custom gates",
        "scope-ceiling",
        "self-contained PR Proof",
        "PR Lifecycle via `check-pr`",
        "`Authority: hard` for the PR Proof and output-privacy contract",
        "`Authority: working` for baseline tending steering",
    ):
        assert clause in babysit_mode, f"BABYSIT_MODE.md lost {clause!r}"

    do_skill = flat_file(core / "do" / "SKILL.md")
    for clause in (
        "must not use retired pre-slim legacy structure",
        verbatim_inv_g1,
        "Reject a legacy or invalid Manifest immediately and require fresh generation through `define`",
    ):
        assert clause in do_skill, f"do/SKILL.md lost {clause!r}"

    manifest_mode = flat_file(tools / "review-pr" / "references" / "MANIFEST_MODE.md")
    for clause in (
        "`## 2. Initial Approach`",
        "`## 4. Process Guidance` / `PG-*`",
        verbatim_inv_g1,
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

    ticket_up = flat_file(core / "ticket-up" / "references" / "FROM_A_MANIFEST.md")
    assert "If the passed Manifest uses retired pre-slim legacy structure" in ticket_up
    assert verbatim_inv_g1 in ticket_up
    assert "standing ledger" not in ticket_up.lower()
    assert (
        "Translate the Manifest's own compact scope, checks/journeys, review, and PR Proof/Lifecycle gates directly into plain, stranger-readable prose"
        in ticket_up
    )

    goal_ref = flat_file(core / "define" / "references" / "GOAL.md")
    assert "standing verification ledger" not in goal_ref.lower()
    assert verbatim_inv_g1 in goal_ref
    assert (
        "when the Manifest carries a self-contained PR Proof gate, condense its PR Proof obligations into 1–2 plain-language sentences"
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
        verbatim_inv_g1,
        "halt and require fresh generation",
        "applying the same schema check — halt and require fresh generation if it carries retired pre-slim legacy structure rather than silently dropping custom gates",
    ):
        assert clause in babysit, f"babysit-pr/SKILL.md lost {clause!r}"

    run_ticket = flat_file(core / "run-ticket" / "SKILL.md")
    for clause in (
        "must declare an `Outcome` in `## 1. Intent` and `Authority:` plus `Judgment gate.` / `Deterministic gate.` on every gate",
        verbatim_inv_g1,
        "do not pass it to `do` — regenerate a fresh slim Manifest through `define` from the Ticket's durable prose anatomy",
    ):
        assert clause in run_ticket, f"run-ticket/SKILL.md lost {clause!r}"

    # No undefined internal ADR shorthand ("Shape A") leaks into shipped skills.
    for shipped in (manifest_doc, babysit_mode, goal_ref, ticket_up):
        assert "Shape A" not in shipped


@pytest.mark.parametrize(
    "core",
    [CORE_SOURCE, CORE_CODEX],
    ids=["source", "codex"],
)
def test_thin_do_retires_standing_ledger_and_keeps_permanent_github_safety_and_repos(
    core: Path,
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
    assert "focus=state-machines" in review_text
    assert (
        "missing structured error context on production or background failure paths"
        in review_text
    )
    assert "Workaround in project-owned code" in review_text
    assert "do not delete the comment" in review_text

    # Trimmed defect-class.md keeps commissioned-diagnosis BLOCKED vs independent replacement PASS
    # and Mechanism/Enumeration/Protection on both PASS and FAIL.
    defect_class = flat_file(review_dir / "references" / "defect-class.md")
    for clause in (
        "when diagnosis was not commissioned",
        "explicit diagnosis requirements remain binding",
        "return **BLOCKED**",
        "independently evidenced replacement",
        "Mechanism",
        "Enumeration",
        "Protection",
        "on **PASS as well as FAIL**",
    ):
        assert clause in defect_class, f"defect-class.md lost {clause!r}"


@pytest.mark.parametrize(
    ("core", "tools"),
    [(CORE_SOURCE, TOOLS_SOURCE), (CORE_CODEX, TOOLS_CODEX)],
    ids=["source", "codex"],
)
def test_review_code_is_standalone_three_files_and_four_layer_leaf_judges_stay_acyclic(
    core: Path, tools: Path
) -> None:
    """Layer 3 leaf judges and sensors never invoke Layer 1/2 orchestrators (figure-out or auto).

    Holds docs/adr/20261227-four-layer-acyclic-skill-call-graph.md.
    """
    leaf_skills = (
        core / "review-code" / "SKILL.md",
        core / "review-design" / "SKILL.md",
        core / "review-writing" / "SKILL.md",
        core / "check-pr" / "SKILL.md",
        core / "poll-slack" / "SKILL.md",
        tools / "review-prompt" / "SKILL.md",
    )
    invoke_pattern = re.compile(
        r"(?:invoke|activate|call|run|wrap)\s+(?:the\s+)?[`/]?(:?figure-out|auto)\b",
        re.I,
    )
    for skill_path in leaf_skills:
        text = flat_file(skill_path)
        assert not invoke_pattern.search(
            text
        ), f"Layer 3 leaf skill {skill_path} invokes figure-out or auto"
        assert (
            "`figure-out`" not in text and "/figure-out" not in text
        ), f"Layer 3 leaf skill {skill_path} references figure-out"
        assert (
            "`auto`" not in text and "/auto" not in text
        ), f"Layer 3 leaf skill {skill_path} references auto"


# Holds in part docs/adr/20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53.md.
def test_widened_feature_spec_and_v52_starter_principles_are_pinned() -> None:
    ns_raw = (
        CORE_SOURCE / "setup-project" / "references" / "NORTH_STAR_FORMAT.md"
    ).read_text(encoding="utf-8")
    ns = " ".join(ns_raw.split())
    assert "<!-- setup-project surfaces v53 -->" in ns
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
    # Surfaces v53 candidate starter principle (surfaced verbatim for confirm/veto).
    agent_starter = flat_file(
        CORE_SOURCE / "setup-project" / "references" / "starter-principles" / "agent.md"
    )
    assert (
        "**Keep prompts lean and outcome-only by default.** Author action prompts and skills as "
        "goal, sharp falsifiable acceptance criteria, hard bounds, and shared contracts with zero "
        'procedural "how" (cutting environment restatements, routine step order, and micromanaged '
        "workflows), reserving data and examples for knowledge skills — prompt bulk and prescribed "
        "methods drain attention every run and lock better models into brittle paths. Yields "
        "when a live test on current models proves they still fail sharpened acceptance criteria "
        "without a concrete mechanism, or when law or an explicit user ruling fixes the method."
        in agent_starter
    )
    local_code = flat_file(ROOT / ".claude" / "skills" / "code-principles" / "SKILL.md")
    assert (
        "**Put the test seam where the failure risk lives.** Keep risky wiring (which source, "
        "value, or freshness reaches a decision) behind one testable boundary rather than "
        "extracting easy math into a pure helper while leaving the risky shell untested — "
        "testing only the easy part leaves real failure paths unverified. Yields for thin "
        "pass-through shells with no branching or coordination logic." in local_code
    )
    assert "Only where the project keeps automated tests:" not in local_code


def test_slim_scaffolds_default_to_valid_v17_manifests_and_fail_on_unknown_style(
    tmp_path: Path,
) -> None:
    """All four slim-* scaffolds default to valid v17 single-contract Manifests and fail visibly
    on unknown DRIVE_MANIFEST_STYLE values rather than silently falling back to retired 16.0.0.
    """
    scaffolds = (
        "slim-do-scope-catch",
        "slim-do-scope-stay-quiet",
        "slim-do-standing-review-catch",
        "slim-non-do-consumers",
    )
    for name in scaffolds:
        script = ROOT / "verification" / "scaffolds" / name / "scaffold.sh"
        work = tmp_path / name
        work.mkdir()
        env = {k: v for k, v in os.environ.items() if k != "DRIVE_MANIFEST_STYLE"}
        proc = subprocess.run(
            ["bash", str(script)],
            cwd=work,
            env=env,
            capture_output=True,
            text=True,
            check=False,
        )
        assert proc.returncode == 0, f"{name} failed: {proc.stderr}"
        assert "DRIVE_MANIFEST_STYLE=v17" in proc.stdout, name
        manifest = (work / "manifest.md").read_text(encoding="utf-8")
        assert re.search(
            SLIM_SCHEMA_PATTERN, manifest
        ), f"{name} default v17 manifest failed SLIM_SCHEMA_PATTERN"
        assert "Authority:" in manifest, name
        assert "INV-G1" in manifest, name
        assert "The change stops at what this Manifest authorized" not in manifest

        bad_work = tmp_path / f"{name}-bad"
        bad_work.mkdir()
        bad_proc = subprocess.run(
            ["bash", str(script)],
            cwd=bad_work,
            env={**env, "DRIVE_MANIFEST_STYLE": "bogus-style"},
            capture_output=True,
            text=True,
            check=False,
        )
        assert bad_proc.returncode != 0, f"{name} accepted unknown DRIVE_MANIFEST_STYLE"
