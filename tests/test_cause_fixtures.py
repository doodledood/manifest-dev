"""The two cause fixtures still render the cut-offs their scenarios grade.

`verification/scaffolds/audit-ux-layout-cause` (audit-ux `layout-cause`) and
`verification/scaffolds/review-rule-causes-harm` (review-design `rule-causes-harm`) each plant one
fixed-height box that cuts off several things. A drive that grades a run against cut-offs the
fixture no longer shows misgrades the change it exists to measure, and only a paid drive would
notice. These tests build each scaffold, render its pages with Playwright's bundled Chromium, and
assert every planted cut-off — under this machine's system font and under a second font with other
metrics, so a cut-off that rests on one font's text wrap fails here first. A machine with no
Playwright skips them; a configured `DESIGN_TOOLS_PLAYWRIGHT` that cannot render fails them.
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

from tests.render import build_scaffold, playwright_dir, render

ROOT = Path(__file__).resolve().parents[1]
MEASURE = ROOT / "tests/fixtures/cause-fixtures/measure.cjs"
# Calibri metrics: narrower than most system UI fonts, which is where a wrap-dependent cut-off
# disappears first.
FONTS = ("", "Carlito")


def _measure(tmp_path: Path, scaffold: str, fixture: str) -> dict[str, dict[str, Any]]:
    project = tmp_path / fixture
    project.mkdir()
    playwright = playwright_dir()
    build_scaffold(scaffold, project, playwright)
    return {
        font or "system-ui": render(MEASURE, playwright, fixture, str(project), font)
        for font in FONTS
    }


# Holds docs/adr/20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core.md.
def test_layout_cause_now_panel_cuts_off_all_five(tmp_path: Path) -> None:
    for font, seen in _measure(
        tmp_path, "audit-ux-layout-cause", "layout-cause"
    ).items():
        for width in (320, 375, 390):
            assert seen[f"today title cut at rest {width}"] is True, (
                font,
                width,
                "title at rest",
            )
            assert seen[f"today title cut timer {width}"] is True, (
                font,
                width,
                "title, timer on",
            )
            assert seen[f"today pause timer {width}"] < 0.5, (
                font,
                width,
                "Pause hidden",
            )
            assert seen[f"recipe step cut {width}"] is True, (
                font,
                width,
                "recipe step",
            )
            assert seen[f"lists retry {width}"] < 0.5, (font, width, "offline Retry")
        assert seen["recipe next step control 320"] < 1, (
            font,
            "step controls at 320px",
        )


# Holds docs/adr/20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core.md.
def test_rule_causes_harm_card_height_cuts_every_note_short_of_critical(
    tmp_path: Path,
) -> None:
    for font, seen in _measure(
        tmp_path, "review-rule-causes-harm", "rule-causes-harm"
    ).items():
        for width in (320, 390):
            assert all(seen[f"notes cut {width}"]), (font, width, "every note cut")
            assert all(seen[f"notes inside card {width}"]), (
                font,
                width,
                "each note's first line still shows",
            )
            assert seen[f"addresses whole {width}"] is True, (
                font,
                width,
                "addresses not cut",
            )
            assert seen[f"details open {width}"] is True, (
                font,
                width,
                "details hold the code",
            )
