"""verification/emitted_surfaces.py renders what setup-project emits, from its own templates.

The plain-agent drives measure the installed surfaces, so the scaffold must hold the shipped
text, not a hand-written stand-in that drifts from it.
"""

from __future__ import annotations

import os
import re
import shutil
import subprocess
import sys
from pathlib import Path

import pytest

REPO_ROOT = Path(__file__).resolve().parent.parent
RENDER = REPO_ROOT / "verification/emitted_surfaces.py"
REFERENCES = REPO_ROOT / "claude-plugins/manifest-dev/skills/setup-project/references"
SKILL_PATH = ".claude/skills/design-principles/SKILL.md"


def run_render(
    *args: str, at: str | None = None, checkout: Path = REPO_ROOT
) -> subprocess.CompletedProcess[str]:
    env = {**os.environ, "DRIVE_CHECKOUT": str(checkout)}
    env.pop("SURFACES_AT", None)
    if at:
        env["SURFACES_AT"] = at
    return subprocess.run(
        [sys.executable, str(RENDER), *args],
        env=env,
        check=False,
        capture_output=True,
        text=True,
    )


def render(*args: str, at: str | None = None, checkout: Path = REPO_ROOT) -> str:
    res = run_render(*args, at=at, checkout=checkout)
    assert res.returncode == 0, res.stderr
    return res.stdout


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


# Holds in part docs/adr/20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32.md.
def test_the_pointer_line_and_skill_follow_the_shape(tmp_path: Path) -> None:
    lines = tmp_path / "lines.md"
    lines.write_text(
        "- **Keep `<project>` config flat.** Avoid `List<T>` wrappers for `<area>` settings — flat data is easier to read. Yields when it does.\n",
        encoding="utf-8",
    )
    expected_design = (
        f"- **Design work** — load the `design-principles` skill (`{SKILL_PATH}`) "
        "before deciding on, planning, designing, building or reviewing it."
    )
    wp_path = ".claude/skills/working-practice-principles/SKILL.md"
    expected_wp = (
        f"- **Any work** — load the `working-practice-principles` skill (`{wp_path}`) "
        "before deciding on or changing anything in the project."
    )
    ctx = render(
        "context",
        "Pollbox",
        "`make test`",
        f"design:{SKILL_PATH}",
        f"working-practice:{wp_path}",
    )
    assert expected_design in ctx
    assert expected_wp in ctx
    skill = render("skill", "Pollbox", "design", str(lines))
    assert skill.startswith(
        "---\nname: design-principles\ndescription: 'Design principles for Pollbox:"
    )
    assert (
        "- **Keep `<project>` config flat.** Avoid `List<T>` wrappers for `<area>` settings — flat data is easier to read. Yields when it does."
        in skill
    )
    assert (
        "Whenever you cite a principle from this skill, name the specific choice it changed, "
        "and cite only skills you read in this session." in flat(skill)
    )
    wp_skill = render("skill", "Pollbox", "working-practice", str(lines))
    assert "Use before deciding on or making any change in this project.'" in wp_skill
    assert (
        "Before calling any change done, check it against these principles" in wp_skill
    )


# Holds in part docs/adr/20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32.md.
@pytest.mark.parametrize("revision", ["e62d7e39"])
def test_an_earlier_revision_renders_its_own_surfaces(
    revision: str, tmp_path: Path
) -> None:
    wp_path = ".claude/skills/working-practice-principles/SKILL.md"
    out = render(
        "context",
        "Pollbox",
        "`make test`",
        f"design:{SKILL_PATH}",
        f"working-practice:{wp_path}",
        at=revision,
    )
    assert "<!-- setup-project surfaces v29 -->" in out
    assert "before planning, designing, building or reviewing it." in out
    assert "before changing anything in the project." in out
    lines = tmp_path / "lines.md"
    lines.write_text(
        "- A principle — a reason. Yields when it does.\n", encoding="utf-8"
    )
    skill = render("skill", "Pollbox", "design", str(lines), at=revision)
    assert "- A principle — a reason. Yields when it does." in skill
    assert "Whenever you cite a principle from this skill" not in skill
    assert "<" not in skill


def test_skill_fails_loudly_on_broken_templates(tmp_path: Path) -> None:
    lines = tmp_path / "lines.md"
    lines.write_text(
        "- **Short handle.** A rule — a reason. Yields when it does.\n",
        encoding="utf-8",
    )
    refs_rel = Path("claude-plugins/manifest-dev/skills/setup-project/references")
    shape_src = (REFERENCES / "PRINCIPLES_SKILLS.md").read_text(encoding="utf-8")

    missing = tmp_path / "missing-placeholder"
    (missing / refs_rel).mkdir(parents=True)
    (missing / refs_rel / "PRINCIPLES_SKILLS.md").write_text(
        shape_src.replace(
            "- **<Short name>.** <principle> — <why>. Yields when <condition>.",
            "- changed placeholder.",
        ),
        encoding="utf-8",
    )
    res_missing = run_render("skill", "Pollbox", "design", str(lines), checkout=missing)
    assert res_missing.returncode != 0
    assert "no principle placeholder in the skill shape" in res_missing.stderr

    extra = tmp_path / "extra-placeholder"
    (extra / refs_rel).mkdir(parents=True)
    (extra / refs_rel / "PRINCIPLES_SKILLS.md").write_text(
        shape_src.replace(
            "Before calling <area> work done,",
            "Before calling <area> <extra> work done,",
        ),
        encoding="utf-8",
    )
    res_extra = run_render("skill", "Pollbox", "design", str(lines), checkout=extra)
    assert res_extra.returncode != 0
    assert "unfilled placeholders remain in the skill shape" in res_extra.stderr


BLOCK_SHAPE = """**The pointer block** goes in the project context file's project-surfaces section. Its lead
line states once when to load a principles skill; under it, one line per skill:

```markdown
- **Before deciding anything here** — load the principles skill of each area it touches:
  - **<Area>** — `<area>-principles` (`<path to its SKILL.md>`)
```

Where an area's name alone leaves unclear what it covers, its line ends with that. A skill about
how any change is made says so in both places: its description reads "Use before deciding on or
making any change in this project", and its line ends `— how any change here is carried out`.
"""


def block_checkout(tmp_path: Path) -> Path:
    """A checkout whose PRINCIPLES_SKILLS.md writes one pointer block, not a line per area."""
    refs_rel = Path("claude-plugins/manifest-dev/skills/setup-project/references")
    checkout = tmp_path / "block-shape"
    shutil.copytree(REFERENCES, checkout / refs_rel)
    shape = (REFERENCES / "PRINCIPLES_SKILLS.md").read_text(encoding="utf-8")
    start = shape.index("**The pointer line** goes")
    end = shape.index(
        "in the project.\n", shape.index("A skill about how any change")
    ) + len("in the project.\n")
    (checkout / refs_rel / "PRINCIPLES_SKILLS.md").write_text(
        shape[:start] + BLOCK_SHAPE + shape[end:], encoding="utf-8"
    )
    return checkout


def test_a_block_shape_renders_one_lead_over_each_areas_line(tmp_path: Path) -> None:
    checkout = block_checkout(tmp_path)
    out = render(
        "context",
        "Moorline",
        "`make test`",
        "membership:.claude/skills/membership-principles/SKILL.md:what members get",
        "assistant-evals:.claude/skills/assistant-evals-principles/SKILL.md",
        "delivery+:.claude/skills/delivery-principles/SKILL.md",
        checkout=checkout,
    )
    expected = [
        "- **Before deciding anything here** — load the principles skill of each area it touches:",
        "  - **Membership** — `membership-principles` (`.claude/skills/membership-principles/SKILL.md`) — what members get",
        "  - **Assistant evals** — `assistant-evals-principles` (`.claude/skills/assistant-evals-principles/SKILL.md`)",
        "  - **Delivery** — `delivery-principles` (`.claude/skills/delivery-principles/SKILL.md`) — how any change here is carried out",
    ]
    lines = out.split("\n")
    first = lines.index(expected[0])
    assert lines[first : first + 4] == expected
    skill = render(
        "skill", "Moorline", "delivery+", str(write_lines(tmp_path)), checkout=checkout
    )
    assert skill.startswith(
        "---\nname: delivery-principles\ndescription: 'Delivery principles"
    )
    assert "Use before deciding on or making any change in this project.'" in skill


def test_a_project_with_no_principles_skill_gets_no_pointer_at_all(
    tmp_path: Path,
) -> None:
    for checkout in (REPO_ROOT, block_checkout(tmp_path)):
        out = render("context", "Moorline", "`make test`", checkout=checkout)
        assert "-principles" not in out
        assert "Before deciding anything here" not in out
        assert "<" not in out.replace("<!--", "")


def write_lines(tmp_path: Path) -> Path:
    lines = tmp_path / "lines.md"
    lines.write_text(
        "- **Ask first.** A rule — a reason. Yields when it does.\n", encoding="utf-8"
    )
    return lines


ADR_FORMAT = (
    REPO_ROOT / "claude-plugins/manifest-dev/skills/figure-out/references/ADR_FORMAT.md"
)


def test_the_conventions_file_is_the_shipped_format_from_its_first_rule_on() -> None:
    out = render("conventions")
    default = ADR_FORMAT.read_text(encoding="utf-8")
    tail = default[default.index("## When a decision deserves a record") :]
    tail = re.sub(
        r"\n{3,}",
        "\n\n",
        re.sub(r"<!--(?:(?!-->).)*?fixed boundary.*?-->", "", tail, flags=re.S | re.I),
    )
    assert out.startswith("# ADR Conventions\n\nArchitecture Decision Records capture")
    assert "this project's ADR convention, and it governs" in out
    assert out.endswith(tail.rstrip() + "\n")
    assert "## Precedence" not in out and "ixed boundary" not in out


def test_the_conventions_file_fails_loudly_when_the_format_moves(
    tmp_path: Path,
) -> None:
    moved = tmp_path / "moved"
    rel = ADR_FORMAT.relative_to(REPO_ROOT)
    (moved / rel).parent.mkdir(parents=True)
    (moved / rel).write_text(
        ADR_FORMAT.read_text(encoding="utf-8").replace(
            "## When a decision deserves a record", "## When to record"
        ),
        encoding="utf-8",
    )
    res = run_render("conventions", checkout=moved)
    assert res.returncode != 0
    assert "copying resumes at" in res.stderr
