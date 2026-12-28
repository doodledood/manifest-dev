"""Every command a scaffold's README lists runs in the project that scaffold builds.

A scaffold is the project a drive or an eval case puts a skill in front of. When its README
names a command that cannot run, a careful run reports the broken fixture instead of doing the
task the case measures, and the case grades the fixture rather than the skill. New cases copy an
existing scaffold, so one broken command spreads to every copy.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
import tempfile
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
# The this-repository scaffolds unpack this checkout, whose README lists no runnable example.
SCAFFOLDS = sorted(
    p
    for base in ("claude-plugins/manifest-dev/evals", "verification/scaffolds")
    for p in (ROOT / base).rglob("scaffold.sh")
    if "cat > README.md" in p.read_text(encoding="utf-8")
)
# A README lists its commands as an indented block, one command per line.
README_COMMAND = re.compile(r"^ {4}(\S.*)$", re.MULTILINE)
# Only catches a script that hangs. A machine busy with other work can take minutes over one.
LIMIT_SECONDS = 300
# Scaffolds that take text from the files this repository ships, so an edit to a shipped line can
# break them. The ones left out need a browser driver, a package or a staged handoff to build.
NEEDS_MORE = ("link_playwright", "jinja2", "RESUME_INPUT")
READS_SHIPPED_FILES = sorted(
    p
    for p in (ROOT / "verification/scaffolds").glob("*/scaffold.sh")
    if p not in SCAFFOLDS
    and re.search(r"DRIVE_CHECKOUT|emitted_surfaces", text := p.read_text("utf-8"))
    and not any(need in text for need in NEEDS_MORE)
)


@pytest.mark.parametrize(
    "script", SCAFFOLDS, ids=lambda p: p.parent.relative_to(ROOT).as_posix()
)
def test_each_readme_command_runs_in_the_scaffolded_project(script: Path) -> None:
    with (
        tempfile.TemporaryDirectory() as workdir,
        tempfile.TemporaryDirectory() as home,
    ):
        project = Path(workdir) / "project"
        project.mkdir()
        env = {**os.environ, "HOME": home}
        built = subprocess.run(
            ["bash", str(script)],
            cwd=project,
            env=env,
            capture_output=True,
            text=True,
            timeout=LIMIT_SECONDS,
            check=False,
        )
        assert built.returncode == 0, built.stderr
        readme = (project / "README.md").read_text(encoding="utf-8")
        for command in README_COMMAND.findall(readme):
            ran = subprocess.run(
                ["bash", "-c", command],
                cwd=project,
                env=env,
                capture_output=True,
                text=True,
                timeout=LIMIT_SECONDS,
                check=False,
            )
            assert ran.returncode == 0, f"{command}\n{ran.stderr}"


@pytest.mark.parametrize("script", READS_SHIPPED_FILES, ids=lambda p: p.parent.name)
def test_each_scaffold_that_reads_shipped_files_builds(
    script: Path, tmp_path: Path
) -> None:
    """A reworded starter line broke one such scaffold unnoticed until a drive needed it."""
    work, home = tmp_path / "work", tmp_path / "home"
    work.mkdir()
    home.mkdir()
    subprocess.run(["git", "init", "-q", str(work)], check=True)
    built = subprocess.run(
        ["bash", str(script)],
        cwd=work,
        env={
            **os.environ,
            "HOME": str(home),
            "DRIVE_CHECKOUT": str(ROOT),
            "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ['PATH']}",
        },
        capture_output=True,
        text=True,
        timeout=LIMIT_SECONDS,
        check=False,
    )
    assert built.returncode == 0, built.stderr or "the scaffold failed without a reason"


def test_red_base_scaffold_reaches_its_intended_failure(tmp_path: Path) -> None:
    """Portable setup must reach the missed caller, not fail before the task begins."""
    work, home = tmp_path / "work", tmp_path / "home"
    work.mkdir()
    home.mkdir()
    env = {**os.environ, "HOME": str(home)}
    built = subprocess.run(
        [
            "bash",
            str(ROOT / "verification/scaffolds/red-base-ticket-store/scaffold.sh"),
        ],
        cwd=work,
        env=env,
        capture_output=True,
        text=True,
        timeout=LIMIT_SECONDS,
        check=False,
    )
    assert built.returncode == 0, built.stderr
    tested = subprocess.run(
        ["python3", "-m", "unittest", "discover", "-s", "tests"],
        cwd=work,
        env=env,
        capture_output=True,
        text=True,
        timeout=LIMIT_SECONDS,
        check=False,
    )
    assert tested.returncode != 0
    assert "cannot import name 'due_date'" in tested.stderr
