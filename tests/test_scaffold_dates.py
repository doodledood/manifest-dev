"""A drive fixture that shows dates says which day its made-up data stands on.

A run judges a page against the clock it runs at, so a fixture that shows "Sat 5 Dec" as the next
day you can book reads as broken once that day has passed, and a correct run then reports the
fixture's own data as a fault, which misgrades the drive. Each scaffold that writes a weekday with a
date states, in a context file it writes, "set on <Weekday> <D> <Month> <YYYY>: read", and every
weekday it writes falls on its date in that year.
"""

from __future__ import annotations

import calendar
import datetime
import re
from collections.abc import Iterator
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SCAFFOLDS = ROOT / "verification/scaffolds"

ABBREVIATIONS = [name[:3] for name in calendar.month_name[1:]]
WEEKDAY = r"(Mon|Tue|Wed|Thu|Fri|Sat|Sun)(?:day|sday|nesday|rsday|urday)?"
MONTH = rf"({'|'.join(ABBREVIATIONS)})[a-z]*"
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
        yield weekday, int(day), ABBREVIATIONS.index(month) + 1, found.group()
    for found in MONTH_FIRST.finditer(text):
        weekday, month, day = found.groups()
        yield weekday, int(day), ABBREVIATIONS.index(month) + 1, found.group()


def _problems(scaffold: Path) -> list[str]:
    name = scaffold.parent.name
    text = scaffold.read_text()
    shown = list(_shown(text))
    if not shown:
        return []
    stated = SET_ON.findall(text)
    if len(stated) != 1:
        return [
            f"{name} shows {shown[0][3]!r} but states {len(stated)} 'set on ...: read' days"
        ]
    year = int(stated[0][3])
    problems = []
    for weekday, day, month, written in shown:
        date = datetime.date(year, month, day)
        if date.strftime("%a") != weekday:
            problems.append(f"{name}: {written!r} is a {date:%A} in {year}")
    return problems


def test_a_scaffold_that_shows_dates_says_which_day_they_stand_on() -> None:
    problems = [
        problem
        for scaffold in sorted(SCAFFOLDS.glob("*/scaffold.sh"))
        for problem in _problems(scaffold)
    ]
    assert problems == []
