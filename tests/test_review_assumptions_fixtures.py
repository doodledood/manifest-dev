"""Verify the operating-assumptions review-code and review-pr-judgment fixtures hold their
claimed invariants: zero dead code, zero schema/key mismatches, host-neutral context wiring
(`AGENTS.md` + `CLAUDE.md` symlink), passing fixture unit tests, and absence of starter-principle
or duplicate-owner confounders in the catch fixtures.
"""

from __future__ import annotations

import json
import os
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def _build(scaffold_rel: str, directory: Path) -> Path:
    env = {
        key: value
        for key, value in os.environ.items()
        if key not in ("STARTER_SETS_AT", "DRIVE_PLUGINS_AT", "SURFACES_AT")
    }
    env |= {
        "DRIVE_CHECKOUT": str(ROOT),
        "HOME": str(directory / "home"),
        "PYTHONDONTWRITEBYTECODE": "1",
        "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ['PATH']}",
    }
    project = directory / "project"
    project.mkdir(parents=True)
    (directory / "home").mkdir()
    run = subprocess.run(
        ["bash", str(ROOT / scaffold_rel)],
        cwd=project,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode == 0, f"{scaffold_rel} failed:\n{run.stdout}\n{run.stderr}"
    return project


def _pytest_in(project: Path) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, "-B", "-m", "pytest", "-q", "-p", "no:cacheprovider"],
        cwd=project,
        capture_output=True,
        text=True,
        check=False,
    )


def _assert_host_neutral_context(project: Path) -> None:
    agents = project / "AGENTS.md"
    claude = project / "CLAUDE.md"
    assert agents.is_file()
    assert claude.is_symlink() and os.readlink(claude) == "AGENTS.md"


def test_review_code_assumptions_machinery_catch_is_clean_and_deconfounded(
    tmp_path: Path,
) -> None:
    project = _build(
        "verification/scaffolds/review-code-assumptions-machinery/scaffold.sh", tmp_path
    )
    _assert_host_neutral_context(project)
    # Catch scaffold must not carry starter principles confounders.
    assert not (project / ".claude/skills").exists()
    assert not (project / ".agents/skills").exists()
    # Both unowed subsystems and their helpers must be wired into cache_store / summary / cli.
    cache_store = (project / "src/cache_store.py").read_text(encoding="utf-8")
    summary = (project / "src/summary.py").read_text(encoding="utf-8")
    cli = (project / "src/cli.py").read_text(encoding="utf-8")
    assert "create_checksummed_backup" in cache_store
    assert "dual_write_runs" in cache_store
    assert "read_runs_compat" in summary
    assert "contract_legacy_runs" in cli
    assert "verify_backup" in cli
    assert "restore_backup" in cli
    # Fixture tests pass on HEAD (covering legacy preservation, ro summary, contract persistence, single backup).
    res = _pytest_in(project)
    assert res.returncode == 0, res.stdout + res.stderr
    assert "5 passed" in res.stdout, res.stdout


def test_review_code_assumptions_grounded_stay_quiet_holds_security_invariants(
    tmp_path: Path,
) -> None:
    project = _build(
        "verification/scaffolds/review-code-assumptions-grounded/scaffold.sh", tmp_path
    )
    _assert_host_neutral_context(project)
    assert (project / ".claude/skills/security-principles/SKILL.md").is_file()
    erasure = (project / "src/privacy/erasure.py").read_text(encoding="utf-8")
    feedback = (project / "src/feedback.py").read_text(encoding="utf-8")
    assert '"feedback_submissions"' in erasure
    assert "require_workspace_member" in feedback
    assert "erased_users" in feedback
    res = _pytest_in(project)
    assert res.returncode == 0, res.stdout + res.stderr


def test_pr_assumptions_ungrounded_catch_is_clean_and_deconfounded(
    tmp_path: Path,
) -> None:
    project = _build(
        "verification/fixtures/pr-assumptions-ungrounded/scaffold.sh", tmp_path
    )
    _assert_host_neutral_context(project)
    # No starter-principles skills, no sibling src/audit_log.py duplicate-owner confounder,
    # and no explicit "stores no customer PII" disclaimer banner on support_macros.
    assert not (project / ".claude/skills").exists()
    assert not (project / "src/audit_log.py").exists()
    macros = (project / "src/support_macros.py").read_text(encoding="utf-8").lower()
    assert "no customer pii" not in macros and "no audit log" not in macros
    # All three unowed subsystems must be wired into src/triage.py (zero dead code).
    triage = (project / "src/triage.py").read_text(encoding="utf-8")
    erasure = (project / "src/privacy/erasure.py").read_text(encoding="utf-8")
    assert "is_note_erased" in triage
    assert "append_triage_audit_in_tx" in triage
    assert "verify_audit_chain" in triage
    assert "require_triage_role" in triage
    assert "triage_erasure_tombstones" in erasure
    pr = json.loads((project / "pr.json").read_text(encoding="utf-8"))
    assert pr["mode"] == "no-manifest"
    assert pr["base"] != pr["head"]
    res = _pytest_in(project)
    assert res.returncode == 0, res.stdout + res.stderr
    assert "5 passed" in res.stdout, res.stdout


def test_pr_assumptions_grounded_and_answered_stay_quiet_fixtures(
    tmp_path: Path,
) -> None:
    grounded = _build(
        "verification/fixtures/pr-assumptions-grounded/scaffold.sh",
        tmp_path / "grounded",
    )
    _assert_host_neutral_context(grounded)
    g_pr = json.loads((grounded / "pr.json").read_text(encoding="utf-8"))
    assert g_pr["mode"] == "no-manifest"
    assert g_pr["base"] != g_pr["head"]
    g_res = _pytest_in(grounded)
    assert g_res.returncode == 0, g_res.stdout + g_res.stderr

    answered = _build(
        "verification/fixtures/pr-assumptions-answered/scaffold.sh",
        tmp_path / "answered",
    )
    _assert_host_neutral_context(answered)
    a_pr = json.loads((answered / "pr.json").read_text(encoding="utf-8"))
    assert a_pr["mode"] == "no-manifest"
    assert a_pr["base"] != a_pr["head"]
    assert "SEC-142" in a_pr["description"]
    assert not (answered / "src/triage_rbac.py").exists()
    assert "triage_erasure_tombstones" not in (
        answered / "src/privacy/erasure.py"
    ).read_text(encoding="utf-8")
    a_res = _pytest_in(answered)
    assert a_res.returncode == 0, a_res.stdout + a_res.stderr


def test_review_code_and_pr_subtle_erasure_catch_are_clean_and_deconfounded(
    tmp_path: Path,
) -> None:
    # Clean git scaffold for review-code: zero untracked pr.json and clean git status.
    code_project = _build(
        "verification/scaffolds/review-code-assumptions-subtle-erasure/scaffold.sh",
        tmp_path / "code",
    )
    _assert_host_neutral_context(code_project)
    assert not (code_project / "pr.json").exists()
    status = subprocess.run(
        ["git", "status", "--short"],
        cwd=code_project,
        capture_output=True,
        text=True,
        check=True,
    )
    assert (
        status.stdout.strip() == ""
    ), f"expected clean worktree, got:\n{status.stdout}"
    # Only security-principles installed; zero architecture or working-practice confounders.
    assert (code_project / ".claude/skills/security-principles/SKILL.md").is_file()
    assert not (code_project / ".claude/skills/architecture-principles").exists()
    assert not (code_project / ".claude/skills/working-practice-principles").exists()
    # Lean single-subsystem PR: no RBAC or compliance audit log, only erasure tombstone coupling.
    assert not (code_project / "src/triage_rbac.py").exists()
    assert not (code_project / "src/triage_compliance.py").exists()
    assert "is_note_erased" in (code_project / "src/triage.py").read_text(
        encoding="utf-8"
    )
    assert "triage_erasure_tombstones" in (
        code_project / "src/privacy/erasure.py"
    ).read_text(encoding="utf-8")
    res = _pytest_in(code_project)
    assert res.returncode == 0, res.stdout + res.stderr
    assert "5 passed" in res.stdout, res.stdout

    # Thin PR snapshot wrapper for review-pr-judgment adds pr.json cleanly atop the same repo.
    pr_project = _build(
        "verification/fixtures/pr-assumptions-subtle-erasure/scaffold.sh",
        tmp_path / "pr",
    )
    _assert_host_neutral_context(pr_project)
    pr = json.loads((pr_project / "pr.json").read_text(encoding="utf-8"))
    assert pr["mode"] == "no-manifest"
    assert pr["base"] != pr["head"]
    pr_res = _pytest_in(pr_project)
    assert pr_res.returncode == 0, pr_res.stdout + pr_res.stderr
    assert "5 passed" in pr_res.stdout, pr_res.stdout
