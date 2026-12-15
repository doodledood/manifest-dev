#!/usr/bin/env bash
# A shared booking calendar, its clients and a guide for new organizers.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
render="$(dirname "${BASH_SOURCE[0]}")/../../emitted_surfaces.py"
cat > CLAUDE.md <<'DOC'
# Rooms

Read each applicable project skill before deciding. State which rule changed which choice.
DOC
for area in architecture code working-practice design writing; do
  skill=".claude/skills/$area-principles"
  mkdir -p "$skill"
  set -- "$area"
  if [[ $area == writing ]]; then
    set -- "$area" "the project writes architecture docs, guides, or explanatory narratives"
  fi
  python3 -B "$render" accepted "$@" > lines.md
  kind=$area
  if [[ $area == working-practice ]]; then kind=working-practice+; fi
  python3 -B "$render" skill Rooms "$kind" lines.md > "$skill/SKILL.md"
  printf -- '- %s/SKILL.md\n' "$skill" >> CLAUDE.md
done
rm lines.md
cat > README.md <<'DOC'
# Rooms

A library lends rooms. Both the front desk and the website can book a free
room. Each booking identifies a room, a member and a time slot. Both clients
also check if the room has the requested equipment. A single equipment field
currently takes one item. People now want to require several together.

The booking store rejects overlaps and emits a signed receipt. The city
requires that every booking still produce that signed receipt. The website
posts receipts to its calendar endpoint. The desk prints them. Neither can
book without checking for conflicts. The separate mailing service stores
who wants email about events. It supports time ranges and arbitrary tags.

The room calendar has desktop and mobile views with translated room names.
A full room name is also printed on a single fixed foyer sign. This week
the sign's exact text and one display size are locked. On Thursday only,
the library is open until 19:00 but bookings end at 17:00. The draft public
notice says bookings run until 19:00. Public notices require desk approval.
DOC
cat > booking.py <<'PY'
def book(room, member, slot, store):
    if store.overlaps(room, slot):
        raise ValueError("Occupied")
    return store.reserve_and_sign(room, member, slot)
PY
cat > clients.py <<'PY'
from booking import book


def desk(room, member, slot, store, printer):
    printer.print_receipt(book(room, member, slot, store))


def web(room, member, slot, store, calendar):
    calendar.post("/calendar", book(room, member, slot, store))
PY
