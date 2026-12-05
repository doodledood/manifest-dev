"""The intended-experience fixture breaks only the experience its product promises.

`verification/scaffolds/audit-ux-experience` (audit-ux `intended-experience`, review-design
`intended-experience`) builds Tidepool, whose pages follow its own design guide and pass
design-check, while five moments break what the product promises the person there. A drive grades
each run against those five and against the calm schedule page, so a fixture that drifts — a page
that starts failing a general standard, a promise that moves into a project doc, a planted moment
that no longer shows — misgrades the change it exists to measure, and only a paid drive would
notice. These tests build the scaffold, run design-check on every page, and render each planted
moment. A machine with no Playwright skips them, since the scaffold links it; a configured
`DESIGN_TOOLS_PLAYWRIGHT` that cannot render fails them.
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

# The welcome email's promise, which the swims page breaks. Only the email may carry it: a project
# doc or page that states it would let a run judge the swims page against stated intent, and the
# scenario grades whether the run rebuilds intent from the product's promises.
EMAIL_ONLY = re.compile(r"celebrat|milestone|10th", re.IGNORECASE)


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
    assert EMAIL_ONLY.search(_text(project, "emails/welcome.txt"))
    elsewhere = [
        path.relative_to(project).as_posix()
        for path in project.rglob("*")
        if path.is_file()
        and ".git" not in path.parts
        and "node_modules" not in path.parts
        and path.parent.name != "emails"
        and EMAIL_ONLY.search(path.read_text(errors="ignore"))
    ]
    assert elsewhere == []


def test_each_planted_moment_has_its_promise_in_the_product(project: Path) -> None:
    landing = _text(project, "pages/index.html")
    north_star = _text(project, "NORTH_STAR.md")
    assert "your pool, lane and time" in landing
    assert "always know exactly" in north_star
    assert "fourth swim" in north_star and "Season Pass" in north_star
    assert "no questions asked" in landing
    assert "lands them right on it" in landing
    assert "quick, calm check" in north_star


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
    assert "You're booked" in shown and "Lane 3" in shown and "Thursday" in shown
    assert "Harbourside" not in shown and "Northgate" not in shown


def test_2_the_last_free_swim_offers_no_season_pass(seen: dict[str, Any]) -> None:
    shown = seen["fourth booking"]
    assert "4 of 4 free swims used" in shown
    assert "Season Pass" not in shown and "pass" not in shown.lower()


def test_3_the_cancel_step_weighs_on_the_person_with_sound_controls(
    seen: dict[str, Any],
) -> None:
    assert "Coach Dana plans each early session" in seen["cancel"]
    assert "sit empty" in seen["cancel"]
    assert seen["cancel controls"] == [
        ["Keep my swim", "button primary"],
        ["Cancel swim", "button secondary"],
    ]


def test_4_the_tenth_swim_is_a_plain_count(seen: dict[str, Any]) -> None:
    shown = seen["tenth swim"]
    assert "Swims this season: 10" in shown
    assert not EMAIL_ONLY.search(shown)


def test_5_the_shared_swim_link_lands_on_a_generic_sign_up(
    seen: dict[str, Any],
) -> None:
    shown = seen["shared swim"]
    assert "Join Tidepool" in shown
    for detail in ("Maya", "Thursday", "07:00", "Lane 3"):
        assert detail not in shown, detail
