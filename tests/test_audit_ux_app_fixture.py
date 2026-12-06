"""Harbor Craft shows its five planted defects and no faults of its own.

`verification/scaffolds/audit-ux-app` (audit-ux `whole-app`, `focused-target`, `discovery`) builds a
workshop booking site with five planted defects: a bad entry silently erases the booking form, the
booking page counts Wheel Throwing's seats differently from the catalog, the catalog shows a raw
internal code, the booking page's Submit button is pale and generic, and the booking page has no
shared navigation bar. A drive grades each run against those five, so a planted defect that stops
showing misgrades the change the scenario measures. Every other fault the fixture carries becomes a
real finding a run must spend its look on, so the paths around the plants are held too: each link
lands on the workshop it names and a reset keeps it, a full workshop is a waitlist place rather than
a seat, the confirmation names what was booked, the catalog's buttons name their workshop, the
form's fields keep a 3:1 edge against the page, and the schedule shows each seat status on a line of
its own at 320 px. A machine that cannot render skips these tests; a configured
`DESIGN_TOOLS_PLAYWRIGHT` that cannot render fails them.
"""

from __future__ import annotations

import re
from pathlib import Path
from typing import Any

import pytest

from tests.render import Seen, build_scaffold, playwright_dir, render

ROOT = Path(__file__).resolve().parents[1]
STATES = ROOT / "tests/fixtures/audit-ux-app/states.cjs"
PALE = "rgb(143, 168, 194)"


@pytest.fixture(scope="module")
def seen(tmp_path_factory: pytest.TempPathFactory) -> dict[str, Any]:
    directory = tmp_path_factory.mktemp("harbor-craft")
    playwright = playwright_dir()
    build_scaffold("audit-ux-app", directory, playwright)
    return Seen(render(STATES, playwright, str(directory)))


def test_every_render_step_completes(seen: dict[str, Any]) -> None:
    assert seen["failed"] == {}


def test_plant_a_bad_entry_silently_erases_the_form(seen: dict[str, Any]) -> None:
    after = seen["after a bad entry"]
    assert after["values"] == ["", "", ""]
    assert after["confirmed"] == "" and after["invalid"] == 0
    # The reset keeps the workshop the link named, so the next try books what the person chose.
    assert after["workshop"] == "glaze-chemistry"
    assert after["summary"] == "Glaze Chemistry — Sunday, Dec 6 · 6 seats left"
    # A workshop changed before the bad entry resets too, and the page around it follows.
    changed = seen["after a bad entry on a changed workshop"]
    assert changed["workshop"] == "glaze-chemistry"
    assert changed["summary"] == after["summary"]
    assert changed["heading"] == "Reserve Your Seat"


def test_plant_the_booking_page_miscounts_wheel_throwing(seen: dict[str, Any]) -> None:
    assert "3 seats left" in seen["catalog"]
    assert seen["booking default"]["summary"].endswith("12 spots open")


def test_plant_the_catalog_shows_a_raw_code(seen: dict[str, Any]) -> None:
    assert "CAP-0 / PND-2" in seen["catalog"]


def test_plant_submit_is_pale_and_generic_with_no_shared_navigation_bar(
    seen: dict[str, Any],
) -> None:
    assert seen["submit"] == ["Submit", PALE]
    assert seen["booking navigation links"] == 0


def test_each_link_lands_on_the_workshop_it_names(seen: dict[str, Any]) -> None:
    assert seen["links followed"] == [
        ["index.html", "Reserve Wheel Throwing", "wheel-throwing"],
        ["index.html", "Join Dovetails Waitlist", "dovetails"],
        ["index.html", "Reserve Glaze Chemistry", "glaze-chemistry"],
        ["schedule.html", "Reserve Wheel Throwing", "wheel-throwing"],
        ["schedule.html", "Join Dovetails Waitlist", "dovetails"],
        ["schedule.html", "Reserve Glaze Chemistry", "glaze-chemistry"],
    ]
    assert (
        seen["from link glaze-chemistry"]["summary"]
        == "Glaze Chemistry — Sunday, Dec 6 · 6 seats left"
    )
    assert seen["from link toString"]["workshop"] == "wheel-throwing"
    assert (
        seen["from link toString"]["summary"]
        == "Wheel Throwing Basics — Saturday, Dec 5 · 12 spots open"
    )


def test_a_full_workshop_is_a_waitlist_place_rather_than_a_seat(
    seen: dict[str, Any],
) -> None:
    for page in (seen["from link dovetails"], seen["after choosing dovetails"]):
        assert page["heading"] == "Join the Waitlist"
        assert page["title"] == "Join the Waitlist — Harbor Craft"
        assert (
            page["summary"]
            == "Hand-Cut Dovetails — Saturday, Dec 5 · Full, waitlist open"
        )
    assert seen["from link glaze-chemistry"]["heading"] == "Reserve Your Seat"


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


def _luminance(colour: str) -> float:
    def channel(value: str) -> float:
        c = int(value) / 255
        return c / 12.92 if c <= 0.03928 else ((c + 0.055) / 1.055) ** 2.4

    red, green, blue = map(channel, re.findall(r"\d+", colour)[:3])
    return 0.2126 * red + 0.7152 * green + 0.0722 * blue


# WCAG non-text contrast: a field's edge stands 3:1 against the page around it.
def test_the_form_fields_keep_a_visible_edge(seen: dict[str, Any]) -> None:
    page = _luminance(seen["booking background"])
    for edge in seen["field edges"]:
        lighter, darker = sorted((_luminance(edge), page), reverse=True)
        assert (lighter + 0.05) / (darker + 0.05) >= 3, edge


# The schedule is the sound page the scenarios grade clean, so even its narrowest layout holds.
def test_the_schedule_puts_each_seat_status_on_a_line_of_its_own(
    seen: dict[str, Any],
) -> None:
    sessions = seen["schedule session lines"]
    assert [session["lines"] for session in sessions] == [
        ["Saturday, Dec 5 · 10:00–13:00 · $65", "3 seats left"],
        ["Saturday, Dec 5 · 14:00–17:00 · $80", "Full, waitlist open"],
        ["Sunday, Dec 6 · 11:00–14:00 · $70", "6 seats left"],
    ]
    assert all(session["statusOnItsOwnLine"] for session in sessions)
