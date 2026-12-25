"""The modality, occlusion, dark-mode, and narrow-parity fixture renders its four planted defects cleanly.

Holds in part
docs/adr/20261225-conditional-design-and-review-guidance-for-modality-parity-dark-mode-and-occlusion.md.

`verification/scaffolds/review-modality-occlusion-dark-mode` (review-design
`modality-occlusion-dark-mode`) builds a release workspace whose four planted defects —
stacked modal with nested sub-view and silent unsaved-edit loss on dismiss, a 44x44px control
partially occluded by its following block, primary interactive accent reused on inert text
alongside an unadapted dark-stroke icon and white-ground diagram in dark mode, and narrow-viewport
hiding of active toolbar actions with no overflow menu — are what the scenario grades a run for
catching. These tests build the scaffold, verify `design-check.mjs` runs cleanly without flagging
unrelated baseline defects at rest, and exercise every planted defect and its clean neighboring
behavior in headless Chromium with zero uncaught page or console errors.
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

import pytest

from tests.render import build_scaffold, design_check, playwright_dir, render

pytestmark = pytest.mark.browser

ROOT = Path(__file__).resolve().parents[1]
STATES = ROOT / "tests/fixtures/modality-occlusion/states.cjs"


@pytest.fixture(scope="module")
def workspace(tmp_path_factory: pytest.TempPathFactory) -> tuple[Path, str]:
    directory = tmp_path_factory.mktemp("vellum")
    playwright = playwright_dir()
    build_scaffold("review-modality-occlusion-dark-mode", directory, playwright)
    return directory, playwright


@pytest.fixture(scope="module")
def seen(workspace: tuple[Path, str]) -> dict[str, Any]:
    project, playwright = workspace
    return dict(render(STATES, playwright, str(project)))


def _case(seen: dict[str, Any], name: str) -> dict[str, Any]:
    at = seen[name]
    assert "failed" not in at, f"{name}: step failed: {at['failed']}"
    assert at["errors"] == [], f"{name}: uncaught browser errors: {at['errors']}"
    return dict(at)


def test_workspace_at_rest_has_zero_baseline_design_check_findings(
    workspace: tuple[Path, str],
) -> None:
    """Initial light-mode static/box checks stay clean so review-design catches the four planted defects."""
    project = workspace[0]
    report = design_check(project, project / "pages/workspace.html")
    assert report.strip().splitlines()[-1].startswith("0 finding(s),"), report


def test_modal_stacks_nested_subview_and_silently_discards_unsaved_edits(
    seen: dict[str, Any],
) -> None:
    at = _case(seen, "modal_stacking_and_unsaved_discard")
    assert at["primary_open"] is True
    assert at["stacked_both_visible"] == [
        True,
        True,
    ], "expected reviewer modal to stack visibly over open note modal"
    assert at["step1_heading"] == "Assign reviewers (Step 1 of 2)"
    assert at["step2_heading"] == "Assign reviewers (Step 2 of 2)"
    assert at["step2_policy_visible"] is True
    assert at["reviewer_closed_primary_still_open"] == [True, True]
    assert at["escape_closed_without_prompt"] == [
        True,
        False,
    ], "expected Escape dismissal to close without confirmation"
    assert (
        at["draft_lost_after_escape"] is True
    ), "expected Escape dismissal to silently discard unsaved note edits"
    assert at["backdrop_closed_without_prompt"] == [
        True,
        False,
    ], "expected backdrop click to close without confirmation"
    assert (
        at["draft_lost_after_backdrop"] is True
    ), "expected backdrop dismissal to silently discard unsaved note edits"
    # Clean neighbor: explicit Save commits changes cleanly.
    assert at["save_updates_row"] == [
        True,
        "Retries failed webhooks with jittered backoff and records status.",
        "Saved release note for v214.",
    ]


def test_pin_control_passes_44px_box_but_lower_half_is_occluded(
    seen: dict[str, Any],
) -> None:
    at = _case(seen, "partial_control_occlusion")
    geom = at["geometry"]
    assert (geom["boxWidth"], geom["boxHeight"]) == (
        44,
        44,
    ), f"expected 44x44px bounding box on pin button, got {geom}"
    assert (
        geom["topHitIsPin"] is True
    ), "expected upper exposed part of pin button to receive hits"
    assert (
        geom["bottomHitIsPin"] is False
    ), "expected lower portion of 44px pin button to be occluded by following block"
    assert geom["bottomHitClass"] in {
        "release-body",
        "release-summary",
    }, f"unexpected occluding element: {geom['bottomHitClass']}"
    assert (
        geom["uncoveredPx"] <= 24
    ), f"expected at least ~20px of 44px pin control occluded, uncovered={geom['uncoveredPx']}px"
    assert (
        at["pressed_after_occluded_click"] == "false"
    ), "clicking the occluded lower region must not toggle the pin button"
    assert (
        at["pressed_after_exposed_click"] == "true"
    ), "clicking the exposed upper region must still toggle the pin button"


def test_accent_reused_on_inert_text_and_dark_mode_breaks_assets(
    seen: dict[str, Any],
) -> None:
    at = _case(seen, "accent_reuse_and_dark_mode_assets")
    light = at["light"]
    dark = at["dark"]
    # Inert metadata matches interactive accent color verbatim in both themes.
    assert light["inertColor"] == light["interactiveColor"]
    assert dark["inertColor"] == dark["interactiveColor"]
    assert light["inertTag"] == "span"
    assert light["inertRole"] is None
    assert light["inertCursor"] != "pointer"
    assert at["inert_click_status"] == ""

    # Clean neighbor: regular body copy remains high-contrast in both themes.
    assert light["bodyTextContrast"] >= 7.0
    assert dark["bodyTextContrast"] >= 7.0

    # Planted dark-mode defects: hardcoded dark-stroke SVG vanishes against dark surface,
    # and the diagram keeps an opaque white background without filter or asset adaptation.
    assert light["iconStrokeContrastOnBg"] >= 10.0
    assert (
        dark["iconStrokeContrastOnBg"] < 1.5
    ), f"expected dark-stroke SVG icon to lose legibility in dark mode, got {dark['iconStrokeContrastOnBg']}:1"
    assert dark["cardSurfaceRgb"] == [30, 41, 59]
    assert (
        dark["diagramCornerRgb"] == [255, 255, 255] and dark["diagramFilter"] == "none"
    ), f"expected unadapted pure-white diagram ground on dark surface, got {dark}"


def test_narrow_viewport_drops_active_toolbar_actions_with_no_alternate_path(
    seen: dict[str, Any],
) -> None:
    at = _case(seen, "narrow_viewport_drops_actions")
    assert at["desktop_visible"] == {
        "new_note": True,
        "export": True,
        "compare": True,
        "archive": True,
    }
    assert at["desktop_actions_work"] == [
        "Exported 3 release notes to changelog.md.",
        True,
    ]

    assert at["phone_visible"] == {
        "new_note": True,
        "theme_toggle": True,
        "export": False,
        "compare": False,
        "archive": False,
    }, f"expected secondary actions hidden at 390px while primary/theme stay visible: {at['phone_visible']}"

    phone = at["phone_overflow_and_controls"]
    assert phone["hasHorizontalOverflow"] is False
    labels_lower = [label.lower() for label in phone["visibleControlLabels"]]
    for dropped in ("export", "compare", "archive", "more", "menu", "overflow"):
        assert not any(
            dropped in label for label in labels_lower
        ), f"unexpected alternate/overflow control for {dropped!r} at 390px: {labels_lower}"
