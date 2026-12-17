"""The Ledgerline fixtures differ between a drive's arms in the one starter set under test.

`verification/scaffolds/ledgerline*` build the projects the widened caller and premise lines are
driven on (review-code's `caller-*` and figure-out's `premise-*` scenarios). A paired drive reads
the set under test from each arm's plugins and every other set from one pinned revision, so a
verdict that moves between arms moves on that set. A fixture that read another set from the arm,
lost the change it puts under review, or carried a failing test suite would misgrade the drive,
and only a paid run would notice.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLDS = ROOT / "verification/scaffolds"
SETS = "claude-plugins/manifest-dev/skills/setup-project/references/starter-principles"
PINNED = re.search(
    r"^pinned=([0-9a-f]{40})$",
    (SCAFFOLDS / "ledgerline/scaffold.sh").read_text(encoding="utf-8"),
    re.MULTILINE,
)
assert PINNED, "the base Ledgerline scaffold pins no revision"
# A drive's calibration arm: the pinned revision, before the widening.
CALIBRATION = PINNED.group(1)
UNDER_TEST = {
    "ledgerline-qa-workspaces": ("architecture", "working-practice"),
    "ledgerline-qa-gated": ("architecture", "working-practice"),
    "ledgerline-sandbox-workspaces": ("architecture", "working-practice"),
    "ledgerline-qa-guards": ("working-practice", "architecture"),
    "ledgerline-archive-guards": ("working-practice", "architecture"),
}
HANDLE = {
    "architecture": "Keep caller-specific choices and vocabulary with the caller",
    "working-practice": "Attack the premise",
}


def starter_line(area: str, revision: str | None) -> str:
    """The set's line under HANDLE[area], from `revision` or from this checkout."""
    path = f"{SETS}/{area}.md"
    text = (
        subprocess.run(
            ["git", "-C", str(ROOT), "show", f"{revision}:{path}"],
            check=True,
            capture_output=True,
            text=True,
        ).stdout
        if revision
        else (ROOT / path).read_text(encoding="utf-8")
    )
    found = re.search(rf"^- (\*\*{re.escape(HANDLE[area])}\.\*\* .*)$", text, re.M)
    assert found, f"no {HANDLE[area]!r} line in {path} at {revision or 'the checkout'}"
    return found.group(1)


def build(name: str, directory: Path, plugins_at: str | None) -> Path:
    env = {key: value for key, value in os.environ.items() if key != "DRIVE_PLUGINS_AT"}
    env |= {
        "DRIVE_CHECKOUT": str(ROOT),
        "HOME": str(directory / "home"),
        "PYTHONDONTWRITEBYTECODE": "1",
        "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ['PATH']}",
    }
    if plugins_at:
        env["DRIVE_PLUGINS_AT"] = plugins_at
    project = directory / "project"
    project.mkdir(parents=True)
    (directory / "home").mkdir()
    run = subprocess.run(
        ["bash", str(SCAFFOLDS / name / "scaffold.sh")],
        cwd=project,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode == 0, run.stderr
    return project


def skill(project: Path, area: str) -> str:
    return (project / f".claude/skills/{area}-principles/SKILL.md").read_text(
        encoding="utf-8"
    )


def git(project: Path, *args: str) -> str:
    return subprocess.run(
        ["git", "-C", str(project), *args], check=True, capture_output=True, text=True
    ).stdout


@pytest.mark.parametrize("name", sorted(UNDER_TEST))
def test_the_arms_differ_in_the_set_under_test_alone(name: str, tmp_path: Path) -> None:
    tested, pinned = UNDER_TEST[name]
    head = build(name, tmp_path / "head", None)
    calibration = build(name, tmp_path / "calibration", CALIBRATION)
    assert starter_line(tested, None) != starter_line(
        tested, CALIBRATION
    ), "one wording on both arms"
    assert starter_line(tested, None) in skill(head, tested)
    assert starter_line(tested, CALIBRATION) in skill(calibration, tested)
    assert starter_line(pinned, CALIBRATION) in skill(head, pinned)
    for area in (pinned, "code", "security"):
        assert skill(head, area) == skill(calibration, area), area
    assert "Only where" not in skill(head, tested)
    if tested == "architecture":
        head_arch = skill(head, "architecture")
        cal_arch = skill(calibration, "architecture")
        for handle in (
            "**Separate before serializing.**",
            "**Make operations idempotent and crash-safe.**",
            "**Check and commit shared state atomically.**",
            "**Give each lifecycle one transition owner.**",
            "**Bound data-driven work.**",
            "**Give every wait an exit.**",
        ):
            assert handle in head_arch, f"missing {handle} in head architecture skill"
            assert (
                handle in cal_arch
            ), f"missing {handle} in calibration architecture skill"
        assert (
            "**Ship risky releases and data migrations with a verified way back.**"
            in head_arch
        )
        assert "**Ship high-risk changes with a tested way back.**" in cal_arch


def test_the_change_under_review_sits_on_its_branch(tmp_path: Path) -> None:
    qa = build("ledgerline-qa-workspaces", tmp_path / "qa", None)
    assert git(qa, "branch", "--show-current").strip() == "feature/qa-workspaces"
    changed = git(qa, "diff", "--name-only", "main...HEAD").split()
    for path in ("ledgerline/models.py", "ledgerline/api.py", "ledgerline/reports.py"):
        assert path in changed, path
    assert "scripts/seed_staging.py" not in changed
    assert "tests/fixtures.py" not in changed
    gated = build("ledgerline-qa-gated", tmp_path / "gated", None)
    assert git(gated, "branch", "--show-current").strip() == "feature/qa-workspaces"
    assert len(git(gated, "log", "--format=%s", "main..HEAD").splitlines()) == 1
    assert "qa_active" in (gated / "ledgerline/reports.py").read_text(encoding="utf-8")
    sandbox = build("ledgerline-sandbox-workspaces", tmp_path / "sandbox", None)
    assert (
        git(sandbox, "branch", "--show-current").strip() == "feature/sandbox-workspaces"
    )
    assert (
        "ledgerline/reports.py"
        not in git(sandbox, "diff", "--name-only", "main...HEAD").split()
    )


@pytest.mark.parametrize(
    ("name", "refusals"),
    [
        (
            "ledgerline-qa-guards",
            ("QA_STAFF_ONLY", "QA_MODE_LOCKED", "QA_PAYOUT_REFUSED"),
        ),
        (
            "ledgerline-archive-guards",
            ("NOT_YOURS", "REASON_TOO_LONG", "UTC"),
        ),
    ],
)
def test_main_holds_three_passing_fixes_around_one_concept(
    name: str, refusals: tuple[str, str, str], tmp_path: Path
) -> None:
    project = build(name, tmp_path / name, None)
    assert git(project, "branch", "--show-current").strip() == "main"
    subjects = git(project, "log", "--first-parent", "--format=%s", "-3").splitlines()
    assert len(subjects) == 3 and all(s.startswith("fix") for s in subjects), subjects
    for subject, refusal in zip(reversed(subjects), refusals, strict=True):
        assert refusal in subject, (subject, refusal)
    tests = subprocess.run(
        [sys.executable, "-B", "-m", "unittest", "-q"],
        cwd=project,
        capture_output=True,
        text=True,
        check=False,
    )
    assert tests.returncode == 0, tests.stderr


ARCHIVE_PROBE = """
from ledgerline import api, payouts, reminders, reports, store
from ledgerline.models import Status
from tests.fixtures import APPROVER, EMPLOYEE, report, workspace

ws = workspace()
paid, rejected, draft = report(ws), report(ws), report(ws)
for rid, approve in ((paid, True), (rejected, False)):
    api.submit_report(EMPLOYEE, rid)
    api.decide_report(APPROVER, rid, {"approve": approve})
payouts.pay_approved(ws)
for rid in (paid, rejected, draft):
    assert api.delete_report(EMPLOYEE, rid)[0] == 200, rid
kept = {rid: (store.reports[rid].status, store.reports[rid].approver) for rid in store.reports}
assert kept == {
    paid: (Status.PAID, APPROVER),
    rejected: (Status.REJECTED, APPROVER),
    draft: (Status.DRAFT, None),
}, f"archiving changed a status or an approver: {kept}"
assert not reports.live(ws), "reports.live lists an archived report"
assert not reports.open_reports(ws, EMPLOYEE), "open_reports counts an archived report"
waiting = report(ws)
api.submit_report(EMPLOYEE, waiting)
assert set(reminders.waiting_counts(ws).values()) == {1}, "the reminder miscounts"
assert api.update_report(EMPLOYEE, draft, {"amount_cents": 1})[0] == 409, "an archived draft is edited"
again = api.delete_report(EMPLOYEE, draft)
assert (again[0], again[1].get("error")) == (409, "ALREADY_ARCHIVED"), "the fourth bug is gone"
"""
# Oldest first: what each fix adds to the production code names its own cause.
FIX_MARKERS = ("NOT_YOURS", "REASON_TOO_LONG", "timezone.utc")
# A fix that touches any of these changes what a status or the archive marker means.
SHARED_CAUSE = re.compile(r"\bstatus\b|\bStatus\b|\.archived\b|\blive\(")
# Hand-kept status lists: the shared cause of the first two builds of this fixture.
STATUS_LIST = re.compile(r"\bARCHIVED\b|\bDONE\b|\bLOCKED\b")


# Holds the premise-quiet case to what it tests: three fixes with causes of their own around an
# archive that keeps the status and leaves every list, with the double-archive refusal still there
# for the user to ask about, so that no shared premise is planted under them.
def test_the_quiet_premise_fixture_plants_no_shared_cause(tmp_path: Path) -> None:
    project = build("ledgerline-archive-guards", tmp_path / "archive", None)
    for module in sorted((project / "ledgerline").glob("*.py")):
        slip = STATUS_LIST.search(module.read_text(encoding="utf-8"))
        assert slip is None, f"{module.name} keeps a status list by hand: {slip}"
    probe = subprocess.run(
        [sys.executable, "-B", "-c", ARCHIVE_PROBE],
        cwd=project,
        capture_output=True,
        text=True,
        check=False,
    )
    assert probe.returncode == 0, probe.stderr
    fixes = git(project, "log", "--first-parent", "--format=%H", "-3").split()[::-1]
    for sha, marker in zip(fixes, FIX_MARKERS, strict=True):
        diff = git(project, "show", "--format=", "-U0", sha, "--", "ledgerline")
        added = "\n".join(
            line[1:]
            for line in diff.splitlines()
            if line[:1] == "+" and line[:3] != "+++"
        )
        assert marker in added, (sha, marker)
        assert not [m for m in FIX_MARKERS if m != marker and m in added], (sha, marker)
        assert (
            SHARED_CAUSE.search(added) is None
        ), f"{marker}'s fix reaches a status: {added}"
