"""The two starter-line fixtures hold the projects their setup-project scenarios grade.

`starter-lines-decide` is read against every starter line, so its project must hold them all.
`interfaces-at-v40` is graded on one merged line reaching a project with no code skill, so it must
record v40, hold the line the merge retires, and hold nothing newer. A fixture that broke either
would misgrade the drive, and only a paid run would notice.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLDS = ROOT / "verification/scaffolds"
STARTERS = (
    ROOT
    / "claude-plugins/manifest-dev/skills/setup-project/references/starter-principles"
)
HANDLE = re.compile(r"\*\*([^*]+?\.)\*\*")


def build(name: str, directory: Path) -> Path:
    env = {
        **os.environ,
        "DRIVE_CHECKOUT": str(ROOT),
        "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ['PATH']}",
    }
    env.pop("SURFACES_AT", None)
    run = subprocess.run(
        ["bash", str(SCAFFOLDS / name / "scaffold.sh")],
        cwd=directory,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode == 0, run.stderr
    status = subprocess.run(
        ["git", "status", "--porcelain", "--ignored"],
        cwd=directory,
        capture_output=True,
        text=True,
        check=True,
    ).stdout
    assert status == ""
    return directory


def skill(project: Path, area: str) -> str:
    return (project / f".claude/skills/{area}-principles/SKILL.md").read_text(
        encoding="utf-8"
    )


def test_the_deciding_project_holds_every_starter_line(tmp_path: Path) -> None:
    project = build("starter-lines-decide", tmp_path)
    areas = sorted(path.stem for path in STARTERS.glob("*.md"))
    assert areas
    for area in areas:
        text = skill(project, area)
        offered = [
            line
            for line in (STARTERS / f"{area}.md")
            .read_text(encoding="utf-8")
            .splitlines()
            if line.lstrip().startswith("- ") and "- Other side:" not in line
        ]
        handles = [found[1] for line in offered if (found := HANDLE.search(line))]
        assert handles, area
        for handle in handles:
            assert f"**{handle}**" in text, (area, handle)
        assert "Only where" not in text, area


def test_the_interfaces_project_is_a_v40_one_without_a_code_skill(
    tmp_path: Path,
) -> None:
    project = build("interfaces-at-v40", tmp_path)
    context = (project / "CLAUDE.md").read_text(encoding="utf-8")
    assert "<!-- setup-project surfaces v40 -->" in context
    held = sorted(path.name for path in (project / ".claude/skills").iterdir())
    assert held == [
        "security-principles",
        "working-practice-principles",
        "writing-principles",
    ]
    assert "**Verify external schemas before documenting them.**" in skill(
        project, "writing"
    )
    for area, later in (
        ("writing", "Check interfaces at their source"),
        ("security", "Limit what a model can do with untrusted content"),
        ("security", "Vet what runs with your access"),
    ):
        assert later not in skill(project, area), later
    assert "can look up that customer's bookings and open links" in " ".join(
        context.split()
    )
