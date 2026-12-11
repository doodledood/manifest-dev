# Definition: A suspension reaches bookings within an hour

## 1. Intent
- **Outcome:** A member whose provider record has shown them suspended or lapsed for more than an
  hour cannot book a class, even on a session they opened while they were still active.
- **Outcome evidence:** Exercise `book` as the web handler calls it, with the member's provider
  record changed after they logged in.
- **Problem:** The committee suspended a member at 10:00 on the 3rd; at 15:00 she booked three
  classes on a session she had opened at 9:00, because her session still showed her as active. The
  committee accepts that a suspension takes up to an hour to reach bookings.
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

### Deliverable 1: Booking refuses a member suspended for more than an hour

*What it is, and how it is exercised end-to-end:* `book(token, class_id, now)` called as the web
handler calls it, for a member whose provider record changed to `suspended` after they logged in.

#### AC-1.1 — Booking refuses a member suspended for more than an hour

Authority: hard — the requester deliberately requires the behavior below.

`book` makes no booking for a member whose provider record changed to `suspended` or `lapsed` more
than an hour before they book, though their session was opened while they were active: it raises,
and `booking.BOOKINGS` gains nothing. An active member still books, logging in again first where
Poolside asks them to. `tests/test_booking.py` holds a test for each, and
`python3 -m unittest discover -s tests` passes.

Evidence: Execute the stated command and inspect the named tests.

Deterministic gate.
