"""The clean interactive control really is clean in the choices its scenario calls well designed.

`verification/scaffolds/review-clean-interactive` (review-design `clean-interactive`) builds a clinic
console whose interaction choices — explicit per-row actions, archive undone in place, a separated
purge, an SMS confirmation naming the number it texts, forgiving phone input with a persistent
inline error, drafts kept per patient, and a save status that tells the truth — are the ones the
scenario grades a run for leaving alone. A fault inside one of those choices makes a correct finding
look like a false positive, so the control stops separating anything. These tests build the
scaffold, run design-check on the page, and exercise each choice on a fresh page at a desktop and a
phone width. A machine that cannot render skips them; any other failure, or a configured
`DESIGN_TOOLS_PLAYWRIGHT` that cannot render, fails them.
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

import pytest

from tests.render import build_scaffold, design_check, playwright_dir, render

ROOT = Path(__file__).resolve().parents[1]
STATES = ROOT / "tests/fixtures/clean-interactive/states.cjs"
WIDTHS = ("1280", "390")
ELENA_DRAFT = "415 555 0100"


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


def _choice(seen: dict[str, Any], width: str, choice: str) -> dict[str, Any]:
    at = seen[width][choice]
    assert "failed" not in at, f"{choice} at {width}px: a step failed: {at['failed']}"
    return dict(at)


def test_the_console_passes_design_check(console: tuple[Path, str]) -> None:
    project = console[0]
    report = design_check(project, project / "pages/console.html")
    assert report.strip().splitlines()[-1].startswith("0 finding(s),"), report
    # The disabled purge button is the one sample contrast skips: inactive controls are exempt.
    skipped = [line for line in report.splitlines() if line.startswith("SKIPPED")]
    assert all("inactive-control exception" in line for line in skipped), report


@pytest.mark.parametrize("width", WIDTHS)
def test_the_save_status_says_when_a_change_is_unsaved(
    seen: dict[str, Any], width: str
) -> None:
    at = _choice(seen, width, "save status")
    assert at["at rest"] == ["All changes saved", False]
    assert at["the saved number in another format"] == ["All changes saved", False]
    assert at["with an unsaved edit"] == ["1 unsaved phone change", True]
    assert at["an action beside an unsaved edit"] == [
        "SMS sent to Marcus Bell. 1 unsaved phone change",
        True,
    ]
    assert at["after saving"] == ["Saved phone for Elena Gomez", False]


@pytest.mark.parametrize("width", WIDTHS)
def test_phone_input_forgives_and_keeps_work(seen: dict[str, Any], width: str) -> None:
    at = _choice(seen, width, "phone input")
    assert at["autocomplete"] == "off"
    assert at["selected on edit"] is True
    assert at["on another row"] == "(415) 555-0148"
    assert at["back on the edited row"] == ELENA_DRAFT
    refused = [
        "Enter a 10-digit US phone number (spaces, dashes, parentheses, dots, or leading +1"
        " are fine).",
        "true",
    ]
    assert at["error on a short number"] == refused
    assert at["error while typing on"] == refused
    assert at["error back with its draft"] == refused
    assert at["error as it is corrected"] == refused
    assert at["error once it is valid"] == ["", None]
    assert at["saved with en dashes"] == "(415) 555-0100"
    assert at["saved from a paste with invisible marks"] == "(415) 555-0199"
    assert at["error on a bad area code"] == [
        "The area code and the three digits after it can't start with 0 or 1.",
        "true",
    ]
    assert at["error after correcting it"] == ["", None]
    assert at["discard offered"] is True
    assert at["after Escape"] == [
        "(415) 555-0199",
        ["Discarded the change for Elena Gomez", False],
        False,
    ]


@pytest.mark.parametrize("width", WIDTHS)
def test_an_sms_names_the_number_it_texts(seen: dict[str, Any], width: str) -> None:
    at = _choice(seen, width, "SMS")
    assert at["dialog beside a draft"].endswith(
        "sends a live text message to (415) 555-0192 for their appointment today and cannot be"
        f" unsent. The number being edited, {ELENA_DRAFT}, is not saved yet, so it is not used."
    )
    assert at["dialog beside a cleared field"].endswith(
        "The phone field for Elena Gomez is cleared but not saved, so it is not used."
    )
    assert at["row moved by the send"] is False
    assert at["mark"] == ["SMS sent", "visible"]


@pytest.mark.parametrize("width", WIDTHS)
def test_archive_is_undone_in_place(seen: dict[str, Any], width: str) -> None:
    at = _choice(seen, width, "archive")
    assert at["next row moved"] == 0
    assert at["note"] == (
        f"Archived Elena Gomez's 09:00 appointment. Unsaved phone change {ELENA_DRAFT} kept:"
        " Undo, then save it.Undo"
    )
    assert at["focus"] == "Undo archive of Elena Gomez"
    assert at["note inside its row after a resize"] is True
    assert at["restored by its own undo"] == [
        ["Elena Gomez", False],
        ["Marcus Bell", True],
        ["Priya Nair", False],
    ]


@pytest.mark.parametrize("width", WIDTHS)
def test_a_purge_says_what_it_removes(seen: dict[str, Any], width: str) -> None:
    at = _choice(seen, width, "purge")
    assert at["dialog"] == [
        "Permanently delete 2 archived records?",
        "Removes Elena Gomez, Priya Nair permanently from today's queue. This cannot be undone."
        " The unsaved phone change for Elena Gomez is discarded with it.",
        "danger-solid",
        "modalCancel",
    ]
    assert at["status"] == ["Permanently deleted 2 archived records", False]
    assert at["focus"] == "Edit phone for Marcus Bell"
    assert at["focus after purging every row"] == "pageTitle"
    assert "No appointments remaining" in at["schedule after purging every row"]
    assert at["form after purging every row"] == "No appointments left to update"


@pytest.mark.parametrize("width", WIDTHS)
def test_the_selected_row_stays_marked_in_forced_colours(
    seen: dict[str, Any], width: str
) -> None:
    assert _choice(seen, width, "forced colours")["selected mark"] == "4px"
