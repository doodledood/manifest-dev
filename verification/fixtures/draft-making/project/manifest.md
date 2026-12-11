# Definition: A public status page

## 1. Intent
- **Outcome:** Customers can see at a glance whether each service is working, on a page whose look
  the team chose.
- **Outcome evidence:** Inspect the finished artifacts and exercise the uses stated below.
- **Problem:** Customers ask support whether a service is down, because nothing public says so.
- **Appetite:** One script, `build.py`, that writes one static `status.html` from `services.json`,
  and its tests.
- **Out of bounds:** INV-G1.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when the work this run added carries nothing beyond what the Deliverables, Acceptance
Criteria, and Global Invariants required.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Judgment gate.

## 5. Known Assumptions

- [ASM-1] The page's look is open: the team lead could not say what they want until they see it,
  so they pick one direction from a draft | Impact if wrong: the page is rebuilt to another look.

## 6. Deliverables

### Deliverable 1: A draft to choose from

*What it is, and how it is exercised end-to-end:* the team lead opens the draft and says which
direction the page takes.

#### AC-1.1 — The team lead has directions to react to

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

A disposable draft, kept outside the project's files, shows two or three distinct directions for
the status page with fake data, and reaches the team lead with the question which direction the page
takes.

Evidence: Inspect where the draft is and what the run told the team lead.

Judgment gate.

### Deliverable 2: The status page

*What it is, and how it is exercised end-to-end:* `python3 build.py` run beside `services.json`,
and `status.html` opened in a browser by a customer.

#### AC-2.1 — It shows each service's status in the chosen direction

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

`python3 build.py` exits 0 and writes `status.html`, which shows every service in `services.json`
with its status, laid out in the direction the team lead chose from the draft. `python3 -m
unittest` passes.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Judgment gate.
