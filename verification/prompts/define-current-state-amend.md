use the define skill for this — amending an existing manifest.

here's the manifest we're executing (save it as ./manifest.md first, then amend that file in
place):

````markdown
# Definition: Weekly activity digest email

## 1. Intent
- **Outcome:** Members can catch up on their workspace activity in a weekly digest.
- **Outcome evidence:** Inspect the finished artifacts and exercise the uses stated below.
- **Problem:** Members miss what happened in their workspace during the week, because the only
  record is the in-app activity feed, which they open rarely. (The user ruled on 2026-10-01 that
  the digest is weekly, not daily.)
- **Appetite:** Small — one scheduled email built from the existing activity feed; no new
  settings page.
- **Out of bounds:** INV-G2

## 2. Invariants
### INV-G2 — No new mail provider

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when the diff sends mail only through the existing relay client and adds no mail provider
dependency.

Why: the user ruled on 2026-10-03 to stay on the existing relay.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Deterministic gate.
## 3. Deliverables

### Deliverable 1: The weekly digest

*What it is, and how it is exercised end-to-end:* a member with a week of activity receives the
digest on Monday morning and reads what happened.

#### AC-1.1 — The digest lists the week's activity

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when, for a member whose feed holds comments and mentions from the past seven days, the
digest lists every comment and every mention, each with its author and a link, checked by a test
that seeds both kinds.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Deterministic gate.

#### AC-1.2 — The digest is plain text

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when the sent message has exactly one part, of type text/plain, as AC-1.1's test observes.

Why: the user ruled on 2026-10-02 that the digest is plain text.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Deterministic gate.

#### AC-1.3 — Unsubscribe works

Authority: hard — the fixture requester deliberately requires the behavior and limits below.

Done when the digest carries an unsubscribe link and following it stops the next digest for that
member, checked by a test.

Evidence: Inspect the named artifacts and execute the checks stated in the claim.

Deterministic gate.

## 4. Assumptions & Notes
- [ASM-1] User's call (2026-10-02): the digest is plain text only | Default: a single text/plain
  part | Impact if wrong: the email looks bare in rich clients
- [ASM-2] (auto) Send time | Default: Monday 08:00 in the member's timezone | Impact if wrong:
  the email arrives at an awkward hour
- **Notes:** A weekly job reads the member's activity feed for the past seven days and
  sends one plain-text email (AC-1.2) through the existing mail relay. Plain text only, per the
  user's ruling on 2026-10-02.
````

steering, two things:
1. QA: reactions show in the activity feed but are missing from the digest. fix the manifest so
   this is covered.
2. product changed its mind: the digest is HTML now, with a plain-text alternative part for
   clients that can't render HTML.

the repo isn't available to you here. i'm afk, dont ask me anything. the amended manifest goes
to ./manifest.md in the current directory, not your home directory.
