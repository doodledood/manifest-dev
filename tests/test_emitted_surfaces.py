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
# Holds in part docs/adr/20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40.md.
# Holds in part docs/adr/20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43.md.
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
        f"working-practice+:{wp_path}",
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
    assert (
        "Before presenting a substantive proposal, decision, plan or design where these principles "
        "bear on consequential choices — and before calling design work done — check it against "
        "these principles" in flat(skill)
    )
    wp_skill = render("skill", "Pollbox", "working-practice+", str(lines))
    assert "Use before deciding on or making any change in this project.'" in wp_skill
    assert (
        "Before presenting a substantive proposal, decision, plan or design where these principles "
        "bear on consequential choices — and before calling any change done — check it against "
        "these principles" in flat(wp_skill)
    )
    for rendered in (skill, wp_skill):
        rendered_flat = flat(rendered)
        for clause in (
            "covering one distinct concern with its reason and one clean yield",
            "together with any other loaded principles skills",
            "self-graded",
            "small, local, reversible calls",
        ):
            assert clause in rendered_flat, f"missing v43 clause {clause!r}"


# Holds in part docs/adr/20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32.md.
# Holds in part docs/adr/20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40.md.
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
        f"working-practice+:{wp_path}",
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
    wp_skill = render("skill", "Pollbox", "working-practice+", str(lines), at=revision)
    assert "Before calling any change done," in flat(wp_skill)
    assert "<" not in wp_skill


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
            "and before calling <area> work done —",
            "and before calling <area> <extra> work done —",
        ),
        encoding="utf-8",
    )
    res_extra = run_render("skill", "Pollbox", "design", str(lines), checkout=extra)
    assert res_extra.returncode != 0
    assert "unfilled placeholders remain in the skill shape" in res_extra.stderr

    broken_closing = tmp_path / "broken-closing"
    (broken_closing / refs_rel).mkdir(parents=True)
    (broken_closing / refs_rel / "PRINCIPLES_SKILLS.md").write_text(
        shape_src.replace(
            "and before calling <area> work done —",
            "and before shipping <area> —",
        ),
        encoding="utf-8",
    )
    res_closing = run_render(
        "skill", "Pollbox", "working-practice+", str(lines), checkout=broken_closing
    )
    assert res_closing.returncode != 0
    assert "no closing-check work phrase in the skill shape" in res_closing.stderr


def test_a_plus_marks_the_any_change_area_on_any_name(tmp_path: Path) -> None:
    """The real-size scaffold names its any-change area `delivery+`, not `working-practice`."""
    out = render(
        "context",
        "Moorline",
        "`make test`",
        "assistant-evals:.claude/skills/assistant-evals-principles/SKILL.md",
        "delivery+:.claude/skills/delivery-principles/SKILL.md",
        "working-practice:.claude/skills/working-practice-principles/SKILL.md",
    )
    lines = out.split("\n")
    first = lines.index(
        "- **Assistant-evals work** — load the `assistant-evals-principles` skill "
        "(`.claude/skills/assistant-evals-principles/SKILL.md`) before deciding on, planning, "
        "designing, building or reviewing it."
    )
    assert lines[first + 1 : first + 3] == [
        "- **Any work** — load the `delivery-principles` skill "
        "(`.claude/skills/delivery-principles/SKILL.md`) before deciding on or changing "
        "anything in the project.",
        # Without the mark, a working-practice area is an area like any other.
        "- **Working-practice work** — load the `working-practice-principles` skill "
        "(`.claude/skills/working-practice-principles/SKILL.md`) before deciding on, planning, "
        "designing, building or reviewing it.",
    ]
    skill = render("skill", "Moorline", "delivery+", str(write_lines(tmp_path)))
    assert skill.startswith(
        "---\nname: delivery-principles\ndescription: 'Delivery principles for Moorline: "
        "how its people want any change in this project carried out, and why. "
        "Use before deciding on or making any change in this project.'"
    )
    assert "and before calling any change done —" in skill


def test_a_project_with_no_principles_skill_gets_no_pointer_at_all() -> None:
    out = render("context", "Moorline", "`make test`")
    assert "-principles" not in out
    assert "<" not in out.replace("<!--", "")


def test_an_unknown_revision_fails_naming_it() -> None:
    res = run_render("conventions", at="no-such-revision")
    assert res.returncode != 0
    assert "SURFACES_AT=no-such-revision gives no" in res.stderr
    assert "Traceback" not in res.stderr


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


SET = """# Starter principles: Sample

## Lines

- **Plain line.** A rule — a reason. Yields when it does.
- Only where the project ships a page: **Page line.** A rule — a reason. Holds without a yield.
- Only where the project stores data: **Data line.** A rule — a reason. Holds without a yield.
- Choice — how work is ordered. Default side, unless the team plans in cycles; then the other side.
  - Default side: **Order by demand.** A rule — a reason. Yields when it does.
  - Other side: **Order by cycle.** A rule — a reason. Yields when it does.
- Only where the project ships a page: Choice — who settles a look. Default side, unless a designer owns it; then the other side.
  - Default side: **Show options.** A rule — a reason. Yields when it does.
  - Other side: **Follow the designer.** A rule — a reason. Yields when it does.
"""


def sample_checkout(tmp_path: Path) -> Path:
    sets = (
        tmp_path
        / "claude-plugins/manifest-dev/skills/setup-project/references/starter-principles"
    )
    sets.mkdir(parents=True)
    (sets / "sample.md").write_text(SET, encoding="utf-8")
    return tmp_path


def test_accepted_writes_named_conditions_and_default_sides_alone(
    tmp_path: Path,
) -> None:
    checkout = sample_checkout(tmp_path)
    assert render("accepted", "sample", checkout=checkout) == (
        "- **Plain line.** A rule — a reason. Yields when it does.\n"
        "- **Order by demand.** A rule — a reason. Yields when it does.\n"
    )
    assert render(
        "accepted", "sample", "the project ships a page", checkout=checkout
    ) == (
        "- **Plain line.** A rule — a reason. Yields when it does.\n"
        "- **Page line.** A rule — a reason. Holds without a yield.\n"
        "- **Order by demand.** A rule — a reason. Yields when it does.\n"
        "- **Show options.** A rule — a reason. Yields when it does.\n"
    )


def test_accepted_fails_on_a_condition_the_set_lacks(tmp_path: Path) -> None:
    res = run_render(
        "accepted",
        "sample",
        "the project ships a pager",
        checkout=sample_checkout(tmp_path),
    )
    assert res.returncode == 1
    assert "'the project ships a pager'" in res.stderr
    assert not res.stdout


def test_accepted_fails_on_a_choice_without_its_own_default_side(
    tmp_path: Path,
) -> None:
    checkout = sample_checkout(tmp_path)
    sample = (
        checkout
        / "claude-plugins/manifest-dev/skills/setup-project/references/starter-principles/sample.md"
    )
    sample.write_text(
        SET.replace(
            "  - Default side: **Order by demand.** A rule — a reason. Yields when it does.\n",
            "",
        ),
        encoding="utf-8",
    )
    res = run_render("accepted", "sample", checkout=checkout)
    assert res.returncode == 1
    assert "a choice in the sample starter set has no default side" in res.stderr
    assert not res.stdout


# Holds in part docs/adr/20261217-verification-runs-bridge-perception-gaps-and-clean-up-checks-on-contact-surfaces-v44.md.
def test_harness_context_and_verify_tool_render_from_checkout_and_revision() -> None:
    wp_path = ".claude/skills/working-practice-principles/SKILL.md"
    ns_template = (REFERENCES / "NORTH_STAR_FORMAT.md").read_text(encoding="utf-8")
    current_marker = re.search(r"<!-- setup-project surfaces v\d+ -->", ns_template)
    assert current_marker is not None
    out = render(
        "harness-context",
        "OrbitSim",
        "scripts/verify",
        f"working-practice+:{wp_path}",
    )
    assert current_marker.group(0) in out
    assert "`scripts/verify`:" in out
    assert "`scripts/verify --help`" in out
    assert "model-readable views" in out
    assert "This project verifies its own way" not in out
    assert "<command>" not in out
    assert "<Where the harness setting" not in out

    out_v43 = render(
        "harness-context",
        "OrbitSim",
        "scripts/verify",
        f"working-practice+:{wp_path}",
        at="154a5a1b",
    )
    assert "<!-- setup-project surfaces v43 -->" in out_v43
    assert current_marker.group(0) != "<!-- setup-project surfaces v43 -->"
    assert "model-readable views" not in out_v43
    assert "<command>" not in out_v43

    launcher = render("verify-tool", "verify")
    assert launcher.startswith("#!/")
    tool_current = render("verify-tool", "verify.mts")
    assert "Keeping checks useful:" in tool_current
    tool_v43 = render("verify-tool", "verify.mts", at="154a5a1b")
    assert "Keeping checks useful:" not in tool_v43

    bad_tool = run_render("verify-tool", "other.sh")
    assert bad_tool.returncode == 1
    assert "verify-tool expects 'verify' or 'verify.mts'" in bad_tool.stderr


def test_context_and_harness_context_fail_loudly_on_invalid_input_or_broken_template(
    tmp_path: Path,
) -> None:
    refs_rel = Path("claude-plugins/manifest-dev/skills/setup-project/references")
    ns_src = (REFERENCES / "NORTH_STAR_FORMAT.md").read_text(encoding="utf-8")

    empty_cmd = run_render("harness-context", "OrbitSim", "   ")
    assert empty_cmd.returncode == 1
    assert "non-empty command" in empty_cmd.stderr

    empty_ver = run_render("context", "OrbitSim", "")
    assert empty_ver.returncode == 1
    assert "non-empty verification step" in empty_ver.stderr

    missing_note = tmp_path / "missing-note"
    (missing_note / refs_rel).mkdir(parents=True)
    (missing_note / refs_rel / "NORTH_STAR_FORMAT.md").write_text(
        re.sub(
            r"\s*<Where the harness setting is[\s\S]*?instead:>",
            "",
            ns_src,
            count=1,
        ),
        encoding="utf-8",
    )
    res_note = run_render(
        "harness-context", "OrbitSim", "scripts/verify", checkout=missing_note
    )
    assert res_note.returncode == 1
    assert "no harness verification switch note" in res_note.stderr

    mid_placeholder = tmp_path / "mid-placeholder"
    (mid_placeholder / refs_rel).mkdir(parents=True)
    (mid_placeholder / refs_rel / "NORTH_STAR_FORMAT.md").write_text(
        ns_src.replace(
            "`<command> --help` gives the", "`<command> --help` <Extra> gives the", 1
        ),
        encoding="utf-8",
    )
    res_mid = run_render(
        "harness-context", "OrbitSim", "scripts/verify", checkout=mid_placeholder
    )
    assert res_mid.returncode == 1
    assert "unfilled placeholders remain" in res_mid.stderr


def test_accepted_other_side_selects_named_choice_and_fails_on_unknown(
    tmp_path: Path,
) -> None:
    checkout = sample_checkout(tmp_path)
    assert render(
        "accepted",
        "--other-side",
        "how work is ordered",
        "sample",
        "the project ships a page",
        checkout=checkout,
    ) == (
        "- **Plain line.** A rule — a reason. Yields when it does.\n"
        "- **Page line.** A rule — a reason. Holds without a yield.\n"
        "- **Order by cycle.** A rule — a reason. Yields when it does.\n"
        "- **Show options.** A rule — a reason. Yields when it does.\n"
    )
    bad = run_render(
        "accepted", "--other-side", "no such choice", "sample", checkout=checkout
    )
    assert bad.returncode == 1
    assert "no sample starter choice matches 'no such choice'" in bad.stderr
    assert not bad.stdout

    missing_other = tmp_path / "missing-other"
    sets = (
        missing_other
        / "claude-plugins/manifest-dev/skills/setup-project/references/starter-principles"
    )
    sets.mkdir(parents=True)
    (sets / "sample.md").write_text(
        SET.replace(
            "  - Other side: **Order by cycle.** A rule — a reason. Yields when it does.\n",
            "",
        ),
        encoding="utf-8",
    )
    res_missing = run_render(
        "accepted",
        "--other-side",
        "how work is ordered",
        "sample",
        checkout=missing_other,
    )
    assert res_missing.returncode == 1
    assert "a choice in the sample starter set has no other side" in res_missing.stderr
