"""Regression fixtures for bounded HTML design triage.

Render checks use a linked Playwright package. DESIGN_CHECK_NODE_DIR can
still name a project with its own installation. DESIGN_CHECK_TEST_SCRIPT
permits running these same fixtures against a baseline.
"""

import os
from pathlib import Path

import pytest

from tests.render import DESIGN_CHECK, design_check, playwright_dir


def run_check(
    tmp_path: Path,
    css: str,
    body: str,
    step_seconds: int | None = None,
    *,
    source_only: bool = False,
) -> str:
    modules = tmp_path / "node_modules"
    if source_only:
        # Block resolution from ancestor node_modules, even inside a checkout.
        for name in ("playwright", "playwright-core"):
            (modules / name).mkdir(parents=True)
            (modules / name / "package.json").write_text('{"exports": {}}')
    elif not modules.exists():
        # Let callers of the original design-check regression suite point at
        # a project with its own node_modules.
        directory = os.environ.get("DESIGN_CHECK_NODE_DIR")
        module = playwright_dir(Path(directory) if directory else None)
        modules.mkdir()
        (modules / "playwright").symlink_to(module, target_is_directory=True)
    artifact = tmp_path / "artifact with spaces.html"
    artifact.write_text(
        '<!doctype html><html lang="en"><head><title>Probe</title>'
        "<style>body{background:white;color:black}"
        + css
        + "</style></head><body>"
        + body
        + "</body></html>"
    )
    return design_check(
        tmp_path,
        artifact,
        script=Path(os.environ.get("DESIGN_CHECK_TEST_SCRIPT", DESIGN_CHECK)),
        step_seconds=step_seconds,
        source_only=source_only,
    )


# Holds the decision in docs/adr/20260905-design-obligations-follow-the-medium-and-task.md.
@pytest.mark.parametrize(
    ("css", "body"),
    [
        ("", "<button>Save</button>"),
        (
            "*:focus{outline:none}.absent:focus-visible{color:black}",
            "<button>Save</button>",
        ),
        (
            "p{animation:spin 1s infinite}@keyframes spin{to{transform:rotate(1turn)}}"
            "@media(prefers-reduced-motion:reduce){.absent{color:red}}",
            "<p>Animated</p>",
        ),
    ],
)
def test_source_syntax_never_certifies_focus_or_motion(
    tmp_path: Path, css: str, body: str
) -> None:
    output = run_check(tmp_path, css, body, source_only=True)
    assert "OK       focus-visible" not in output
    assert "OK       reduced-motion" not in output
    assert "FINDING  focus-visible" not in output
    assert "NOTE" in output


# Holds the decision in docs/adr/20260905-design-obligations-follow-the-medium-and-task.md.
@pytest.mark.parametrize(
    ("css", "body", "reason"),
    [
        ("p{color:rgba(0,0,0,.1)}", "<p>Text</p>", "foreground"),
        (
            "body{background:black;color:white}p{background:rgba(255,255,255,.05)}",
            "<p>Text</p>",
            "background requires compositing",
        ),
        ("main{opacity:.1}", "<main><p>Text</p></main>", "opacity"),
        ("p{color:oklch(95% 0 0)}", "<p>Text</p>", "foreground"),
        (
            "p{background-image:linear-gradient(white,white);color:#eee}",
            "<p>Text</p>",
            "background image",
        ),
        (
            "",
            '<svg width="200" height="100"><text x="10" y="40" fill="white">Text</text></svg>',
            "non-HTML text paint",
        ),
    ],
)
@pytest.mark.browser
def test_unhandled_paint_is_counted_as_skipped(
    tmp_path: Path, css: str, body: str, reason: str
) -> None:
    output = run_check(tmp_path, css, body)
    assert "0 measured, 0 below threshold, 1 skipped" in output
    assert "SKIPPED  contrast:" in output
    assert reason in output
    assert "OK       contrast" not in output


# Holds the decision in docs/adr/20260905-design-obligations-follow-the-medium-and-task.md.
@pytest.mark.browser
def test_mixed_coverage_keeps_measured_and_skipped_separate(tmp_path: Path) -> None:
    output = run_check(
        tmp_path,
        ".faint{color:rgba(0,0,0,.1)}",
        '<p>Readable</p><p class="faint">Faint</p>',
    )
    assert "1 measured, 0 below threshold, 1 skipped" in output
    assert "SKIPPED  contrast:" in output


@pytest.mark.browser
def test_contrast_threshold_is_not_rounded_up(tmp_path: Path) -> None:
    output = run_check(tmp_path, "p{color:rgb(112,120,125)}", "<p>Text</p>")
    assert "4.4952:1 (< 4.5:1)" in output
    assert "1 measured, 1 below threshold, 0 skipped" in output


@pytest.mark.browser
def test_opaque_readable_text_is_actually_measured(tmp_path: Path) -> None:
    output = run_check(tmp_path, "", "<p>Readable</p>")
    assert "1 measured, 0 below threshold, 0 skipped" in output


# Holds the decision in docs/adr/20260905-design-obligations-follow-the-medium-and-task.md.
@pytest.mark.browser
def test_modern_background_is_unknown_not_transparent(tmp_path: Path) -> None:
    output = run_check(tmp_path, "body{background:oklch(100% 0 0)}", "<p>Text</p>")
    assert "unsupported color syntax" in output
    assert "transparent on both" not in output


# Holds the decision in docs/adr/20260902-design-chooses-an-encoding-per-claim-figures-are-information-not-decoration.md
# and the retirement of its fixed encoding line in
# docs/adr/20260915-design-keeps-experience-goals-and-conditional-constraints.md.
def test_figure_note_does_not_require_retired_task_model_field(
    tmp_path: Path,
) -> None:
    output = run_check(
        tmp_path,
        "",
        "<ol><li>Read</li><li>Compare</li><li>Choose</li></ol>"
        + "<p>"
        + "Context " * 400
        + "</p>",
        source_only=True,
    )
    assert "NOTE     figures: none on a " in output
    assert "encoding line" not in output


def test_class_themes_do_not_require_a_media_query(tmp_path: Path) -> None:
    output = run_check(
        tmp_path,
        ".dark{background:black;color:white}",
        "<button onclick=\"document.body.classList.toggle('dark')\">Theme</button>",
        source_only=True,
    )
    assert "a defect if both themes are claimed" not in output


# Holds the decision in docs/adr/20260905-design-obligations-follow-the-medium-and-task.md.
@pytest.mark.browser
def test_targets_are_candidates_and_include_checkboxes(tmp_path: Path) -> None:
    output = run_check(
        tmp_path,
        "input{appearance:none;width:8px;height:8px;background:black;margin:0}",
        '<input type="checkbox" aria-label="One"><input type="checkbox" aria-label="Two">'
        '<p>Read <a href="#">this</a>.</p>',
    )
    assert "target candidate@320: <input>" in output
    assert (
        "review spacing, equivalent, inline, user-agent and essential exceptions"
        in output
    )
    assert "FINDING  touch target" not in output
    assert "OK       touch targets" not in output


@pytest.mark.browser
def test_320px_overflow_is_not_hidden_by_390px_success(tmp_path: Path) -> None:
    output = run_check(tmp_path, "main{width:350px}", "<main>Text</main>")
    assert "NOTE     overflow@320:" in output
    assert "OK       overflow@390:" in output


RENDER_CHECKS = [
    "body background",
    "contrast@1440",
    "overflow@320",
    "targets@320",
    "overflow@390",
    "targets@390",
]


# review-design's SKILL.md: "SKIPPED properties remain unverified." A page that stops
# responding must end the render checks within a deadline and name each check it kept
# from running, so the reviewer knows exactly what stays unverified.
@pytest.mark.parametrize(
    ("script", "width", "completed"),
    [
        (
            "addEventListener('resize',()=>{if(innerWidth<=320){for(;;){}}})",
            320,
            2,
        ),
        ("for(;;){}", 1440, 0),
    ],
)
@pytest.mark.browser
def test_unresponsive_page_names_each_check_that_did_not_run(
    tmp_path: Path, script: str, width: int, completed: int
) -> None:
    run_check(tmp_path, "", "<p>Responsive</p>")
    output = run_check(tmp_path, "", f"<p>Hello</p><script>{script}</script>", 2)
    assert f"NOTE     page did not respond within 2 s at {width} px" in output
    for check in RENDER_CHECKS[:completed]:
        assert f"SKIPPED  {check}:" not in output
    for check in RENDER_CHECKS[completed:]:
        assert f"SKIPPED  {check}: did not run" in output
    if completed:
        assert "OK       body background" in output
