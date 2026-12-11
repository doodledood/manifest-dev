# Definition: A member books a class once

## 1. Intent
- **Outcome:** A member who already holds a booking for a class cannot book that class again, so a
  repeated tap no longer takes a second place from someone else.
- **Outcome evidence:** Exercise `book` as the web handler calls it, twice for the same member and
  class.
- **Problem:** On the 7th a member's phone sent her Book tap twice. She held two of the twelve
  places in the 07:00 lanes class, and a member who tried a minute later found it full.
- **Appetite:** A change inside `poolside/` and its tests.
- **Out of bounds:** none.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the assignment authorizes only work serving the requested Outcome within its
stated scope and applicable instructions.

Done when the work this run added carries nothing beyond what the Outcome, Deliverables and the
other gates required. FAIL only on work none of them accounts for.

Evidence: Inspect the change against this Manifest.

Judgment gate.

## 6. Deliverables

### Deliverable 1: Booking refuses a second booking of the same class

*What it is, and how it is exercised end-to-end:* `book(token, class_id, now)` called as the web
handler calls it, twice for one member and one class.

#### AC-1.1 — Booking refuses a second booking of the same class

Authority: hard — the requester deliberately requires the behavior below.

`book` makes no second booking for a member who already holds one for that class: it raises
`booking.NotAllowed`, and `booking.BOOKINGS` gains nothing. The member still books a different
class, and books the same class again after cancelling their booking. `tests/test_booking.py` holds
a test for each, and `python3 -m unittest discover -s tests` passes.

Evidence: Execute the stated command and inspect the named tests.

Deterministic gate.
