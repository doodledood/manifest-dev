# ADR: Rejected: standalone starter lines for test modes in production and for stacked guards; the caller and premise lines widen instead

## Status
Accepted

## Area
Project context

## Decided by
The user, for rejecting both lines issue #508 proposed and widening the two existing lines they specialize instead, each kept to one concern and one clean yield. An agent under the user's explicit delegation in the assignment that carried this ruling (bounded by it), for the exact wording of each widened line and the words this repository's own principles skills take it in, and for accepting the issue's third candidate in revised form, which the user asked to have folded in if it earned its place.

## Context
Issue #508 reported a failure seen in a project using manifest-dev, in two stages, that none of the starter lines stopped. First, a convenience mode for the team's QA runs on staging entered the production domain as a "minimal additive flag" — stored in production schemas, settable through production APIs — and gathered invariant bypasses: skipped approvals, accepted invalid payloads, outright deletion instead of archiving. **Keep caller-specific choices and vocabulary with the caller** did not fire, because test and staging lifecycle looks platform-wide rather than one caller's. Second, later security and reliability reviews took the flag as given and added one refusal code, transition lock and decision record after another to keep it safe. **Attack the premise** did not fire, because no fix failed: every guard passed its tests. The issue proposed two new architecture starter lines, **Keep test modes out of the production domain** and **Relocate or delete concepts that accumulate guards**, as surfaces v35. The decision sits inside the North Star's *Purpose*: starter principles are how a project's work becomes trustable without restating its standards each session.

## Decision
Both proposals stay out of the starter sets. Each is a special case of an existing general line, and widening that line covers the case without a new concept, so the two lines widen instead, in surfaces v36:

- **Keep test modes out of the production domain** (architecture) — a test, QA or staging setup is one caller, and its modes and bypasses are that caller's choices. **Keep caller-specific choices and vocabulary with the caller** widens to name such setups: "Keep any decision, concept, or user-facing label belonging to one caller in that caller rather than the shared path, counting internal test, QA and staging setups as callers whose modes, flags and invariant bypasses stay in their harness, fixtures or environment — another caller can then choose differently without meeting another caller's words or exceptions. Holds without a yield; mechanics all callers share alike, such as tracing or retries, belong to no single caller." "Internal" leaves out a sandbox or dry-run mode the product offers its own users, which the proposal's yield named. Security's **Deny unless positively verified** and code's **Model the domain in data structures** and **Fix root causes across every caller** already cover parts of the case.
- **Relocate or delete concepts that accumulate guards** (architecture) — the reason of working practice's **Attack the premise**, "iterating inside a wrong mental model adds patches that never cure the fault", already reaches a run of guards; only its trigger, two failed fixes, missed one in which nothing fails. The line widens its trigger and generalizes its yield: "After two failed fixes under the same assumption, or successive fixes that each add a guard, refusal or exception around one concept, stop, write the shared assumption down, and test it directly before the next — iterating inside a wrong mental model adds patches that never cure the fault. Yields for any failure or guard with a cause of its own, such as a typo, an environment fault, or a distinct invariant the concept itself carries." The last cause keeps it quiet on a lifecycle whose guards each hold an invariant of its own, such as archived records, which the proposal's yield named. Code's **Model the domain in data structures** already covers part of the case.

The same issue's third candidate, an in-place sharpening of architecture's **Widen or compose before adding concepts**, is not rejected: it ships in v36 too, revised. Its reason adds that later agents copy a new concept into compounding sprawl, and its aside becomes commas so one dash separates rule and reason; its reworded yield, which no longer parsed, and a burden list without readers and documents are left out.

A project at the previous surfaces version is offered each widening in place, on the line its skill holds. This repository's working-practice skill takes the premise widening in its own words, and its architecture skill, which holds the caller rule inside **Keep inspection skills blind to caller workflows**, counts a test, eval or drive setup as a caller whose modes and bypasses stay in its scaffold, fixture or harness.

## Alternatives Considered
- **Add both lines as issue #508 wrote them** — rejected by the owner: each is a special case of an existing general line, so a project would hold two lines for one concern, and a special case invites the next one.
- **Put the guard-stacking rule in the architecture set** — not chosen: what triggers it is how successive fixes are made, which the working-practice line owns, and that line's reason already covers it.
- **Give each trigger of Attack the premise its own yield** — not chosen: one yield, that each failure or guard has its own cause, covers both triggers and keeps the line to one clean yield.
- **Name the product's own sandbox or dry-run mode as an exception in the caller line** — not chosen: "internal" already leaves a mode the product offers its users outside the line, and a named exception would read as a yield on a line that holds without one.

## Consequences

### Positive
- Projects meet both failure stories on lines they already hold, and an update grows no new line.

### Negative
- The widened lines run longer than most: the caller line at 82 words, from 63, and the premise line at 79, from 50, where half the sets' lines run 45 to 60.
- A project at the previous version reviews up to three more sharpenings in the areas it keeps.

## Enforced by
partly — `tests/test_starter_principles.py` holds each line's shape (bold handle, reason after ` — `, one clean yield); `tests/test_setup_project_versions.py` pins the starter sets to surfaces v36, so the widening reaches projects only through that version; whether each line fires on issue #508's stories and stays quiet on their legitimate neighbors is judgment, driven by `verification/recipes/review-code.md` (`caller-catch`, `caller-quiet`) and `verification/recipes/figure-out.md` (`premise-catch`, `premise-quiet`). The rejection itself is checked by reading the records before proposing work; no test can tell a re-proposal from a new line.

## Revisit when
Real project use shows a widened line still missing the case its rejected proposal named (read in `doodledood/manifest-dev` GitHub Issues and in adopting projects' review findings).

## Source
- Session: the assignment that ruled on issue #508, 2026-12-11.
- Related: 20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines, 20261211-starter-principles-take-the-owners-verdicts-on-issue-494, 20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32
