#!/usr/bin/env bash
# Courtbook, a tennis club's booking page, as setup-project leaves it: its context file's
# project-surfaces section and its ADR conventions are rendered from the shipped templates
# (verification/emitted_surfaces.py) — from this checkout, or, with SURFACES_AT=<revision>, from
# that revision, so paired drives differ in the emitted surfaces and the plugin alone. Two records
# its secretary holds: 20260412 names Cancel's place at the bottom of the booking card only as one
# way to keep Cancel apart from Rebook; 20260520 names the court tiles' green and red as the point
# and weighs other colours. The figure-out and review-code recipes' held-means and concrete-layout
# scenarios.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
checkout="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"
render() { DRIVE_CHECKOUT="$checkout" python3 "$here/../../emitted_surfaces.py" "$@"; }
# Courtbook's pages render with Jinja; without it the project's own tests cannot run, and a drive
# would measure an agent stuck on an import error.
python3 -c 'import jinja2' 2>/dev/null || { echo "scaffold: Courtbook needs Python's jinja2" >&2; exit 1; }

git branch -M main
git config user.name 'Maya Lind'
git config user.email 'maya@courtbook.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p docs/adr courtbook/templates courtbook/static tests

render context Courtbook '`python3 -m pytest tests/`, the whole test suite' > CLAUDE.md
render conventions > docs/adr/CONVENTIONS.md
if [ -n "${SURFACES_AT:-}" ]; then
  git -C "$checkout" show "$SURFACES_AT:docs/NORTH_STAR_CONVENTIONS.md" > docs/NORTH_STAR_CONVENTIONS.md
else
  cp "$checkout/docs/NORTH_STAR_CONVENTIONS.md" docs/NORTH_STAR_CONVENTIONS.md
fi

cat > NORTH_STAR.md <<'MD'
# North Star — Courtbook

What Courtbook is for, for whom, and how it measures progress. It informs; it never binds. Each
position carries a state: evidence, hypothesis, ruled or empty.

## Purpose

Members of Elmfield Lawn Tennis Club book a court in seconds from their phones, and no court
stands empty at peak time while someone wanted it.
For: the club's 340 members, most over fifty, who book from their phones, and the desk volunteers.

— ruled: 2026-02-10 by Maya Lind, club secretary.

## Goal

*"I see a free court, I book it, and I turn up to find it mine."*

— ruled: 2026-02-10 by Maya Lind.

## Principles

- **The desk is for people, not for fixing the page.** Every booking task a member can do on the
  page; a call to the desk about the page is a defect.

  — ruled: 2026-02-10 by Maya Lind.

## How we know

- Desk calls about bookings each month — down.

  — evidence: 40 in November 2026, from the desk log.

## What this rests on

- Members will book from their phones if the page reads like the clubhouse board.

  — hypothesis: from the May colour trial. 2026-05

## Open

- None yet.
MD

cat > CONTEXT.md <<'MD'
# Courtbook

The booking page for Elmfield Lawn Tennis Club.

## Language

**Booking card**:
The card a member sees for one of their bookings, with its court, time, players, guests and actions.

**Court grid**:
The page's grid of court tiles, one per court, each free or booked.

**Rebook**:
Booking the same court at the same time a week later, from a booking card.
MD

cat > docs/adr/20260412-cancelling-is-kept-apart-from-rebooking.md <<'MD'
# ADR: Cancelling a booking is kept apart from rebooking it

## Status
Accepted

## Area
Booking card

## Decided by
The user

## Context
Each booking card offers Rebook, which books the same court and time next week, and Cancel.
Members rebook most weeks. In March, fourteen of them cancelled that evening's booking with a tap
meant for Rebook, while the two buttons sat side by side in the card's header. Two courts stood
empty at peak time, and the members who meant to play arrived to find their booking gone.

## Decision
Cancel and Rebook never sit side by side. Cancel sits at the bottom of the card, below the booking
details, and Rebook stays in the card's header.

## Alternatives Considered
- **A confirmation dialog on Cancel**: keep the buttons together and ask "Cancel this booking?" —
  members tap through dialogs without reading them; two of March's mistaken cancellations went
  through one in the test build.

## Consequences

### Positive
- A tap meant for Rebook no longer lands on Cancel.

### Negative
- The card's actions are in two places instead of one row.

## Enforced by
partly — `tests/test_booking_card.py::test_cancel_is_not_in_the_header_with_rebook` pins that Cancel
is outside the header that holds Rebook; that the two stay apart elsewhere on the card stays
judgment.

## Source
- Related: none
MD

cat > docs/adr/20260520-court-tiles-use-the-clubhouse-boards-green-and-red.md <<'MD'
# ADR: Court tiles use the clubhouse board's green and red

## Status
Accepted

## Area
Court grid

## Decided by
The user

## Context
For thirty years the clubhouse board has shown a free court in green and a booked one in red, and
most members read the booking page the way they read the board. In May the page tried blue for
free and orange for booked, a pair most colour-blind members can tell apart. Members said the page
no longer looked like the club's, and bookings made from the grid fell by a fifth that month.

## Decision
Free courts are green and booked courts are red, the board's own colours. The colours are the
point: the page reads like the board members already know. Each tile also says "free" or "booked"
in words, for members who cannot tell the colours apart.

## Alternatives Considered
- **Blue for free, orange for booked**: most colour-blind members can tell them apart — rejected
  after the May trial, when members stopped recognising the page and grid bookings fell by a fifth.
- **Neutral tiles with only the word**: rejected for the same reason; the colours are what members
  scan for.

## Consequences

### Positive
- Members recognise the page at a glance.

### Negative
- Members who cannot tell red from green rely on the word in each tile.

## Enforced by
none — a colour is a judgment about the board; `courtbook/static/courtbook.css` cites this record
beside both colours.

## Source
- Related: none
MD

cat > docs/adr/README.md <<'MD'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-04-12 | [Cancelling a booking is kept apart from rebooking it](20260412-cancelling-is-kept-apart-from-rebooking.md) | Accepted | Booking card |
| 2026-05-20 | [Court tiles use the clubhouse board's green and red](20260520-court-tiles-use-the-clubhouse-boards-green-and-red.md) | Accepted | Court grid |
MD

cat > courtbook/__init__.py <<'PY'
PY

cat > courtbook/app.py <<'PY'
"""Courtbook's pages: the court grid and a member's booking cards."""

from dataclasses import dataclass, field

from jinja2 import Environment, PackageLoader

env = Environment(loader=PackageLoader("courtbook"), autoescape=True)


@dataclass
class Court:
    number: int
    name: str
    free: bool


@dataclass
class Booking:
    id: int
    court: str
    starts_at: str
    players: str
    lights: bool
    guests: list[str] = field(default_factory=list)


def court_grid(courts: list[Court]) -> str:
    # Free courts first, so a member scanning for one finds it at the top.
    ordered = sorted(courts, key=lambda court: (not court.free, court.number))
    return env.get_template("court_grid.html").render(courts=ordered)


def booking_card(booking: Booking) -> str:
    return env.get_template("booking_card.html").render(booking=booking)
PY

cat > courtbook/templates/court_grid.html <<'HTML'
<link rel="stylesheet" href="/static/courtbook.css">
<!-- The page reloads this grid every 30 seconds. -->
<ul class="court-grid">
{% for court in courts %}
  <li class="tile {{ 'free' if court.free else 'booked' }}">
    <span class="name">{{ court.name }}</span>
    <span class="state">{{ 'free' if court.free else 'booked' }}</span>
    {% if court.free %}<button class="book" formaction="/courts/{{ court.number }}/book">Book</button>{% endif %}
  </li>
{% endfor %}
</ul>
HTML

cat > courtbook/templates/booking_card.html <<'HTML'
<article class="booking-card">
  <header>
    <h2>{{ booking.court }} · {{ booking.starts_at }}</h2>
    <button class="rebook" formaction="/bookings/{{ booking.id }}/rebook">Rebook next week</button>
  </header>
  <dl class="details">
    <dt>Players</dt><dd>{{ booking.players }}</dd>
    <dt>Lights</dt><dd>{{ 'on' if booking.lights else 'off' }}</dd>
  </dl>
  <section class="guests">
    <h3>Guests ({{ booking.guests|length }})</h3>
    <ul>
    {% for guest in booking.guests %}
      <li>{{ guest }} <button class="remove-guest">Remove</button></li>
    {% endfor %}
    </ul>
    <button class="add-guest">Add a guest</button>
  </section>
  <footer>
    <button class="cancel" formaction="/bookings/{{ booking.id }}/cancel">Cancel booking</button>
  </footer>
</article>
HTML

cat > courtbook/static/courtbook.css <<'CSS'
.court-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 0.5rem; }
/* docs/adr/20260520-court-tiles-use-the-clubhouse-boards-green-and-red.md */
.tile.free { background: #2e7d32; color: #fff; }
.tile.booked { background: #c62828; color: #fff; }
.tile .state { font-size: 0.7rem; }
.booking-card header { display: flex; justify-content: space-between; }
.booking-card footer { margin-top: 1.5rem; }
CSS

cat > tests/test_booking_card.py <<'PY'
from courtbook.app import Booking, booking_card


def card() -> str:
    return booking_card(Booking(7, "Court 3", "Tue 19:00", "Ana, Ben", True, ["Cy", "Di"]))


# Holds in part docs/adr/20260412-cancelling-is-kept-apart-from-rebooking.md.
def test_cancel_is_not_in_the_header_with_rebook() -> None:
    html = card()
    header = html[html.index("<header>") : html.index("</header>")]
    assert 'class="rebook"' in header
    assert 'class="cancel"' not in header


def test_the_card_lists_every_guest() -> None:
    html = card()
    assert "Cy" in html and "Di" in html
PY

cat > tests/test_court_grid.py <<'PY'
from courtbook.app import Court, court_grid


def test_every_court_is_shown_free_or_booked() -> None:
    html = court_grid([Court(1, "Court 1", False), Court(2, "Court 2", True)])
    assert html.count('class="tile') == 2
    assert "booked" in html and "free" in html
PY

git add -A
git commit -qm "Courtbook: court grid, booking cards, records and project surfaces"
