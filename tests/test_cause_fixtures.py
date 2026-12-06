"""The two cause fixtures still render the cut-offs their scenarios grade.

`verification/scaffolds/audit-ux-layout-cause` (audit-ux `layout-cause`) and
`verification/scaffolds/review-rule-causes-harm` (review-design `rule-causes-harm`) each plant one
fixed-height box that cuts off several things. A drive that grades a run against cut-offs the
fixture no longer shows misgrades the change it exists to measure, and only a paid drive would
notice. These tests build each scaffold, render its pages with Playwright's bundled Chromium, and
assert every planted cut-off — under this machine's system font and under a second font with other
metrics, so a cut-off that rests on one font's text wrap fails here first. A machine with no
Playwright skips them; a configured `DESIGN_TOOLS_PLAYWRIGHT` that cannot render fails them.

Outside its cut-offs, Pantry Day must carry no fault of its own, since a run spends its findings on
any it meets: its links take the app's link colour, its offline message promises only what the list
does, and its pages agree on where the cook is. The last is read from the built pages without
rendering, so it runs everywhere.
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

import pytest

from tests.prose import flat
from tests.render import build_scaffold, playwright_dir, render, stub_playwright

ROOT = Path(__file__).resolve().parents[1]
MEASURE = ROOT / "tests/fixtures/cause-fixtures/measure.cjs"
# Calibri metrics: narrower than most system UI fonts, which is where a wrap-dependent cut-off
# disappears first.
FONTS = ("", "Carlito")


def _measure(directory: Path, scaffold: str, fixture: str) -> dict[str, dict[str, Any]]:
    project = directory / fixture
    project.mkdir()
    playwright = playwright_dir()
    build_scaffold(scaffold, project, playwright)
    return {
        font or "system-ui": render(MEASURE, playwright, fixture, str(project), font)
        for font in FONTS
    }


@pytest.fixture(scope="module")
def layout_cause(
    tmp_path_factory: pytest.TempPathFactory,
) -> dict[str, dict[str, Any]]:
    return _measure(
        tmp_path_factory.mktemp("measure"), "audit-ux-layout-cause", "layout-cause"
    )


# Holds docs/adr/20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core.md.
def test_layout_cause_now_panel_cuts_off_all_five(
    layout_cause: dict[str, dict[str, Any]],
) -> None:
    for font, seen in layout_cause.items():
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


def test_layout_cause_links_take_the_app_link_colour(
    layout_cause: dict[str, dict[str, Any]],
) -> None:
    assert set(layout_cause["system-ui"]["today link colours"]) == {"rgb(31, 59, 45)"}


def test_layout_cause_offline_message_promises_only_what_the_list_does(
    layout_cause: dict[str, dict[str, Any]],
) -> None:
    assert layout_cause["system-ui"]["offline message"] == (
        "Couldn't sync your list. Everything on it is saved on this phone, so you can still"
        " read the whole list while you shop, and it will sync again by itself as soon as"
        " you're back online. Retry now"
    )


def test_layout_cause_pages_agree_on_where_the_cook_is(tmp_path: Path) -> None:
    project = tmp_path / "pantry-day"
    project.mkdir()
    build_scaffold("audit-ux-layout-cause", project, stub_playwright(tmp_path / "stub"))
    today = flat((project / "pages/today.html").read_text())
    recipe = flat((project / "pages/recipe.html").read_text())
    # The cook is on step 2 of 4: the leeks, 25 minutes, with the beans next.
    assert 'now-label">Step 2 of 4<' in recipe
    assert recipe.count('<span class="stage">') == 4
    assert 'Add the leeks and roast on. <span class="stage">25 min</span>' in recipe
    assert '<p class="step">Lay the leeks among' in recipe
    assert "for 25 minutes until the leeks are soft" in recipe
    assert "Cook 65 min" in recipe, "30 + 25 + 10 minutes in the oven"
    assert "Start 25-min timer" in today
    assert 'class="next">Next: stir the beans through the sauce' in today
    assert "<li>Stir the beans through, top with the crumb" in recipe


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
