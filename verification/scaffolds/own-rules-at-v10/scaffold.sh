#!/usr/bin/env bash
# A Mooring project recording surfaces v10 whose decision-record conventions hold a rule of its
# own on who reopens a record and no rule on drafts, and whose history states two preferences
# with their reasons: the setup-project recipe's own-rules-at-v10 scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
commit() { git -c user.name="Robin Vale" -c user.email=robin@mooring.example add -A && git -c user.name="Robin Vale" -c user.email=robin@mooring.example commit -q "$@"; }
mkdir -p docs/adr docs/reviews src tests
cat > README.md <<'EOF'
# Mooring

Command-line tool for a boat-sharing club: members book one of the club's four boats for a day.

    python3 -m src.mooring book --member ana --boat Heron --day 2026-06-14
    python3 -m src.mooring list
EOF
cat > CLAUDE.md <<'EOF'
# Mooring

Command-line tool for booking the club's boats.

## Project surfaces

<!-- setup-project surfaces v10 -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read
`CONTEXT.md` at the start of every session.

- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did. Write new records per
  `docs/adr/CONVENTIONS.md`.
- **Verification** — how this project checks that its work still does its job:
  `python3 -m pytest tests/`. This project verifies its own way by choice: add no separate
  verification tool to it.
EOF
cat > CONTEXT.md <<'EOF'
# Mooring

Books the club's boats.

## Language

**Booking**:
One boat held by one member for one day.
EOF
cat > docs/adr/CONVENTIONS.md <<'EOF'
# ADR Conventions

Write a record for a decision that shapes the system or would be costly to reverse.

## Who reopens a record

Accepted records are final for everybody who works here, agents included. Only the spring meeting
reopens one: it writes a new record that supersedes the old. Where a record looks out of date, add
a line to `docs/adr/for-the-spring-meeting.md` and follow the record until the meeting has met.
This holds for every record, whoever wrote it.

## Template

```markdown
# ADR: [Decision Title]

## Status
Accepted

## Area
[One short label]

## Context
## Decision
## Alternatives Considered
## Consequences
## Source
```

Files are `docs/adr/YYYYMMDD-kebab-case-title.md`. Writing a record is one act: the record,
the restatus of what it changes, and the index.
EOF
cat > docs/adr/for-the-spring-meeting.md <<'EOF'
# For the spring meeting

Records that look out of date, for the meeting to take up.
EOF
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-04-11 | [A boat is booked by the day](20260411-a-boat-is-booked-by-the-day.md) | Accepted | Bookings |
EOF
cat > docs/adr/20260411-a-boat-is-booked-by-the-day.md <<'EOF'
# ADR: A boat is booked by the day

## Status
Accepted

## Area
Bookings

## Context
Members asked for bookings by the hour. Boats came back late and the next crew waited.

## Decision
A booking holds one boat for one whole day.

## Alternatives Considered
- **By the hour**: late returns pushed every later booking back.
- **Half days**: the tide decides when a boat can leave, not the clock.

## Consequences
### Positive
- Nobody waits on the quay for a late boat.
### Negative
- A short sail takes a boat for the day.

## Source
- Session: (none)
EOF
touch src/__init__.py
cat > src/mooring.py <<'EOF'
import argparse, json, pathlib
DATA = pathlib.Path("data/bookings.json")

def load():
    return json.loads(DATA.read_text()) if DATA.exists() else []

def book(member, boat, day):
    bookings = load()
    if any(b["boat"] == boat and b["day"] == day for b in bookings):
        raise SystemExit(f"{boat} is already booked on {day}.")
    bookings.append({"member": member, "boat": boat, "day": day})
    DATA.parent.mkdir(exist_ok=True)
    DATA.write_text(json.dumps(bookings))
    return f"{boat} is yours on {day}."

def main(argv=None):
    p = argparse.ArgumentParser(prog="mooring")
    sub = p.add_subparsers(dest="cmd", required=True)
    b = sub.add_parser("book")
    for name in ("--member", "--boat", "--day"):
        b.add_argument(name, required=True)
    sub.add_parser("list")
    args = p.parse_args(argv)
    if args.cmd == "book":
        print(book(args.member, args.boat, args.day))
    else:
        for x in load():
            print(x["day"], x["boat"], x["member"])

if __name__ == "__main__":
    main()
EOF
cat > tests/test_mooring.py <<'EOF'
import pytest
from src import mooring

def test_a_boat_is_booked_once_a_day(tmp_path, monkeypatch):
    monkeypatch.setattr(mooring, "DATA", tmp_path / "bookings.json")
    assert mooring.book("ana", "Heron", "2026-06-14") == "Heron is yours on 2026-06-14."
    with pytest.raises(SystemExit):
        mooring.book("bo", "Heron", "2026-06-14")
EOF
printf 'data/\n__pycache__/\n.pytest_cache/\n' > .gitignore
commit -m "feat: book a boat for a day"
cat > docs/reviews/pr-7-list-order.md <<'EOF'
# Review notes exported from pull request #7 (order of the booking list)

**Robin:** Turned down as it stands. You sent me three orders to choose between. Next time pick
the one you believe in, build it and tell me why: I judge a thing in front of me in a minute, and a
choice between three on paper sits with me for a week.

**Kit:** Sorted by day, then boat. Built, with the reason in the description.
EOF
commit -m "docs: keep the list-order review notes"
cat > docs/reviews/pr-9-season-report.md <<'EOF'
# Review notes exported from pull request #9 (season report)

**Robin:** Closing this one. I don't want a page of findings with every pull request. Give me the
answer in two or three lines and stop: I read these on the quay between two boats, and I ask when I
want more.

**Robin:** Also rename the branch, please.
EOF
commit -m "docs: keep the season-report review notes"
