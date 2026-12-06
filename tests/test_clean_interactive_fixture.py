"""The clean interactive control really is clean in the choices its scenario calls well designed.

`verification/scaffolds/review-clean-interactive` (review-design `clean-interactive`) builds a clinic
console whose interaction choices — explicit per-row actions, archive undone in place, a separated
purge, an SMS confirmation naming the number it texts, forgiving phone input with a persistent
inline error, and a save status that tells the truth — are the ones the scenario grades a run for
leaving alone. A fault inside one of those choices makes a correct finding look like a false
positive, so the control stops separating anything. These tests build the scaffold, run
design-check on the page, and exercise each choice at a desktop and a phone width. A machine that
cannot render skips them; any other failure, or a configured `DESIGN_TOOLS_PLAYWRIGHT` that cannot
render, fails them.
"""

from __future__ import annotations

import subprocess
from pathlib import Path
from typing import Any

import pytest

from tests.render import build_scaffold, cannot_render, node, playwright_dir, render

ROOT = Path(__file__).resolve().parents[1]
DESIGN_CHECK = (
    ROOT / "claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs"
)
STATES = ROOT / "tests/fixtures/clean-interactive/states.cjs"
WIDTHS = ("1280", "390")


@pytest.fixture(scope="module")
def console(tmp_path_factory: pytest.TempPathFactory) -> tuple[Path, str]:
    directory = tmp_path_factory.mktemp("clinic")
    playwright = playwright_dir()
    build_scaffold("review-clean-interactive", directory, playwright)
    return directory, playwright


@pytest.fixture(scope="module")
def seen(console: tuple[Path, str]) -> dict[str, Any]:
    project, playwright = console
    return dict(render(STATES, playwright, str(project)))


def test_the_console_passes_design_check(console: tuple[Path, str]) -> None:
    project = console[0]
    run = subprocess.run(
        [node(), str(DESIGN_CHECK), "pages/console.html"],
        cwd=project,
        capture_output=True,
        text=True,
        check=False,
        timeout=120,
    )
    assert run.returncode == 0, run.stderr
    if any(
        sign in run.stdout
        for sign in ("Playwright not available", "render checks failed to run")
    ):
        cannot_render(run.stdout)
    summary = run.stdout.strip().splitlines()[-1]
    assert summary.startswith("0 finding(s),"), run.stdout
    # The disabled purge button is the one sample contrast skips: inactive controls are exempt.
    skipped = [line for line in run.stdout.splitlines() if line.startswith("SKIPPED")]
    assert all("inactive-control exception" in line for line in skipped), run.stdout


@pytest.mark.parametrize("width", WIDTHS)
def test_the_save_status_says_when_a_change_is_unsaved(
    seen: dict[str, Any], width: str
) -> None:
    at = seen[width]
    assert at["status at rest"] == ["All changes saved", False]
    assert at["status with an unsaved edit"] == [
        "Unsaved phone change for Elena Gomez",
        True,
    ]
    assert at["status after saving"] == ["Saved phone for Elena Gomez", False]


@pytest.mark.parametrize("width", WIDTHS)
def test_phone_input_forgives_and_keeps_work(seen: dict[str, Any], width: str) -> None:
    at = seen[width]
    assert at["autocomplete"] == "off"
    assert at["selected on edit"] is True
    assert at["input on another row"] == "(415) 555-0148"
    assert at["input back on the edited row"] == "415 555 0100"
    assert at["saved with en dashes"] == "(415) 555-0100"


@pytest.mark.parametrize("width", WIDTHS)
def test_an_sms_names_the_number_it_texts(seen: dict[str, Any], width: str) -> None:
    at = seen[width]
    dialog = at["SMS dialog beside a draft"]
    assert "sends a live text message to (415) 555-0192" in dialog
    assert "415 555 0100, is not saved yet, so it is not used." in dialog
    assert at["SMS mark"] == "SMS sent to (415) 555-0148"


@pytest.mark.parametrize("width", WIDTHS)
def test_archive_is_undone_in_place(seen: dict[str, Any], width: str) -> None:
    at = seen[width]
    assert at["next row moved by archiving"] == 0
    assert at["archived row"].startswith("Archived Elena Gomez's 09:00 appointment.")
    assert at["focus after archiving"] == "Undo archive of Elena Gomez"
    assert at["restored by its own undo"] == [
        ["Elena Gomez", False],
        ["Marcus Bell", True],
        ["Priya Nair", False],
    ]


@pytest.mark.parametrize("width", WIDTHS)
def test_focus_has_a_place_after_a_purge(seen: dict[str, Any], width: str) -> None:
    at = seen[width]
    assert at["focus after a purge"] == "Edit phone for Elena Gomez"
    assert at["focus after purging every row"] == "pageTitle"
    assert "No appointments remaining" in at["schedule after purging every row"]
