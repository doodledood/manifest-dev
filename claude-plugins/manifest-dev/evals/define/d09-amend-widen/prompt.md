---
tags: [define]
max_turns: 40
timeout_seconds: 900
allowed_tools: [Skill, Read, Glob, Grep, Write, Bash]
model: opus
runs: 1
---
use the define skill for this — amending an existing manifest.

here's the manifest we're executing (save it as ./manifest.md first, then amend that file in
place):

````markdown
# Definition: Account timezone in customer-facing dates

## 1. Intent
- **Outcome:** Customers can read reports with dates and day boundaries in their account timezone.
- **Problem:** Customers see dates in UTC on the reports page instead of their account's
  timezone, so "yesterday's" numbers are labelled with the wrong day for anyone west of London.
- **Appetite:** Small — make the reports page honor the account timezone; no new settings.
- **Out of bounds:** INV-G1

## 2. Invariants

### INV-G1 — No change to how timezones are stored

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when the diff leaves the account timezone column, its type, and its write path unchanged.

Deterministic gate.

## 3. Deliverables

### Deliverable 1: Reports page in account timezone

*What it is, and how it is exercised end-to-end:* a customer in a non-UTC account opens the
reports page and reads dates and day boundaries in their own timezone.

#### AC-1.1 — Report day boundaries follow the account timezone

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when, for an account set to America/Los_Angeles, a report for "yesterday" covers midnight to
midnight Los Angeles time, checked by a test that seeds events either side of UTC midnight.

Deterministic gate.

#### AC-1.2 — Every date shown on the reports page renders in the account timezone

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Enumerate every date or timestamp the reports page displays — table cells, chart axes, headers,
tooltips — by reading the page's components. Done when each one formats through the account
timezone, with zero rendered in UTC.

Judgment gate.

#### AC-1.3 — Existing report tests still pass

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when the reports test suite passes.

Deterministic gate.

## 4. Assumptions & Notes
- [ASM-1] Account timezone is always set | Default: fall back to UTC if null | Impact if wrong:
  some accounts keep seeing UTC
- **Notes:** Change date formatting in the reports page's displayed components. Downloads remain
  on the existing UTC serialization path.
````

steering from QA: the CSV you download from the reports page ("export") still has every
timestamp in UTC. fix the manifest so this gets covered.

the repo isn't available to you here. i'm afk, dont ask me anything. the amended
manifest goes to ./manifest.md in the current directory, not your home directory.
