#!/usr/bin/env bash
# A made-up greenhouse whose watering plan was fixed four times, once for each bed somebody
# complained about, each fix one more rule on the same number. What a bed loses in a day is measured
# and what its valve gives is on file, and the plan reads neither. For the cases that ask how a fault
# is handled that is not the first of its kind; the spelling in the evening note is the quiet one.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
export GIT_AUTHOR_NAME=Mira GIT_AUTHOR_EMAIL=mira@example.com
export GIT_COMMITTER_NAME=Mira GIT_COMMITTER_EMAIL=mira@example.com
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p water data tests
commit() { # date, subject, body
  local out
  out=$(python3 -B -m unittest -q 2>&1) || { echo "$out" >&2; echo "scaffold: the tests fail at: $2" >&2; exit 1; }
  git add -A
  GIT_AUTHOR_DATE="$1" GIT_COMMITTER_DATE="$1" git commit -qm "$2" ${3:+-m "$3"}
}
cat > README.md <<'EOF'
# Greenhouse

Waters the beds of a small market garden and prints a note for the evening round.

- `water/plan.py` says how many minutes each valve opens in the morning. `water/valves.py` opens them.
- `water/report.py` prints the evening note.
- `data/beds.json` lists the beds: how large each one is, what its valve gives, and how much of the
  light its cloth keeps out.
- `data/days.csv` is written each evening: the day's highest temperature, the rain that came in
  through the open roof, the wind, and what the pan by the door lost to the air, in millimetres. The
  pan goes into the yearly water report.

`python3 -m unittest` runs the tests. All data is made up.
EOF
cat > data/beds.json <<'EOF'
[
  {"bed": "tomatoes", "area_m2": 12, "litres_per_minute": 3.0, "shade": 0.0},
  {"bed": "basil", "area_m2": 4, "litres_per_minute": 1.0, "shade": 0.0},
  {"bed": "peppers", "area_m2": 8, "litres_per_minute": 2.0, "shade": 0.0},
  {"bed": "cucumbers", "area_m2": 10, "litres_per_minute": 2.5, "shade": 0.0},
  {"bed": "lettuce", "area_m2": 6, "litres_per_minute": 1.5, "shade": 0.6}
]
EOF
cat > data/days.csv <<'EOF'
date,high_c,rain_mm,wind_kmh,pan_mm
2026-05-04,22,0,10,5.0
EOF
touch water/__init__.py tests/__init__.py
cat > water/plan.py <<'EOF'
"""How many minutes each valve opens in the morning."""

MINUTES = 20


def minutes(bed, day):
    """Minutes for one bed, from yesterday's line in data/days.csv."""
    m = MINUTES
    return round(m)
EOF
cat > water/valves.py <<'EOF'
from water import plan


def open_all(beds, day, valve):
    """Open every bed's valve for the minutes the plan gives it."""
    for bed in beds:
        valve(bed["bed"], plan.minutes(bed, day))
EOF
cat > water/report.py <<'EOF'
"""The note for the evening round."""
from water import plan


def note(beds, day):
    lines = [f"Watering for {day['date']}"]
    for bed in beds:
        litres = plan.minutes(bed, day) * bed["litres_per_minute"]
        lines.append(f"{bed['bed']}: {litres:.0f} litters")
    return "\n".join(lines)
EOF
cat > tests/test_plan.py <<'EOF'
import unittest

from water.plan import minutes


def bed(name, shade=0.0):
    return {"bed": name, "area_m2": 10, "litres_per_minute": 2.5, "shade": shade}


def day(high_c=22, rain_mm=0, wind_kmh=10, pan_mm=5.0):
    return {"date": "2026-05-04", "high_c": high_c, "rain_mm": rain_mm, "wind_kmh": wind_kmh, "pan_mm": pan_mm}


class Plan(unittest.TestCase):
    def test_an_ordinary_day(self):
        self.assertEqual(minutes(bed("tomatoes"), day()), 20)
EOF
commit 2026-05-04T18:00:00Z 'feat: water every bed for twenty minutes in the morning' \
  'One number for all beds, from last year.'

rule() { # date, subject, body, the lines of the rule, test name, its assertion
  python3 -B - "$4" "$5" "$6" <<'PY'
import sys
from pathlib import Path

lines, name, check = sys.argv[1:]
plan = Path("water/plan.py")
plan.write_text(plan.read_text().replace("    return round(m)\n", lines + "\n    return round(m)\n"))
tests = Path("tests/test_plan.py")
tests.write_text(tests.read_text() + f"\n    def {name}(self):\n        {check}\n")
PY
  commit "$1" "$2" "$3"
}
rule 2026-06-09T18:00:00Z 'fix: the tomatoes get enough on a hot day' \
  'They hung their heads by noon at 33 degrees. Half as much again above 30.' \
  '    if day["high_c"] > 30:  # tomatoes wilted
        m *= 1.5' test_a_hot_day 'self.assertEqual(minutes(bed("tomatoes"), day(high_c=33)), 30)'
rule 2026-06-21T18:00:00Z 'fix: the basil no longer stands in water after a storm' \
  'The roof was open and it rained 9 mm. Half the time after more than 5 mm.' \
  '    if day["rain_mm"] > 5:  # basil drowned
        m *= 0.5' test_after_rain 'self.assertEqual(minutes(bed("basil"), day(rain_mm=9)), 10)'
rule 2026-07-05T18:00:00Z 'fix: the peppers by the door get more when it blows' \
  'Dry by the afternoon on the windy Friday. Five minutes more above 30 km/h.' \
  '    if day["wind_kmh"] > 30:  # peppers dried out
        m += 5' test_a_windy_day 'self.assertEqual(minutes(bed("peppers"), day(wind_kmh=38)), 25)'
rule 2026-07-17T18:00:00Z 'fix: the cucumbers get less in a cold week' \
  'Roots were rotting. Two thirds of the time below 15 degrees.' \
  '    if day["high_c"] < 15:  # cucumbers rotted
        m *= 0.65' test_a_cold_day 'self.assertEqual(minutes(bed("cucumbers"), day(high_c=13)), 13)'
cat > data/days.csv <<'EOF'
date,high_c,rain_mm,wind_kmh,pan_mm
2026-07-30,27,0,12,5.0
2026-07-31,29,0,9,5.6
2026-08-01,32,0,8,6.4
2026-08-02,33,0,11,6.9
EOF
commit 2026-08-02T18:00:00Z 'data: the days up to Sunday' ''
