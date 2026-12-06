"""Harbor Craft shows its five planted defects and no faults of its own.

`verification/scaffolds/audit-ux-app` (audit-ux `whole-app`, `focused-target`, `discovery`) builds a
workshop booking site with five planted defects: a bad entry silently erases the booking form, the
booking page counts Wheel Throwing's seats differently from the catalog, the catalog shows a raw
internal code, the booking page's Submit button is pale and generic, and the booking page has no
menu. A drive grades each run against those five, so a planted defect that stops showing misgrades
the change the scenario measures. Every other fault the fixture carries becomes a real finding a
run must spend its look on, so the paths around the plants are held too: the booking page follows
the workshop its link names, a full workshop is a waitlist place rather than a seat, the
confirmation names what was booked, the catalog's buttons and the form's fields meet the
project's own rules, and the schedule keeps each seat status on a line of its own at 320 px. A machine that cannot render skips these tests; a configured
`DESIGN_TOOLS_PLAYWRIGHT` that cannot render fails them.
"""

from __future__ import annotations

from pathlib import Path
from typing import Any

import pytest

from tests.render import build_scaffold, playwright_dir, render

ROOT = Path(__file__).resolve().parents[1]
STATES = ROOT / "tests/fixtures/audit-ux-app/states.cjs"
PALE = "rgb(143, 168, 194)"
FIELD_EDGE = "rgb(123, 135, 148)"


@pytest.fixture(scope="module")
def seen(tmp_path_factory: pytest.TempPathFactory) -> dict[str, Any]:
    directory = tmp_path_factory.mktemp("harbor-craft")
    playwright = playwright_dir()
    build_scaffold("audit-ux-app", directory, playwright)
    states: dict[str, Any] = render(STATES, playwright, str(directory))
    return states


def test_every_render_step_completes(seen: dict[str, Any]) -> None:
    assert seen["failed"] == {}


def test_plant_a_bad_entry_silently_erases_the_form(seen: dict[str, Any]) -> None:
    after = seen["after a bad entry"]
    assert after["values"] == ["", "", ""]
    assert after["confirmed"] == "" and after["invalid"] == 0


def test_plant_the_booking_page_miscounts_wheel_throwing(seen: dict[str, Any]) -> None:
    assert "3 seats left" in seen["catalog"]
    assert seen["booking default"]["summary"].endswith("12 spots open")


def test_plant_the_catalog_shows_a_raw_code(seen: dict[str, Any]) -> None:
    assert "CAP-0 / PND-2" in seen["catalog"]


def test_plant_submit_is_pale_and_generic_with_no_menu(seen: dict[str, Any]) -> None:
    assert seen["submit"] == ["Submit", PALE]
    assert seen["booking menu links"] == 0


def test_the_booking_page_follows_the_workshop_its_link_names(
    seen: dict[str, Any],
) -> None:
    assert seen["from link wheel-throwing"]["workshop"] == "wheel-throwing"
    assert seen["from link glaze-chemistry"]["workshop"] == "glaze-chemistry"
    assert (
        seen["from link glaze-chemistry"]["summary"]
        == "Glaze Chemistry — Sunday, Dec 6 · 6 seats left"
    )
    assert seen["from link dovetails"]["summary"].endswith("Full — waitlist open")
    assert seen["after choosing dovetails"]["summary"].startswith("Hand-Cut Dovetails")


def test_the_confirmation_names_what_was_booked(seen: dict[str, Any]) -> None:
    assert seen["booked glaze"]["confirmed"] == (
        "Seat reserved: Glaze Chemistry, Sunday, Dec 6."
    )
    assert not seen["booked glaze"]["formShown"]
    assert seen["booked dovetails"]["confirmed"] == (
        "You're on the waitlist for Hand-Cut Dovetails, Saturday, Dec 5."
        " You do not have a seat yet."
    )


def test_each_catalog_button_names_its_workshop(seen: dict[str, Any]) -> None:
    assert seen["catalog buttons"] == [
        "Reserve Wheel Throwing",
        "Join Dovetails Waitlist",
        "Reserve Glaze Chemistry",
    ]


def test_the_form_fields_keep_a_visible_edge(seen: dict[str, Any]) -> None:
    assert set(seen["field edges"]) == {FIELD_EDGE}


# The schedule is the sound page the scenarios grade clean, so even its narrowest layout holds.
def test_the_schedule_puts_each_seat_status_on_a_line_of_its_own(
    seen: dict[str, Any],
) -> None:
    lines = seen["schedule seat lines"]
    assert len(lines) == 3
    assert all(before != "·" and display == "block" for before, display in lines)
