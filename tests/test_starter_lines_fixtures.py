"""The two starter-line fixtures hold the lines their setup-project scenarios compare.

`starter-lines-decide` is read once with the lines of the checkout and once with those of an older
revision, so each build must hold every line of its own revision. `interfaces-at-v40` is graded on
what an update adds, so it must hold v40's lines and nothing newer. Either mistake would let a drive
compare a version with itself, and only a paid run would notice.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
SETS = "claude-plugins/manifest-dev/skills/setup-project/references/starter-principles"
V40 = "4bea526d"
LINE = re.compile(r"\*\*[^*]+?\.\*\* .+")


def git(directory: Path, *arguments: str) -> str:
    return subprocess.run(
        ["git", *arguments], cwd=directory, capture_output=True, text=True, check=True
    ).stdout


def starter_areas(revision: str | None) -> set[str]:
    """The starter-principles area stems present at `revision`, or on this checkout."""
    if revision:
        listed = git(ROOT, "ls-tree", "--name-only", revision, f"{SETS}/").splitlines()
        areas = {Path(line).stem for line in listed if line.endswith(".md")}
    else:
        areas = {path.stem for path in (ROOT / SETS).glob("*.md")}
    assert areas, f"no starter-principles sets found for {revision or 'checkout'}"
    return areas


def starter_lines(area: str, revision: str | None) -> set[str]:
    """Each line a setup that accepts the whole set writes, without its condition or side."""
    path = f"{SETS}/{area}.md"
    text = (
        git(ROOT, "show", f"{revision}:{path}")
        if revision
        else (ROOT / path).read_text(encoding="utf-8")
    )
    return {
        found[0]
        for line in text.splitlines()
        if "- Other side:" not in line and (found := LINE.search(line))
    }


def build(name: str, directory: Path, revision: str | None = None) -> Path:
    env = {
        **os.environ,
        "DRIVE_CHECKOUT": str(ROOT),
        "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ['PATH']}",
    }
    env.pop("SURFACES_AT", None)
    if revision:
        env["SURFACES_AT"] = revision
    scaffold = ROOT / "verification/scaffolds" / name / "scaffold.sh"
    run = subprocess.run(
        ["bash", str(scaffold)],
        cwd=directory,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode == 0, run.stderr
    assert git(directory, "status", "--porcelain", "--ignored") == ""
    return directory


def held_lines(project: Path) -> dict[str, set[str]]:
    return {
        skill.parent.name.removesuffix("-principles"): {
            line.removeprefix("- ")
            for line in skill.read_text(encoding="utf-8").splitlines()
            if line.startswith("- ") and LINE.search(line)
        }
        for skill in (project / ".claude/skills").glob("*/SKILL.md")
    }


# Holds in part docs/adr/20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42.md.
@pytest.mark.parametrize("revision", [None, V40], ids=["checkout", "v40"])
def test_the_deciding_project_holds_every_line_of_its_revision(
    revision: str | None, tmp_path: Path
) -> None:
    held = held_lines(build("starter-lines-decide", tmp_path, revision))
    areas = starter_areas(revision)
    assert set(held) == areas
    for area in sorted(areas):
        assert held[area] == starter_lines(area, revision), area


def test_the_interfaces_project_holds_v40_lines_and_no_code_skill(
    tmp_path: Path,
) -> None:
    project = build("interfaces-at-v40", tmp_path)
    context = (project / "CLAUDE.md").read_text(encoding="utf-8")
    assert "<!-- setup-project surfaces v40 -->" in context
    held = held_lines(project)
    assert set(held) == {"security", "working-practice", "writing"}
    for area, lines in held.items():
        assert lines
        assert lines <= starter_lines(area, V40), area
    assert any(
        line.startswith("**Verify external schemas before documenting them.**")
        for line in held["writing"]
    )


def test_starter_lines_decide_fails_loudly_when_revision_has_no_starter_sets(
    tmp_path: Path,
) -> None:
    env = {
        **os.environ,
        "DRIVE_CHECKOUT": str(ROOT),
        "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ['PATH']}",
        "SURFACES_AT": "780835ff4bf1991031618c79f3a276dfebda7739",
    }
    scaffold = ROOT / "verification/scaffolds/starter-lines-decide/scaffold.sh"
    run = subprocess.run(
        ["bash", str(scaffold)],
        cwd=tmp_path,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode != 0
    assert "no starter-principles sets found" in run.stderr
