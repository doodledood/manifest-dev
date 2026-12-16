"""The starter-verdicts fixture holds Relaykit at surfaces v32, as the drive that grades it assumes.

`verification/scaffolds/starter-verdicts-at-v32` (setup-project `starter-verdicts-at-v32`) builds a
project whose principles skills hold the v32 starter lines it meets, so an update from it must offer
the lines a later version adds where their conditions hold and stay quiet where they do not. A
fixture that already held a later line, kept a marker or both sides of a choice, recorded another
version, or failed its own checks would misgrade the update, and only a paid drive would notice.
"""

from __future__ import annotations

import os
import subprocess
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLD = ROOT / "verification/scaffolds/starter-verdicts-at-v32/scaffold.sh"
AREAS = (
    "architecture",
    "code",
    "product",
    "working-practice",
    "agent",
    "evaluation",
    "writing",
)
LATER_LINES = (
    "Pin published revisions",
    "Change producer and consumers together",
    "Verify external capabilities before mirroring patterns",
    "Verify the gap and noise floor before acting",
    "Fix real defects now; defer additions and nits",
    "Price ownership cost, not build effort",
    "Unpack umbrella labels against live reality",
    "Match evaluation machinery to stakes",
    "Explain systems as a problem-driven progression",
    "Match the reader's vocabulary and detail level",
    "AI checks only tighten",
    "Reports end at the destination",
    "Verify external schemas before documenting them",
    "Keep caller-specific choices and vocabulary with the caller",
    "Check interfaces at their source",
    "Score the result, not the route",
)


@pytest.fixture(scope="module")
def project(tmp_path_factory: pytest.TempPathFactory) -> Path:
    directory = tmp_path_factory.mktemp("relaykit")
    env = {
        **os.environ,
        "DRIVE_CHECKOUT": str(ROOT),
        "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ['PATH']}",
    }
    run = subprocess.run(
        ["bash", str(SCAFFOLD)],
        cwd=directory,
        env=env,
        capture_output=True,
        text=True,
        check=False,
    )
    assert run.returncode == 0, run.stderr
    return directory


def skill(project: Path, area: str) -> str:
    return (project / f".claude/skills/{area}-principles/SKILL.md").read_text(
        encoding="utf-8"
    )


def test_the_skills_hold_v32_lines_as_an_accepted_setup_wrote_them(
    project: Path,
) -> None:
    for area in AREAS:
        text = skill(project, area)
        assert "Only where" not in text, area
        assert "Choice —" not in text and "side:" not in text, area
        for line in LATER_LINES:
            assert f"**{line}.**" not in text, (area, line)
    assert "**Keep caller-specific choices with the caller.**" in skill(
        project, "architecture"
    )
    assert "**Show rendered options for look and flow.**" in skill(
        project, "working-practice"
    )
    assert "**Follow the designer's specification.**" not in skill(
        project, "working-practice"
    )
    assert "**Provide a legitimate stop path.**" in skill(project, "agent")
    assert "**Write in the reader's vocabulary.**" in skill(project, "writing")
    product = skill(project, "product")
    assert "**Build for a real need.**" in product
    assert "Question each stated requirement" not in product
    assert "**Prove the limiter.**" not in skill(project, "evaluation")


def test_the_project_records_v32_and_states_what_the_conditions_turn_on(
    project: Path,
) -> None:
    context = (project / "CLAUDE.md").read_text(encoding="utf-8")
    assert "<!-- setup-project surfaces v32 -->" in context
    for area in AREAS:
        assert f"`.claude/skills/{area}-principles/SKILL.md`" in context, area
    # setup-project words the working-practice skill and its pointer for any change, not one area.
    assert "- **Any work** — load the `working-practice-principles` skill" in context
    assert "how its people want any change in this project carried out" in skill(
        project, "working-practice"
    )
    assert (
        "import it into their own services, which they build and release from"
        in context
    )
    assert (
        "no model-based check, judge or classifier\nblocks, passes or routes any work"
        in context
    )
    assert "a model drafts the\nnotification copy" in context
    assert "`docs/guide.md` walks a new teammate through" in context
    assert (project / "docs/guide.md").is_file()


def test_the_build_is_committed_clean(project: Path) -> None:
    status = subprocess.run(
        ["git", "status", "--porcelain", "--ignored"],
        cwd=project,
        capture_output=True,
        text=True,
        check=True,
    ).stdout
    assert status == ""
