"""verification/emitted_surfaces.py renders what setup-project emits, from its own templates.

The plain-agent drives measure the installed surfaces, so the scaffold must hold the shipped
text, not a hand-written stand-in that drifts from it.
"""

from __future__ import annotations

import os
import re
import subprocess
import sys
from pathlib import Path

import pytest

REPO_ROOT = Path(__file__).resolve().parent.parent
RENDER = REPO_ROOT / "verification/emitted_surfaces.py"
REFERENCES = REPO_ROOT / "claude-plugins/manifest-dev/skills/setup-project/references"
SKILL_PATH = ".claude/skills/design-principles/SKILL.md"


def render(*args: str, at: str | None = None) -> str:
    env = {**os.environ, "DRIVE_CHECKOUT": str(REPO_ROOT)}
    env.pop("SURFACES_AT", None)
    if at:
        env["SURFACES_AT"] = at
    return subprocess.run(
        [sys.executable, str(RENDER), *args],
        env=env,
        check=True,
        capture_output=True,
        text=True,
    ).stdout


def flat(text: str) -> str:
    return " ".join(text.split())


def test_the_context_section_is_the_templates_own_text() -> None:
    out = render("context", "Pollbox", "`make test`", f"design:{SKILL_PATH}")
    template = (REFERENCES / "NORTH_STAR_FORMAT.md").read_text(encoding="utf-8")
    section = re.search(r"```markdown\n(## Project surfaces.*?)\n```", template, re.S)
    assert section
    # Every paragraph of the template that holds no instruction to the writer appears verbatim.
    for block in section.group(1).split("\n- "):
        if "<" not in block:
            assert flat(block) in flat(out), block[:60]
    assert "`make test`" in out
    assert not re.search(r"^<[A-Z]|<command>|Scoped instructions", out, re.M)


def test_the_pointer_line_and_skill_follow_the_shape(tmp_path: Path) -> None:
    lines = tmp_path / "lines.md"
    lines.write_text(
        "- A principle — a reason. Yields when it does.\n", encoding="utf-8"
    )
    shape = (REFERENCES / "PRINCIPLES_SKILLS.md").read_text(encoding="utf-8")
    pointer = re.search(r"^`(- \*\*<Area> work\*\*.*)`$", shape, re.M)
    assert pointer
    expected = (
        pointer.group(1)
        .replace("\\`", "`")
        .replace("<Area>", "Design")
        .replace("<area>", "design")
        .replace("<path to its SKILL.md>", SKILL_PATH)
    )
    assert expected in render(
        "context", "Pollbox", "`make test`", f"design:{SKILL_PATH}"
    )
    skill = render("skill", "Pollbox", "design", str(lines))
    assert skill.startswith(
        "---\nname: design-principles\ndescription: 'Design principles for Pollbox:"
    )
    assert "- A principle — a reason. Yields when it does." in skill
    assert "<" not in skill


@pytest.mark.parametrize("revision", ["e62d7e39"])
def test_an_earlier_revision_renders_its_own_surfaces(revision: str) -> None:
    out = render(
        "context", "Pollbox", "`make test`", f"design:{SKILL_PATH}", at=revision
    )
    assert "<!-- setup-project surfaces v29 -->" in out
    assert "before planning, designing, building or reviewing it." in out
