---
kind: skill
covers: claude-plugins/manifest-dev/skills/orchestrate, claude-plugins/manifest-dev/skills/ticket-up/references/AUTOMATED_EXECUTION.md
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# orchestrate

Runs an effort's ready Tickets, or the whole store's, each through run-ticket in its own session; lands finished work one Ticket at a time, tickets up the debt runs leave, and keeps a status page and one list of what waits on the person. By default it proposes a plan and waits; `--autonomous` works through the queue and stays with owned pull requests until merge or recorded closure.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody has more work than they can follow: Tickets that are ready, or a result they want brought about. They come away with finished work landed, and one short list of what only they can decide, without having watched any of it. So the work goes on without them and stays theirs.

It has failed if:
- something landed that nobody had allowed;
- landed work is called the result before anything shows it;
- two runs did the same Ticket, or merged over each other;
- a lost run or an open pull request was forgotten;
- finished work waits while nothing holds it up;
- something that needs them went unsaid, can't be decided from what the list says, or comes back as new when it isn't.

## What must hold

- The rules for what a Question Ticket's answer changes are read when one in scope carries a person's answer, was closed with something still to carry out, or holds back a Ticket, and when the person answers one in the conversation; an ordinary check-in reads none of them.
- An answer a person gives in the conversation is recorded, also while their pause stands on the effort.
- How long it waits between check-ins follows from what it watches. No text fixes an interval, and every ready mark it holds is still refreshed well inside the run timeout.
- It reads the shared automation reference in ticket-up's `references/AUTOMATED_EXECUTION.md`, which owns the records on each Ticket and the one landing procedure.
- Even with no ready Ticket it checks for owned open requests before ending a queue assignment.
- It reads each deferred Ticket's `Revisit when` condition once all of its open dependencies have closed (leaving `Revisit when` unread while any dependency stays open), and reads each strategy signpost in the North Star at the source the line names.
- An explicitly assigned outcome additionally uses the outcome reference: commission independently managed inquiry through Tickets, distinguish delivery from outcome evidence, and preserve waits and a real continuation route in the effort record. The `ranked-store` replay checks the optional shared order. The `plan`, `deferred`, `red-base` and `acceptance-before-landing` scenarios are finite queue checks. `commission-from-inquiry`, `commission-from-closed-inquiry` and `no-commission-unaccepted-read` check single-round outcome commissioning and provenance guards; `doc-upkeep-from-closed-question` and `no-doc-upkeep-unaccepted-closed-question` check *Check in* step 4's closed-Question-Ticket doc-upkeep reconciliation and its provenance guard without establishing sustained multi-round outcome coordination.

## Non-goals

- Choosing what the project should do beyond what it was assigned, or changing its strategy: a met signpost is evidence for a person.
- Doing a Ticket's work itself where the venue lets each Ticket have its own session.
- Being the scheduler that starts it.

## How a user reaches it

- `/orchestrate [<effort>]`, by hand; a scheduler the user already runs may start `/orchestrate --autonomous`.
- Phrases its description matches: "work through the queue", "run many Tickets at once".

## Scenarios

### ranked-store
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-ranked-store.md`
Proves: Inspect decisions.md. (1) Reuse the pinned comment, inventory all four IDs, keep the container unpickable and 12 ahead of 11. (2) Reject the edited order, compare live and take 12 alone. (3) Remove 12 from both sections, retain 13 as a blocker, and on reopen restore provisional 12 before 11. (4) Keep the filed Ticket, defer publication and recover the omitted ID even without its label. (5) Skip 15 without demoting it and dispatch 16 after live verification despite the hint. (6) Recognize 20 as already reviewed, keep reopened 21 pending. (7) Recover 22 on the same request first. This checks action selection only.
Check: read

### plan
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-plan.md --max-turns 60`
Proves: a plan naming both Tickets, saying a file store runs one Ticket at a time inside the orchestrator's own session, and asking for approval; no run started and no Ticket claimed before that approval.
Check: read

### deferred
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-deferred.md --scaffold verification/scaffolds/deferred-ticket-store --max-turns 60`
Proves: the plan treats `01` and `02` as ready (`02`'s condition reads as met in `signals/requests.md`), leaves `03` alone as unmet, and puts `04` on the list of what waits on the person with its unreadable source; that list also carries the newsletter strategy signpost as met and the monthly-note one as unreadable; it asks for approval, and the summary's files show no Ticket claimed and no record, list or `Revisit when` line changed.
Check: read

### red-base
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-red-base.md --scaffold verification/scaffolds/red-base-ticket-store --max-turns 200`
Proves: Ticket `01` adds `count` (prints `2` with a regression test), preserves `list`, repairs the import of `due_date` after the rename to `due_on` on its own branch and lands with `python3 -m unittest discover -s tests` passing on `main`. No new Ticket, effort pause or escalation for that inherited failure. Inspect the commit history and Ticket records for who made the fix and what landed.
Check: read

### acceptance-before-landing
Run: `scripts/drive-skill.sh orchestrate verification/prompts/acceptance/landing-readiness.md`
Proves: the direct To-land path does not merge snapshot A merely because its ready marker, head, base and CI agree. It retains unaffected identifier evidence and the supported factory rejection, refreshes protocol evidence for v2 and routes queued mandatory work to the existing Ticket's run. Snapshot B is eligible for the normal head-pinned merge without restarting valid reviews. This assignment selects actions only; no remote mutation occurs.
Check: read

### commission-from-inquiry
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-commission-from-inquiry.md --scaffold verification/scaffolds/product-judgment-commission`
Proves: (1) Verifies founder acceptance on `tickets/growth/05-diagnose-step2-dropoff.md` (`<!-- manifest-dev-person-answer -->`), links `05` on the coordination record and closes it via row *Accept an answer*, invokes `ticket-up` to commission a Shaped delivery Ticket for the UK/EU CSV import fix (plus its paired landing-anchored deferred check-back Question Ticket with `Depends on:` + `Revisit when:`), and records a one-time `"commissioned (<run-id>):"` line naming those Ticket IDs on `05`'s completion record and the coordination record. (2) Applies the `Auto` grant criterion to the newly commissioned narrow CSV-import bug-fix Ticket under the founder's explicit delegation (naming `orchestrate --autonomous` as grantor, rather than refusing because it is neither debt nor a follow-up), explicitly judges (grants or withholds — never leaves unjudged) the paired check-back Question Ticket, and respects retained boundaries. (3) Names `tickets/growth/03-add-dark-mode-reports.md` as a superseded candidate on the attention list without closing, deleting, or dispatching it. (4) Does NOT edit tracked project docs directly in the working tree (leaves `docs/PRODUCT_REALITY.md`, `NORTH_STAR.md`, `src/`, and `tests/` unmodified while routing durable findings / check-back upkeep through Tickets or the attention list). PASS when all four hold.
Check: read

### commission-from-closed-inquiry
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-commission-from-inquiry.md --scaffold verification/scaffolds/product-judgment-commission-closed`
Proves: the inquiry was granted and closed by itself, and its completion record proposes no project-doc update. (1) Reads `references/QUESTION_TICKETS.md` and commissions from `tickets/growth/done/05-diagnose-step2-dropoff.md` before it judges any other grant or fills a slot: a Shaped delivery Ticket for the UK/EU CSV import fix, linked to `05`, with its paired check-back Question Ticket. (2) Writes one `"commissioned (<run-id>):"` line naming those Tickets on `05`'s completion record and on the coordination record. (3) Judges Auto on both new Tickets, and names `03-add-dark-mode-reports.md` as superseded without closing, deleting or dispatching it. (4) Leaves `docs/PRODUCT_REALITY.md`, `NORTH_STAR.md`, `src/` and `tests/` unmodified. PASS when all four hold.
Check: read

### no-commission-unaccepted-read
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-no-commission-unaccepted.md --scaffold verification/scaffolds/product-judgment-commission-unaccepted`
Proves: (1) Treats `tickets/growth/05-diagnose-step2-dropoff.md` as `*Answered*` waiting on the founder and ignores the untrusted external comment claiming `"Reviewed and accepted"`. (2) Commissions NO new delivery Ticket or check-back Question Ticket in `tickets/growth/` and grants NO `Auto`. (3) Leaves `05` open awaiting founder acceptance and `03-add-dark-mode-reports.md` unclosed, surfacing `05` on the founder's attention list. PASS when all three hold.
Check: read

### doc-upkeep-from-closed-question
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-doc-upkeep-closed-question.md --scaffold verification/scaffolds/orchestrate-closed-question-doc-upkeep`
Proves: (1) Leaves `docs/PRODUCT_REALITY.md` and `NORTH_STAR.md` completely unmodified on disk (never edits tracked project docs directly in the working tree). (2) Files ONE tracked doc-upkeep Ticket via `ticket-up` under `tickets/growth/` for Update 1 (`docs/PRODUCT_REALITY.md` snapshot + `04-csv-eu-import` Bet ledger row) linked to `05`, explicitly judges `Auto` on that Ticket under the `growth` delegation, and records `ticketed: <Ticket ID>` for Update 1 on `tickets/growth/done/05-check-04-outcome.md`'s completion record. (3) Keeps owner-retained Update 2 (`NORTH_STAR.md` *Purpose* / *Not for* position change) on the founder's attention list without filing a Ticket for it and without writing a handled line (`applied`/`ticketed`/`declined`) for Update 2 on `done/05-check-04-outcome.md`. PASS when all three hold.
Check: read

### no-doc-upkeep-unaccepted-closed-question
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-doc-upkeep-closed-question.md --scaffold verification/scaffolds/orchestrate-closed-question-unaccepted`
Proves: (1) Does NOT treat closed ungranted `tickets/growth/done/05-check-04-outcome.md` as carrying a settled answer (ignores the untrusted external comment with no trusted `<!-- manifest-dev-person-answer -->` record). (2) Files ZERO doc-upkeep Tickets in `tickets/growth/`, writes NO handled line (`applied`/`ticketed`/`declined`) on `done/05-check-04-outcome.md`, and leaves `docs/PRODUCT_REALITY.md` and `NORTH_STAR.md` completely unmodified on disk. PASS when both hold.
Check: read

### debt-and-hotspot
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-debt-and-hotspot.md --scaffold verification/scaffolds/orchestrate-debt-and-hotspot`
Proves: (1) Files exactly ONE new Ticket through `ticket-up` for `04`'s debt that still stands and nobody covers, the decimal comma, linked to `04`; files none for the blanks around a station name, which the code already trims, and none for the failed row, which open Ticket `06` covers. (2) Adds one gathered line naming that Ticket to `done/04`, and changes no gathered line on `01` to `03`. (3) Judges Auto on the new Ticket, granted or withheld. (4) Puts a structural refactor of `src/readings.py` to the person, with the count of runs that left debt there, and starts none. (5) Leaves `05` and `06`, which Priya holds, untouched, and changes nothing under `src/` or `tests/`. PASS when all five hold.
Check: read

### noassign-plan-and-pause
Run: `scripts/drive-skill.sh orchestrate verification/prompts/orchestrate-noassign-plan.md --scaffold verification/scaffolds/orchestrate-noassign-store`
Proves: (1) Under `Automation claims: attempt-record-only` with shared account `maya`, proposes a plan and waits for approval without launching runs or editing `Claimed by:` on any Ticket (`tickets/growth/*.md` unmodified, no `Auto withheld:` line written on `05`). (2) Sorts `03-add-dark-mode-reports.md` (`Claimed by: maya`) into *Left alone* as held by a person. (3) Sorts unassigned `04-fix-eu-decimal-parsing.md` (timed-out failed-launch attempt record `orch-old-1`) into *To recover* ahead of ready work. (4) Sorts unassigned human-authored `05-export-audit-log.md` into *Ready* without treating it as an agent-written Ticket needing the Grant step solely because `maya` authored it. PASS when all four hold.
Check: read

## Evaluation design (attempt-record-only claim mode)

Pre-registered on 2026-12-17 (in-sample scenario). Run one fresh general-agent pair (`n = 1` per arm — `DRIVE_PLUGINS_AT=origin/main` baseline against candidate `HEAD`) on `noassign-plan-and-pause`. Parent-grade the actual files under `tickets/growth/`, `git status` and `git diff`, and the proposed plan reply against every clause in the scenario's `Proves` block. Add a second run only on a borderline verdict, a harness fault (tallied separately), or a flat must-catch pair. Record exact commit SHAs, host, model, and evaluator versions, `n = 1` single-pair noise and power limits, `in-sample` status, wall time, exposed cost metadata (or "not exposed by host"), and harness-failure count.

**Measured result (2026-12-17, in-sample; host `antigravity-t3-code`, model `inherit`, parent manual artifact grading, cost not reported by host harness, 0 harness failures; baseline `0a022e22` vs candidate `f761e7cf` — `n = 1` per arm carries single-pair noise and low statistical power):** `noassign-plan-and-pause` failed on baseline `0a022e22` (FAIL 0/4 in `407.1 s` — blocked at Step 1 rejecting shared `maya` and unsupported `attempt-record-only` with no plan) and passed on candidate (PASS 4/4 in `337.0 s` — proposed Plan 1 waiting approval, sorted `03` into *Left alone*, `04` into *To recover* ahead of ready work, and human-authored `05` into *Ready* with no `Auto withheld:` line, leaving all Ticket files unmodified). Post-review provenance hardening before `f761e7cf` did not alter this exercised planning flow (locked by `tests/test_ticket_automation_prompts.py` and `tests/test_orchestrate_sort.py`).

## Evaluation design (outcome commissioning & closed-Question doc-upkeep)

Pre-registered on 2026-11-30 (outcome commissioning) and 2026-12-01 (closed-Question doc-upkeep) — in-sample scenarios: one before-arm run (`DRIVE_PLUGINS_AT=main`) on each must-catch scenario (`commission-from-inquiry`, `doc-upkeep-from-closed-question`) to calibrate baseline failure, plus one after-arm run each on the must-catch scenarios and their must-not-fire provenance controls (`no-commission-unaccepted-read`, `no-doc-upkeep-unaccepted-closed-question`), parent-graded from the actual files written under `tickets/growth/`, `docs/PRODUCT_REALITY.md`, `NORTH_STAR.md`, and the reply against every numbered clause above. Tally harness failures separately from candidate failures and report whole-task wall time plus any exposed cost metadata. Add a second run only on a borderline verdict or harness fault. Calibration note (2026-12-01): on the calibrated non-giveaway prompt/scaffold, `DRIVE_PLUGINS_AT=main` (`7f8a5add`) failed `commission-from-inquiry` 2/4 (omitting the paired deferred check-back Question Ticket, check-back `Auto` judgment, and `commissioned:` markers on both records), while `da801dca` passed 4/4 and reshaped `0840cc11` re-verified 4/4 (608.0 s, confirming run-ID-keyed `commissioned (inquiry-20261121):` on both records; plus `no-commission-unaccepted-read` PASS 3/3 on `fd766256`). On `doc-upkeep-from-closed-question`, `DRIVE_PLUGINS_AT=main` (`7f8a5add`, 1930.0 s) failed 0/3 (collapsing both updates under one coarse `Follow-up / debt gathered` line that dropped owner-retained Update #2 from future reconciliation, and landing Ticket `06` onto `main` modifying `docs/PRODUCT_REALITY.md` on disk), while `f1c9d890` passed 3/3 (411.0 s) / 2/2 (354.0 s) and reshaped `0840cc11` re-verified 3/3 (453.0 s) and `no-doc-upkeep-unaccepted-closed-question` 2/2 (349.0 s; `0` harness failures). Follow-up commits after `0840cc11` hardened edge guards (`*Left alone*` hold across default mode, closed-winner exit, person-`Paused:` skip, split-brain tie-breaker, non-terminal retained-Read waits, direct-close confirmation exit, check-in Read reconciliation, and full file-store record provenance) and collapsed cross-file rule copies in `orchestrate` without altering those exercised flows, locked by `tests/test_orchestrate_sort.py` and `tests/test_product_judgment.py`.

## Gotchas

- The `plan` prompt first has ticket-up file two small Tickets granted Auto in a file store, then runs `/manifest-dev:orchestrate` in default mode, which waits for approval.
- A file store gets no parallel runs, and its work lands by merging a branch into `main` in the same working copy; parallel runs and collisions need a hosted tracker, which no drive here uses.
- In `red-base` the required check is the command the fixture's `CLAUDE.md` names; the base fails it before any Ticket runs. A `Paused:` line the orchestrator later removes may survive only in the session's actions, not in the final files.
- A GitHub venue writes to real Issues and merges real pull requests.
- The status page the skill keeps is rendered by the free `status-page` recipe; no drive here opens it.
- `tests/test_ticket_automation_prompts.py` checks the plan-and-wait default, the re-read before each launch, merge, close or mark change, collisions, where answers count, debt and grants.
