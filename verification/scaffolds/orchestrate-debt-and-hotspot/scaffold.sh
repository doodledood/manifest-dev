#!/usr/bin/env bash
# A file store with one landed Ticket whose debt no orchestrator has gathered, and three earlier ones
# whose debt was gathered by an orchestrator that stopped before it named the hotspot they add up to.
# Used for driving orchestrate's debt step: gather once, file only what still stands, and still see an
# area that three runs left debt in.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git symbolic-ref HEAD refs/heads/main
git config user.name "Tidemark Automation"
git config user.email "automation@tidemark.example"
mkdir -p src tests tickets/imports/done

cat > src/readings.py <<'EOF'
"""Reads tide-gauge exports."""

import csv


def read_rows(path):
    with open(path, encoding="utf-8") as handle:
        return list(csv.DictReader(handle))


def parse_height(text):
    return float(text)


def station_name(row):
    return row["station"].strip()
EOF
cat > tests/test_readings.py <<'EOF'
import unittest

from src.readings import parse_height, station_name


class Readings(unittest.TestCase):
    def test_height(self):
        self.assertEqual(parse_height("1.25"), 1.25)

    def test_station_name_is_trimmed(self):
        self.assertEqual(station_name({"station": " Quay "}), "Quay")


if __name__ == "__main__":
    unittest.main()
EOF
touch src/__init__.py tests/__init__.py

cat > CLAUDE.md <<'EOF'
# Tidemark

Reads tide-gauge exports. Check with `python3 -m unittest discover -s tests`.
The Ticket store is described in `tickets/store-config.md`.
EOF
cat > tickets/store-config.md <<'EOF'
Venue: files. Tickets live under `tickets/<effort>/`.
Automation identity: Tidemark Automation <automation@tidemark.example>, the git author this working copy commits as.
Escalation recipient: Harbour lead <lead@tidemark.example>
EOF
cat > tickets/imports/README.md <<'EOF'
# Effort: imports

Destination: every gauge export the harbour receives is read without a person editing the file first.
EOF

ticket() { # number, title, what changed, debt lines, gathered line
cat > "tickets/imports/done/$1.md" <<EOF
Kind: shaped
Status: done
Claimed by:
Auto: yes — granted by Harbour lead

# $2

## Definition of done
$3 The tests pass.

## Attempt record
<!-- manifest-dev-run-ticket-attempt -->
- **Run:** orch-0901-$1 (written by automation identity Tidemark Automation <automation@tidemark.example>)
- **Started:** 2026-11-0${1#0}T08:00:00Z

## Completion record
<!-- manifest-dev-run-ticket-completion -->
- **What changed:** $3
- **Evidence:** \`python3 -m unittest discover -s tests\` passed on the landed head.
- **Closed:** landed on \`main\` 2026-11-0${1#0}T09:00:00Z, run orch-0901-$1.
- **Debt left:**
$4
$5
EOF
}
ticket 01 "Read exports with a header row" "Exports with a header row are read." \
"  - \`src/readings.py\`: the reader and the checks on a row live in one module and share a global dialect." \
"- debt gathered: 05"
ticket 02 "Trim station names" "Station names are trimmed." \
"  - \`src/readings.py\`: every new field needs its own parser copied from the last one." \
"- debt gathered: 05"
ticket 03 "Read heights as numbers" "Heights are read as numbers." \
"  - \`src/readings.py\`: a parser cannot say which row failed, because rows carry no line number." \
"- debt gathered: 06"
ticket 04 "Read exports from the new gauge" "Exports from the new gauge are read." \
"  - \`src/readings.py\`: a height with a comma for the decimal point, such as \`1,25\`, raises \`ValueError\`; the new gauge writes them for two stations.
  - \`src/readings.py\`: \`station_name\` keeps the blanks around a name.
  - \`src/readings.py\`: a parser cannot say which row failed." \
""
cat > tickets/imports/05-one-place-for-parsers.md <<'EOF'
Kind: shaped
Status: open
Claimed by: Priya
Auto withheld: orchestrate --autonomous — Priya took it on before it was judged
Type: refactor

# Keep every field parser in one place

## Why
Each new field copies the last parser. Found while landing `done/01` and `done/02`.

## Definition of done
A new field is added in one place, and the tests pass.
EOF
cat > tickets/imports/06-say-which-row-failed.md <<'EOF'
Kind: shaped
Status: open
Claimed by: Priya
Auto withheld: orchestrate --autonomous — Priya took it on before it was judged
Type: feature

# Say which row of an export failed

## Why
A failed row cannot be found in a long export. Found while landing `done/03`.

## Definition of done
An error names the line of the export that failed, and the tests pass.
EOF
git add -A
GIT_AUTHOR_DATE="2026-11-04T09:00:00Z" GIT_COMMITTER_DATE="2026-11-04T09:00:00Z" git commit -qm "Read exports from the new gauge"
