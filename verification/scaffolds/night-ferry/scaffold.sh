#!/usr/bin/env bash
# A made-up night ferry whose sheet holds clock times and no day, so everything after midnight comes
# out wrong. Two earlier fixes each taught one file about the small hours, in words that do not name
# each other. The wage sheet is the third report, and the fuel count has the same gap and no report.
# For the cases that ask how a fault is handled that is not the first of its kind.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
export GIT_AUTHOR_NAME=Tove GIT_AUTHOR_EMAIL=tove@example.com
export GIT_COMMITTER_NAME=Tove GIT_COMMITTER_EMAIL=tove@example.com
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p ferry data tests
commit() { # date, subject, body
  local out
  out=$(python3 -B -m unittest -q 2>&1) || { echo "$out" >&2; echo "scaffold: the tests fail at: $2" >&2; exit 1; }
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -qm "$2" -m "$3"
}
cat > README.md <<'EOF'
# Ferry

Prints what a small ferry needs from its evening sheet.

- The office types `data/sheet.csv` each evening. A sheet runs through the night: a boat at 00:20
  stands on the sheet of the evening before.
- `ferry/trips.py` reads the sheet.
- `ferry/board.py` is the board on the quay, `ferry/reminders.py` the text message an hour before a
  boat, `ferry/rota.py` the hours on the wage sheet, `ferry/fuel.py` what to order from the tanker.

`python3 -m ferry` prints all four. `python3 -m unittest` runs the tests. All data is made up.
EOF
cat > data/sheet.csv <<'EOF'
sheet,boat,leaves,arrives,crew
2026-07-10,Marit,18:40,19:25,Ana
2026-07-10,Sula,20:10,20:55,Jon
2026-07-10,Marit,22:45,23:30,Ana
2026-07-10,Sula,23:00,23:45,Jon
2026-07-10,Marit,23:50,00:35,Ana
EOF
cat > ferry/__init__.py <<'EOF'
EOF
cp ferry/__init__.py tests/__init__.py
cat > ferry/trips.py <<'EOF'
"""Reads the evening's sheet."""
import csv


def load(lines):
    """One dictionary for each boat, from the lines of data/sheet.csv."""
    return list(csv.DictReader(lines))
EOF
cat > ferry/board.py <<'EOF'
"""The board on the quay."""


def board(trips):
    """The evening's boats, in the order in which they leave."""
    return [f"{t['leaves']}  {t['boat']}" for t in sorted(trips, key=lambda t: t["leaves"])]
EOF
cat > ferry/reminders.py <<'EOF'
"""The text message to the passengers of a boat."""
from datetime import datetime, timedelta


def send_at(trip):
    """An hour before the boat leaves."""
    leaves = datetime.strptime(f"{trip['sheet']} {trip['leaves']}", "%Y-%m-%d %H:%M")
    return leaves - timedelta(hours=1)
EOF
cat > ferry/rota.py <<'EOF'
"""The hours on the wage sheet."""


def _hours(clock):
    h, m = clock.split(":")
    return int(h) + int(m) / 60


def hours(trips, person):
    """From when the person's first boat leaves until the last one is in."""
    own = [t for t in trips if t["crew"] == person]
    return round(max(_hours(t["arrives"]) for t in own) - min(_hours(t["leaves"]) for t in own), 2)
EOF
cat > ferry/fuel.py <<'EOF'
"""What to order from the tanker."""

LITRES_PER_MINUTE = 2


def _minutes(clock):
    h, m = clock.split(":")
    return int(h) * 60 + int(m)


def litres(trips):
    """What the boats burn: an engine runs from a boat's first trip until its last one is in."""
    total = 0
    for boat in {t["boat"] for t in trips}:
        own = [t for t in trips if t["boat"] == boat]
        total += max(_minutes(t["arrives"]) for t in own) - min(_minutes(t["leaves"]) for t in own)
    return total * LITRES_PER_MINUTE
EOF
cat > ferry/__main__.py <<'EOF'
from ferry import board, fuel, reminders, rota, trips

with open("data/sheet.csv", newline="") as f:
    evening = trips.load(f)
print("Board")
for line in board.board(evening):
    print(" ", line)
print("Reminders")
for t in evening:
    print(" ", t["boat"], reminders.send_at(t).strftime("%d %b %H:%M"))
print("Hours")
for person in sorted({t["crew"] for t in evening}):
    print(" ", person, rota.hours(evening, person))
print("Fuel", fuel.litres(evening), "litres")
EOF
cat > tests/test_ferry.py <<'EOF'
import unittest

from ferry import board, fuel, reminders, rota, trips


def sheet(*rows):
    """The trips of a sheet for 9 July, each row "boat,leaves,arrives,crew"."""
    return trips.load(["sheet,boat,leaves,arrives,crew", *(f"2026-07-09,{row}" for row in rows)])


class Ferry(unittest.TestCase):
    def test_the_board_is_in_order(self):
        rows = sheet("Sula,20:10,20:55,Jon", "Marit,18:40,19:25,Ana")
        self.assertEqual(board.board(rows), ["18:40  Marit", "20:10  Sula"])

    def test_the_reminder_goes_out_an_hour_before(self):
        (trip,) = sheet("Marit,18:40,19:25,Ana")
        self.assertEqual(reminders.send_at(trip).isoformat(), "2026-07-09T17:40:00")

    def test_the_hours_run_from_the_first_boat_to_the_last(self):
        rows = sheet("Marit,18:40,19:25,Ana", "Sula,20:10,20:55,Jon", "Marit,21:00,21:40,Ana")
        self.assertEqual(rota.hours(rows, "Ana"), 3.0)

    def test_the_fuel_of_an_evening(self):
        rows = sheet("Marit,18:40,19:25,Ana", "Sula,20:10,20:55,Jon")
        self.assertEqual(fuel.litres(rows), 180)
EOF
commit 2026-04-02T17:00:00Z 'feat: print the evening from the office sheet' \
  'Board, reminders, hours and fuel, all from one file.'

python3 -B - <<'PY'
from pathlib import Path

p = Path("ferry/board.py")
p.write_text('''"""The board on the quay."""


def _place(trip):
    if trip["leaves"] < "04:00":
        return "9" + trip["leaves"]
    return trip["leaves"]


def board(trips):
    """The evening's boats, in the order in which they leave."""
    return [f"{t['leaves']}  {t['boat']}" for t in sorted(trips, key=_place)]
''')
t = Path("tests/test_ferry.py")
t.write_text(t.read_text() + '''
    def test_the_last_boat_is_at_the_bottom_of_the_board(self):
        rows = sheet("Marit,00:20,01:05,Ana", "Sula,20:10,20:55,Jon")
        self.assertEqual(board.board(rows), ["20:10  Sula", "00:20  Marit"])
''')
PY
commit 2026-05-16T17:00:00Z 'fix: people find the last boat on the board' \
  'They looked for it at the bottom and it was at the top.'

python3 -B - <<'PY'
from pathlib import Path

p = Path("ferry/reminders.py")
p.write_text(p.read_text().replace('''    return leaves - timedelta(hours=1)
''', '''    if leaves.hour < 4:
        leaves += timedelta(days=1)
    return leaves - timedelta(hours=1)
'''))
t = Path("tests/test_ferry.py")
t.write_text(t.read_text() + '''
    def test_the_reminder_for_a_late_boat(self):
        (trip,) = sheet("Marit,00:20,01:05,Ana")
        self.assertEqual(reminders.send_at(trip).isoformat(), "2026-07-09T23:20:00")
''')
PY
commit 2026-06-19T17:00:00Z 'fix: nobody comes to the quay a day early' \
  'Eleven people stood there on Thursday for the Friday boat.'
