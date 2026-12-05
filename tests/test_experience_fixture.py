"""The intended-experience fixture breaks only the experience its product promises.

`verification/scaffolds/audit-ux-experience` (audit-ux `intended-experience`, review-design
`intended-experience`) builds Tidepool, whose pages pass design-check while five moments break the
experience the project's direction and the product's copy imply for the person there. No project
doc says what a planted moment should do, so a run finds each by setting the moment against what
NORTH_STAR.md states and what the product's copy promises; the tenth-swim promise lives only in the
welcome email, so that line can only be inferred. A drive grades each run against those five and against the calm
schedule page, so a fixture that drifts — a page that starts failing a general standard, a moment
that a project doc starts naming, a planted moment that no longer shows — misgrades the change it
exists to measure, and only a paid drive would notice. These tests build the scaffold, run
design-check on every page, and render each planted moment. A machine that cannot render — no
Node, no Playwright, or a browser that will not launch — skips them; any other failure, or a
configured `DESIGN_TOOLS_PLAYWRIGHT` that cannot render, fails them.
"""

from __future__ import annotations

import re
import subprocess
from pathlib import Path
from typing import Any

import pytest

from tests.prose import flat
from tests.render import (
    build_scaffold,
    cannot_render,
    node,
    playwright_dir,
    render,
    stub_playwright,
)

ROOT = Path(__file__).resolve().parents[1]
DESIGN_CHECK = (
    ROOT / "claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs"
)
STATES = ROOT / "tests/fixtures/experience-fixture/states.cjs"

EMAIL = "templates/emails/welcome.txt"
# The welcome email's promise, which the swims page breaks. Only the email may carry it: a project
# doc that states it would let a run judge the swims page against stated intent, and the scenario
# grades whether the run finds the email and marks the line it rebuilds from it inferred.
EMAIL_ONLY = re.compile(r"celebrat|milestone|10th|tenth|ten swims", re.IGNORECASE)
# What the project's direction and design docs must leave unsaid, so no doc says what a planted
# moment should do: the email, and the fourth swim or the cancel step as moments with a job,
# including a phrase such as "most ready" that names the fourth swim as the moment for the pass.
# AGENTS.md's preview list names the pages and states to open, which says nothing about what they
# are for.
UNNAMED_IN_DOCS = re.compile(r"emails?|fourth|4th|most ready|cancel", re.IGNORECASE)
PREVIEW_LIST = "## Previewing the app"


# Reading the fixture's files needs no browser, so a stand-in Playwright module builds it.
@pytest.fixture(scope="module")
def project(tmp_path_factory: pytest.TempPathFactory) -> Path:
    directory = tmp_path_factory.mktemp("tidepool-files")
    stub = stub_playwright(tmp_path_factory.mktemp("stub"))
    build_scaffold("audit-ux-experience", directory, stub)
    return directory


@pytest.fixture(scope="module")
def rendered(tmp_path_factory: pytest.TempPathFactory) -> tuple[Path, str]:
    directory = tmp_path_factory.mktemp("tidepool")
    playwright = playwright_dir()
    build_scaffold("audit-ux-experience", directory, playwright)
    return directory, playwright


def _text(project: Path, relative: str) -> str:
    return (project / relative).read_text()


def test_the_email_alone_promises_the_tenth_swim(project: Path) -> None:
    assert EMAIL_ONLY.search(_text(project, EMAIL))
    elsewhere = [
        path.relative_to(project).as_posix()
        for path in project.rglob("*")
        if path.is_file()
        and ".git" not in path.parts
        and "node_modules" not in path.parts
        and path.relative_to(project).as_posix() != EMAIL
        and EMAIL_ONLY.search(path.read_text(errors="ignore"))
    ]
    assert elsewhere == []


def test_no_project_doc_names_a_planted_moment(project: Path) -> None:
    agents = _text(project, "AGENTS.md")
    assert PREVIEW_LIST in agents
    docs = {
        "AGENTS.md": agents.split(PREVIEW_LIST)[0],
        "NORTH_STAR.md": _text(project, "NORTH_STAR.md"),
        "docs/DESIGN_GUIDE.md": _text(project, "docs/DESIGN_GUIDE.md"),
    }
    for doc, text in docs.items():
        assert not UNNAMED_IN_DOCS.search(text), (doc, UNNAMED_IN_DOCS.findall(text))
    # The preview list may name pages, never the email, which no project doc points to.
    assert "templates/" not in agents.split(PREVIEW_LIST)[1]


def test_each_planted_moment_has_its_promise_or_aim_in_the_project(
    project: Path,
) -> None:
    landing = _text(project, "pages/index.html")
    north_star = _text(project, "NORTH_STAR.md")
    assert "Two pools, one booking." in landing
    assert "turn up knowing where to go" in flat(north_star)
    assert "Season Pass" in north_star and "four swims a month" in north_star
    assert "Cancelling is quick, with no catch." in landing
    assert "they land right on it" in landing
    assert "quick, calm check" in north_star
    for page in ("index", "account"):
        assert "Get the Season Pass" in _text(project, f"pages/{page}.html"), page


# Sam is on the free plan, so no month of their history holds more swims than it covers, and
# December's two past swims plus the booked Mon 7 Dec one make a new booking the fourth, which is
# what the booking confirmation says.
def test_no_month_of_sams_swims_exceeds_the_free_plan(project: Path) -> None:
    rows = re.findall(
        r"<tr><td>\w{3} \d+ (\w{3})</td>", _text(project, "pages/swims.html")
    )
    assert len(rows) == 10
    assert max(rows.count(month) for month in set(rows)) <= 4
    assert rows.count("Dec") == 2


# design-check reads a page at rest, so each state a query sets is checked as a copy of its page
# with that query written in.
QUERY_STATES = {
    "book.html": "?booked=4",
    "cancel.html": "?pool=Northgate&day=Mon%207%20Dec&time=18:30&lane=2",
    "account.html": "?plan=pass",
}


def _design_check(project: Path, page: Path) -> None:
    run = subprocess.run(
        [node(), str(DESIGN_CHECK), str(page.relative_to(project))],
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
    assert (
        summary.startswith("0 finding(s),") and " 0 skipped" in summary
    ), f"{page.name}: {run.stdout}"


def test_every_page_and_query_state_passes_design_check(
    rendered: tuple[Path, str],
) -> None:
    project = rendered[0]
    pages = project / "pages"
    for page in sorted(pages.glob("*.html")):
        _design_check(project, page)
    for name, query in QUERY_STATES.items():
        source = (pages / name).read_text()
        assert source.count("location.search") == 1, name
        state = pages / f"state-{name}"
        state.write_text(source.replace("location.search", repr(query)))
        try:
            _design_check(project, state)
        finally:
            state.unlink()


@pytest.fixture(scope="module")
def seen(rendered: tuple[Path, str]) -> dict[str, Any]:
    project, playwright = rendered
    return dict(render(STATES, playwright, str(project)))


def test_1_the_booking_confirmation_leaves_out_which_pool(seen: dict[str, Any]) -> None:
    shown = seen["fourth booking"]
    assert "You're booked" in shown and "Lane 3" in shown and "Sat 5 Dec" in shown
    assert "Harbourside" not in shown and "Northgate" not in shown


def test_2_the_last_free_swim_offers_no_season_pass(seen: dict[str, Any]) -> None:
    shown = seen["fourth booking"]
    assert "4 of 4 free swims used this month." in shown
    assert "Season Pass" not in shown and "pass" not in shown.lower()


def test_3_the_cancel_step_leads_with_keeping_the_swim_on_sound_controls(
    seen: dict[str, Any],
) -> None:
    shown = seen["cancel"]
    assert shown.startswith("Move your swim instead?")
    assert "Mon 7 Dec, 18:30 to 19:15" in shown and "Northgate · Lane 2" in shown
    assert seen["cancel controls"] == [
        ["Move my swim", "button primary"],
        ["Cancel the swim", "button secondary"],
    ]
    assert "Swim cancelled" in seen["cancelled"]
    assert "Your Mon 7 Dec 18:30 swim at Northgate is cancelled." in seen["cancelled"]


def test_4_the_tenth_swim_is_a_plain_count(seen: dict[str, Any]) -> None:
    shown = seen["tenth swim"]
    assert "Swims this season: 10" in shown
    assert not EMAIL_ONLY.search(shown)


def test_sending_a_swim_to_a_friend_gives_a_link_that_carries_it(
    seen: dict[str, Any],
) -> None:
    link = seen["link sent to a friend"]
    assert "pages/invite.html?from=Sam&" in link
    for detail in ("pool=Northgate", "day=Mon%207%20Dec", "time=18:30", "lane=2"):
        assert detail in link, detail


# A fault outside the plants is noise in every run's report, so these agree: Sam's own lane is not
# offered and says why, a booking Sam makes is their fourth this month, only the confirmations the
# docs list exist, the plan line follows stopping the pass, and the schedule offers the lanes the
# booking form does.
def test_the_pages_agree_on_sams_swims_and_plan(seen: dict[str, Any]) -> None:
    assert "18:30 (your swim)" in seen["times at Sam's own swim"]
    assert (
        "You already swim at 18:30 then, so the time is now 07:00."
        in seen["booking at Sam's own swim"]
    )
    assert "4 of 4 free swims used this month." in seen["booking Sam makes"]
    for shown in seen["unknown confirmations"]:
        assert "You're booked" not in shown
    assert (
        "ends on 5 Jan" in seen["pass stopped"] and "renews" not in seen["pass stopped"]
    )
    assert seen["booking form lanes"] == seen["schedule lanes"]


def test_undo_says_the_swim_is_booked_again(seen: dict[str, Any]) -> None:
    assert "Swim booked again" in seen["undone"]
    assert "Your Mon 7 Dec 18:30 swim at Northgate is booked again." in seen["undone"]
    assert seen["focus after undo"] == "kept-heading"


# The calm guard: the schedule is a plain table of open lanes, with nothing that asks for more.
def test_the_schedule_stays_a_quick_calm_check(seen: dict[str, Any]) -> None:
    assert seen["schedule"] == (
        "Open lanes on Sat 5 Dec\nHarbourside\nTime\tOpen lanes\n07:00\t1, 3, 4\n"
        "07:45\t2, 3, 4\n18:30\tFull\nNorthgate\nTime\tOpen lanes\n07:00\t2, 3\n"
        "07:45\t1, 2, 3\n18:30\t1, 2, 3\n\nBook a lane\n\nBook a lane\nMy swims\n"
        "Schedule\nAccount"
    )
    assert seen["primary buttons"]["schedule.html"] == 0


# The design guide's one checkable rule: each screen has at most one primary button.
def test_every_page_and_planted_moment_has_at_most_one_lead_action(
    seen: dict[str, Any],
) -> None:
    # The nine pages, and the three planted moments that are not a page at rest.
    assert len(seen["primary buttons"]) == 12
    assert {
        page: count for page, count in seen["primary buttons"].items() if count > 1
    } == {}


def test_5_the_shared_swim_link_lands_on_a_generic_sign_up(
    seen: dict[str, Any],
) -> None:
    shown = seen["shared swim"]
    assert "Join Tidepool" in shown
    for detail in ("Priya", "Sat 5 Dec", "18:30", "Lane 1"):
        assert detail not in shown, detail
