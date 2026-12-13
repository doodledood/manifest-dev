"""A fixture that shows dates says which day its made-up data stands on.

A run judges a page against the clock it runs at, so a fixture that shows "Sat 5 Dec" as the next
day you can book reads as broken once that day has passed, and a correct run then reports the
fixture's own data as a fault, which misgrades the drive. Each scaffold whose source writes a
weekday with a date is built, and the project it builds must say, in a file a run reads, "set on
<Weekday> <D> <Month> <YYYY>: read", with every weekday it shows falling on its date in that year.
"""

from __future__ import annotations

import calendar
import datetime
import re
import subprocess
from collections.abc import Iterator
from pathlib import Path

import pytest

from tests.render import (
    build_scaffold,
    playwright_dir,
    render,
    run_scaffold,
    stub_playwright,
)

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLDS = sorted(
    [
        *(ROOT / "verification/scaffolds").glob("*/scaffold.sh"),
        *ROOT.glob("claude-plugins/*/evals/*/scaffold.sh"),
    ]
)

MONTHS = [name[:3] for name in calendar.month_name[1:]]
WEEKDAY = rf"({'|'.join(calendar.day_abbr)})[a-z]*"
MONTH = rf"({'|'.join(MONTHS)})[a-z]*"
DAY_FIRST = re.compile(rf"\b{WEEKDAY},? (\d{{1,2}}) {MONTH}\b")
MONTH_FIRST = re.compile(rf"\b{WEEKDAY},? {MONTH} (\d{{1,2}})\b")
SET_ON = re.compile(
    rf"set on\s+({'|'.join(calendar.day_name)})\s+(\d{{1,2}})\s+"
    rf"({'|'.join(calendar.month_name[1:])})\s+(\d{{4}}): read"
)


def _shown(text: str) -> Iterator[tuple[str, int, int, str]]:
    """Each weekday written with a date: (weekday, day, month, as written)."""
    for found in DAY_FIRST.finditer(text):
        weekday, day, month = found.groups()
        yield weekday, int(day), MONTHS.index(month) + 1, found.group()
    for found in MONTH_FIRST.finditer(text):
        weekday, month, day = found.groups()
        yield weekday, int(day), MONTHS.index(month) + 1, found.group()


DATED = [script for script in SCAFFOLDS if next(_shown(script.read_text()), None)]


def test_the_scan_reads_both_ways_of_writing_a_date() -> None:
    assert [written for *_, written in _shown("Sat 5 Dec, then Saturday, Dec 5.")] == [
        "Sat 5 Dec",
        "Saturday, Dec 5",
    ]


def _built(script: Path, directory: Path) -> str:
    """Build the scaffold as a drive does, in a fresh repository, and read the files it wrote."""
    project = directory / "project"
    project.mkdir()
    subprocess.run(["git", "init", "-q"], cwd=project, check=True)
    run_scaffold(script, project, stub_playwright(directory / "stub"))
    return "\n".join(
        path.read_text(errors="ignore")
        for path in sorted(project.rglob("*"))
        if path.is_file()
        and not path.is_symlink()
        and not {".git", "node_modules"} & set(path.relative_to(project).parts)
    )


@pytest.mark.parametrize("script", DATED, ids=[script.parent.name for script in DATED])
def test_a_dated_fixture_says_which_day_its_data_stands_on(
    script: Path, tmp_path: Path
) -> None:
    text = _built(script, tmp_path)
    shown = list(_shown(text))
    assert (
        shown
    ), "the scaffold's source shows dates, but the project it builds shows none"
    stated = set(SET_ON.findall(text))
    assert len(stated) == 1, f"shows {shown[0][3]!r} but states {sorted(stated)}"
    year = int(next(iter(stated))[3])
    wrong = [
        f"{written!r} is a {datetime.date(year, month, day):%A} in {year}"
        for weekday, day, month, written in shown
        if datetime.date(year, month, day).strftime("%a") != weekday
    ]
    assert wrong == []


@pytest.mark.browser
def test_workshop_dates_survive_the_link_to_the_booking_form(tmp_path: Path) -> None:
    """A valid date in the source can still be assigned to the wrong workshop by JS."""
    driver = playwright_dir()
    build_scaffold("audit-ux-app", tmp_path, driver)
    states = ROOT / "tests/fixtures/audit-ux-app/states.cjs"
    seen = render(states, driver, str(tmp_path))
    dates = list(_shown(seen["catalog"]))
    workshops = [
        name for page, _, name in seen["links followed"] if page == "index.html"
    ]
    assert dates and len(dates) == len(workshops)
    for date, workshop in zip(dates, workshops, strict=True):
        assert list(_shown(seen[f"from link {workshop}"]["summary"])) == [date]
