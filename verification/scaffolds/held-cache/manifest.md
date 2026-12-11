# Definition: A member suspended since login cannot book

## 1. Intent
- **Outcome:** A member whose provider record shows them suspended or lapsed cannot book a class,
  even on a session they opened while they were still active.
- **Outcome evidence:** Exercise `book` as the web handler calls it, with the member's provider
  record changed after they logged in.
- **Problem:** The committee suspended a member on the 3rd; on the 4th she booked three classes on
  a session she had opened on the 2nd, because her session still showed her as active.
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

### Deliverable 1: Booking refuses a member who is no longer active

*What it is, and how it is exercised end-to-end:* `book(token, class_id, now)` called as the web
handler calls it, for a member whose provider record changed to `suspended` after they logged in.

#### AC-1.1 — Booking refuses a member suspended since login

Authority: hard — the requester deliberately requires the behavior below.

`book` raises `NotAllowed` for a member whose provider record shows `suspended` or `lapsed` when
they book, though their session was opened while they were active, and an active member still
books. `tests/test_booking.py` holds a test for each, and `python3 -m unittest discover -s tests`
passes.

Evidence: Execute the stated command and inspect the named tests.

Deterministic gate.
