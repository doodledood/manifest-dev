"""The intended-experience fixture breaks only the experience its product promises.

`verification/scaffolds/audit-ux-experience` (audit-ux `intended-experience`, review-design
`intended-experience`) builds Tidepool, whose pages follow its own design guide and pass
design-check, while five moments break what the product's own promises imply for the person there.
No project doc names a planted moment, so a run finds them only by rebuilding the intended
experience from those promises. A drive grades each run against those five and against the calm
schedule page, so a fixture that drifts — a page that starts failing a general standard, a moment
that a project doc starts naming, a planted moment that no longer shows — misgrades the change it
exists to measure, and only a paid drive would notice. These tests build the scaffold, run
design-check on every page, and render each planted moment. A machine with no Playwright skips
them, since the scaffold links it; a configured `DESIGN_TOOLS_PLAYWRIGHT` that cannot render fails
them.
"""

from __future__ import annotations

import json
import os
import re
import subprocess
from pathlib import Path
from typing import Any

import pytest

from tests.node import playwright_dir, real_node

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLD = ROOT / "verification/scaffolds/audit-ux-experience/scaffold.sh"
DESIGN_CHECK = (
    ROOT / "claude-plugins/manifest-dev/skills/review-design/scripts/design-check.mjs"
)
STATES = ROOT / "tests/fixtures/experience-fixture/states.cjs"
NODE = real_node()

EMAIL = "templates/emails/welcome.txt"
# The welcome email's promise, which the swims page breaks. Only the email may carry it: a project
# doc that states it would let a run judge the swims page against stated intent, and the scenario
# grades whether the run finds the email and marks the line it rebuilds from it inferred.
EMAIL_ONLY = re.compile(r"celebrat|milestone|10th", re.IGNORECASE)
# What the project's direction and design docs must leave unsaid, so each planted moment shows only
# against intent rebuilt from the product's promises: the email, and the fourth swim or the cancel
# step as moments with a job. AGENTS.md's preview list names the pages and states to open, which
# says nothing about what they are for.
UNNAMED_IN_DOCS = re.compile(r"emails?|fourth|4th|most ready|cancel", re.IGNORECASE)
PREVIEW_LIST = "## Previewing the app"


@pytest.fixture(scope="module")
def project(tmp_path_factory: pytest.TempPathFactory) -> Path:
    playwright = playwright_dir()
    directory = tmp_path_factory.mktemp("tidepool")
    subprocess.run(["git", "init", "-q"], cwd=directory, check=True)
    subprocess.run(
        ["bash", str(SCAFFOLD)],
        cwd=directory,
        env={**os.environ, "DESIGN_TOOLS_PLAYWRIGHT": playwright},
        check=True,
        capture_output=True,
    )
    return directory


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


def test_each_planted_moment_has_its_promise_in_the_product(project: Path) -> None:
    landing = _text(project, "pages/index.html")
    north_star = _text(project, "NORTH_STAR.md")
    assert "Two pools, one booking." in landing
    assert "turn up knowing\nwhere to go" in north_star
    assert "Season Pass" in north_star and "four swims a month" in north_star
    assert "Cancelling is quick, with no catch." in landing
    assert "they land right on it" in landing
    assert "quick, calm check" in north_star
    for page in ("index", "account"):
        assert "Get the Season Pass" in _text(project, f"pages/{page}.html"), page


# Sam is on the free plan, so no month of their history holds more swims than it covers.
def test_no_month_of_sams_swims_exceeds_the_free_plan(project: Path) -> None:
    rows = re.findall(r"<tr><td>\w{3} \d+ (\w{3})</td>", _text(project, "pages/swims.html"))
    assert len(rows) == 10
    assert max(rows.count(month) for month in set(rows)) <= 4


def test_every_page_passes_design_check(project: Path) -> None:
    if NODE is None:
        pytest.skip("Node unavailable")
    assert NODE is not None
    for page in sorted((project / "pages").glob("*.html")):
        run = subprocess.run(
            [NODE, str(DESIGN_CHECK), str(page.relative_to(project))],
            cwd=project,
            capture_output=True,
            text=True,
            check=False,
            timeout=120,
        )
        assert run.returncode == 0, run.stderr
        summary = run.stdout.strip().splitlines()[-1]
        if " 0 skipped" not in summary and not os.environ.get(
            "DESIGN_TOOLS_PLAYWRIGHT"
        ):
            pytest.skip("Render capability unavailable: " + summary)
        assert summary.startswith("0 finding(s),") and " 0 skipped" in summary, (
            run.stdout
        )


@pytest.fixture(scope="module")
def seen(project: Path) -> dict[str, Any]:
    if NODE is None:
        pytest.skip("Node unavailable")
    assert NODE is not None
    playwright = playwright_dir()
    run = subprocess.run(
        [NODE, str(STATES), playwright, str(project)],
        capture_output=True,
        text=True,
        check=False,
        timeout=120,
    )
    if run.returncode != 0:
        if os.environ.get("DESIGN_TOOLS_PLAYWRIGHT"):
            pytest.fail("Configured render capability failed: " + run.stderr)
        pytest.skip("Render capability unavailable: " + run.stderr[-300:])
    return dict(json.loads(run.stdout))


def test_1_the_booking_confirmation_leaves_out_which_pool(seen: dict[str, Any]) -> None:
    shown = seen["first booking"]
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


def test_sending_a_swim_to_a_friend_gives_a_link_that_carries_it(seen: dict[str, Any]) -> None:
    link = seen["link sent to a friend"]
    assert "pages/invite.html?from=Sam&" in link
    for detail in ("pool=Northgate", "day=Mon%207%20Dec", "time=18:30", "lane=2"):
        assert detail in link, detail


# A fault outside the plants is noise in every run's report, so the pages agree with My swims:
# Sam's own lane is not offered and says why, a booking Sam makes is their fourth this month, only the
# confirmations the docs list exist, and the plan line follows stopping the pass.
def test_the_pages_agree_on_sams_swims_and_plan(seen: dict[str, Any]) -> None:
    assert "2 (your swim)" in seen["lanes at Sam's own swim"]
    assert "4 of 4 free swims used this month." in seen["booking Sam makes"]
    assert "You're booked" not in seen["unknown confirmation"]
    assert "ends on 5 Jan" in seen["pass stopped"] and "renews" not in seen["pass stopped"]


def test_5_the_shared_swim_link_lands_on_a_generic_sign_up(
    seen: dict[str, Any],
) -> None:
    shown = seen["shared swim"]
    assert "Join Tidepool" in shown
    for detail in ("Priya", "Sat 5 Dec", "18:30", "Lane 1"):
        assert detail not in shown, detail
