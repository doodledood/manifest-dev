"""The clean interactive control really is clean in the choices its scenario calls well designed.

`verification/scaffolds/review-clean-interactive` (review-design `clean-interactive`) builds a
clinic console whose interaction choices — explicit per-row actions, archive undone in place, a
separated purge, an SMS confirmation naming the number it texts, forgiving phone input with a
persistent inline error, drafts kept and shown per patient, a save status that tells the truth, and
a prompt before leaving with an unsaved number — are the ones the scenario grades a run for leaving
alone. A fault inside one of those choices makes a correct finding look like a false positive, so
the control stops separating anything. These tests build the scaffold, run design-check on the page,
and exercise each choice on a fresh page at a desktop and a phone width.
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

import pytest

from tests.render import build_scaffold, design_check, playwright_dir, render

pytestmark = pytest.mark.browser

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
    assert at["form at rest"] == [
        "Update phone for Elena Gomez",
        "(415) 555-0192",
        "Elena Gomez",
    ]
    assert at["the saved number in another format"] == ["All changes saved", False]
    assert at["with an unsaved edit"] == ["1 unsaved phone change", True]
    assert at["drafts shown on their rows"] == [
        f"Unsaved: {ELENA_DRAFT}",
        "Unsaved: 415 555 01 (not valid)",
        "",
    ]
    assert at["an action beside unsaved edits"] == [
        ["2 unsaved phone changes", True],
        "SMS sent to Marcus Bell",
    ]
    assert at["table moved by the status"] is False
    assert at["after saving"] == [
        ["All changes saved", False],
        "Saved phone for Elena Gomez",
        "Saved phone for Elena Gomez",
    ]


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
        ["All changes saved", False],
        "Discarded the change for Elena Gomez",
        False,
    ]
    assert at["discard after a save"] == [False, "Saved phone for Elena Gomez"]


@pytest.mark.parametrize("width", WIDTHS)
def test_a_refused_number_shows_why_in_a_low_window(
    seen: dict[str, Any], width: str
) -> None:
    at = _choice(seen, width, "low window")
    assert at["field and reason in view"] == [True, True]
    assert at["row buttons moved"] is False


@pytest.mark.parametrize("width", WIDTHS)
def test_the_form_asks_only_for_what_can_be_done(
    seen: dict[str, Any], width: str
) -> None:
    at = _choice(seen, width, "all archived")
    assert (
        at["form heading"]
        == "All appointments are archived. Undo one to update its phone number."
    )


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
    assert at["after the number changed"] == ["hidden", "Send SMS"]
    assert at["dialog after the number changed"].startswith(
        "A reminder went to the earlier number, (415) 555-0148, today. This sends a live text"
        " message to (415) 555-0149"
    )


@pytest.mark.parametrize("width", WIDTHS)
def test_archive_is_undone_in_place(seen: dict[str, Any], width: str) -> None:
    at = _choice(seen, width, "archive")
    assert at["next row moved"] == 0
    assert at["note"] == (
        f"Archived Elena Gomez's 09:00 appointment. Unsaved phone change {ELENA_DRAFT} kept:"
        " Undo, then save it.Undo"
    )
    assert at["count"] == "2 of 3 remaining"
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
        "Permanently delete 2 archived appointments?",
        "Deletes Elena Gomez, Priya Nair from today's schedule permanently. This cannot be"
        " undone. The unsaved phone change for Elena Gomez is discarded with it.",
        "danger-solid",
        "modalCancel",
    ]
    assert at["status"] == [
        ["All changes saved", False],
        "Deleted 2 archived appointments permanently.",
        "Deleted 2 archived appointments permanently.",
    ]
    assert at["focus"] == "Edit phone for Marcus Bell"
    assert at["focus after purging every row"] == "pageTitle"
    assert "No appointments remaining" in at["schedule after purging every row"]
    assert at["form and delete zone after purging every row"] == [True, True]


def test_each_row_reads_on_one_line_whatever_it_holds(seen: dict[str, Any]) -> None:
    # At rest, with an SMS mark and an unsaved number, and at a narrow desktop width; a phone stacks
    # each row's cells by design.
    apart = _choice(seen, "1280", "row layout")["first lines apart"]
    assert len(apart) == 3 and all(gap <= 1 for gap in apart), apart


@pytest.mark.parametrize("width", WIDTHS)
def test_leaving_with_an_unsaved_number_asks_first(
    seen: dict[str, Any], width: str
) -> None:
    at = _choice(seen, width, "unsaved guard")
    assert at["asked before leaving with an unsaved number"] == "beforeunload"
    assert at["still open after staying"] == [True, ELENA_DRAFT]
    assert at["asked before leaving once saved"] == "no dialog"


@pytest.mark.parametrize("width", WIDTHS)
def test_the_selected_row_stays_marked_in_forced_colours(
    seen: dict[str, Any], width: str
) -> None:
    assert _choice(seen, width, "forced colours")["selected mark"] == "4px"
