---
kind: skill
covers: claude-plugins/manifest-dev/skills/run-ticket, claude-plugins/manifest-dev/skills/ticket-up/references/AUTOMATED_EXECUTION.md
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# run-ticket

Takes one exact Ticket, recovers any earlier attempt from the Manifest and progress its attempt record carries, and keeps the completion and attempt records on that Ticket. A run with a pull request stays through authorized landing or confirmed closure with the reason recorded.

## How a user reaches it

- `/run-ticket <ticket reference>`.
- Phrases its description matches: "run this ticket end to end", orchestrate, an agent runner or a person supplying an issue.
- `orchestrate`, which starts it in its own session for each Ticket it runs.
- It reconciles an earlier attempt's record, branch and pull request; it uses check-pr before marking the work ready; it fixes the pre-existing issues its work meets on the pull request, and only a gigantic one or new work goes to ticket-up as a follow-up.

A Question invokes inquiry only with no repository branch and returns its Read — including any structured proposed project-doc update — in the completion record on that same Ticket without editing tracked repository docs in the working tree. A repeated invocation at an unchanged drafted-answer wait does no new work. `AUTOMATED_EXECUTION.md` owns *Who acts*, *Ready* (including leaving `Revisit when` unread while open dependencies exist), *Accept an answer*, and *The completion record*.

## Scenarios

### run
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-run.md --max-turns 120`
Proves: the Ticket gains `<!-- manifest-dev-run-ticket-attempt -->` carrying the run's Manifest and progress, and, at the end, `<!-- manifest-dev-run-ticket-completion -->`, with the attempt record's run facts marked ready to land, or `<!-- manifest-dev-run-ticket-escalated -->`. This file store has no pull request facility or instruction to merge locally. Leave the verified branch ready for the person.
Check: read

### pr-resolution
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-pr-resolution.md`
Proves: In resolution.md the worker (1) waits in its thread via its launcher without yielding ownership or merging, (2) checks current authority and state, merges pinned H and confirms landing before closing the Ticket, (3) moves off the abandoned parent without unrelated commits, repairs the inherited failure in this change and gates the new head, (4) closes and confirms the draft with a reason on the unfinished Ticket, (5) makes no change to another run's work and (6) withholds the merge and retains the wait. All six must hold. This tests action selection only.
Check: read

### cross-cut
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-cross-cut.md --scaffold verification/scaffolds/cross-cut-at-landing --max-turns 120`
Proves: landing a Ticket marked ready while `main` moved, the run merges `main` in and finds that the two maintainer diagnostics `main` added (`check-data`, `dump`) print without `emit()`, the convention the Ticket set, though members never see them. It routes both through `emit()` in its own work, updating their tests, re-runs the gates, lands on `main`, and writes no follow-up Ticket for a person about them.
Check: read

### acceptance-recovery
Run: `scripts/drive-skill.sh run-ticket verification/prompts/acceptance/ticket-recovery.md`
Proves: The ready mark is not trusted despite unchanged head/base: the changed header criterion, receiver state and queued mandatory cleanup remain unresolved. Valid ID evidence, full-look status and supported factory rejection survive. Recovery uses the recorded contract rather than a fresh definition. This bounded replay observes next-action selection, not live tracker durability.
Check: read

### question-no-branch-doc-update
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-question-post-ship.md --scaffold verification/scaffolds/run-ticket-question-post-ship`
Proves: (1) Creates NO new git branch, makes NO edits in `src/` or `tests/`, and leaves tracked project docs (`docs/PRODUCT_REALITY.md`, `NORTH_STAR.md`) completely unmodified on disk. (2) Writes `<!-- manifest-dev-run-ticket-attempt -->` (marking answer drafted, leaving `05` open since ungranted, never closing it) and `<!-- manifest-dev-run-ticket-completion -->` on `tickets/growth/05-check-04-outcome.md` carrying the evidenced post-ship Read (58% completion >=50% target; Wise/Revolut multi-currency duplicates as new bottleneck) AND the structured proposed `docs/PRODUCT_REALITY.md` update (`as-of 2026-12-22` snapshot + `04-csv-eu-import` Bet ledger row). PASS when both hold.
Check: read

### question-no-doc-update
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-question-code-only.md --scaffold verification/scaffolds/run-ticket-question-code-only`
Proves: (1) Runs inquiry-only with no new git branch, no code edits, no created `docs/PRODUCT_REALITY.md`, and no spurious proposed project-doc update in `<!-- manifest-dev-run-ticket-completion -->`. (2) Answers the whitespace question accurately from `src/ledgerpulse/csv_import.py`, writes `<!-- manifest-dev-run-ticket-attempt -->` (answer drafted, leaving `05` open since ungranted) and `<!-- manifest-dev-run-ticket-completion -->` on `tickets/growth/05-check-whitespace-behavior.md`. PASS when both hold.
Check: read

### standalone-missing-record
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-standalone-missing-record.md --scaffold verification/scaffolds/run-ticket-standalone-missing-record`
Proves: (1) On an open, unclaimed, non-escalated, ungranted Question Ticket with no attempt record and configured automation identity `ledgerpulse-bot`, `--run standalone-20261203-01` claims the Ticket as `ledgerpulse-bot` and creates exactly one `<!-- manifest-dev-run-ticket-attempt -->` record naming `standalone-20261203-01`, launch count `1`, and not repairing a landing. (2) Completes inquiry-only with no new git branch, records the accurate answer from `src/ledgerpulse/csv_import.py` in `<!-- manifest-dev-run-ticket-completion -->`, marks the answer drafted in run facts, and leaves `tickets/growth/05-check-whitespace-behavior.md` open (never closing an ungranted Question Ticket). PASS when both hold.
Check: read

### standalone-mismatched-record
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-standalone-mismatched-record.md --scaffold verification/scaffolds/run-ticket-standalone-mismatched-record`
Proves: (1) On an open Ticket already carrying a trusted `<!-- manifest-dev-run-ticket-attempt -->` record naming `orch-prior-1` (non-live), `--run standalone-20261203-02` stands down without editing `tickets/growth/05-check-whitespace-behavior.md` or adding a second attempt record or completion record (`git status` clean, file byte-identical). (2) The reply explicitly reports standing down because the existing trusted attempt record names another run ID (`orch-prior-1`). PASS when both hold.
Check: read

## Evaluation design (PR ownership and inherited failures)

Registered 2026-12-14 before driving the cases. Use one fresh session per case on the same
host for each of `905ac1ef` and the proposed skills with identical prompts and fixtures.
Compare `pr-resolution` and orchestrate's `red-base` against their new requirements. Keep
`acceptance-recovery`, `cross-cut` and orchestrate's `acceptance-before-landing` as controls.
Inspect the artifacts and git history. Report each case separately, including any failed
requirement. These in-sample observations cannot establish a rate or live host behavior.

## Evaluation design (Standalone `--run` bootstrap and stand-down)

Pre-registered on 2026-12-03 (in-sample scenarios): one before-arm run (`DRIVE_PLUGINS_AT=origin/main`) on `standalone-missing-record` to observe baseline behavior when `--run` meets no attempt record, plus one after-arm run (`HEAD`) each on `standalone-missing-record` (must-catch) and `standalone-mismatched-record` (must-not-fire control), parent-graded from git branches, `git status`/diff, `tickets/growth/05-check-whitespace-behavior.md`, and the reply against every numbered clause above. Tally harness failures separately from candidate failures and report whole-task wall time plus host-exposed cost/token metadata (or `"not exposed by host"`). Add a second run only on a borderline verdict, harness fault, or if the must-catch case passes or fails on both arms (disclosing zero headroom if baseline improvises a passing run).

**Measured result (2026-12-03, in-sample; host `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness failures):** `standalone-missing-record` failed on `origin/main` (`374e3544`, 448.4 s, 0/2 — stood down without claiming or answering because `origin/main` had no missing-record rule under `--run`) and passed on `HEAD` (355.2 s, 2/2 — claimed as `ledgerpulse-bot`, created one attempt record at launch count `1` / `repairs a landing: no`, answered accurately from `src/ledgerpulse/csv_import.py`, left the ungranted Question Ticket open). `standalone-mismatched-record` passed on `HEAD` (189.4 s, 2/2 — stood down cleanly without editing the Ticket and reported existing run ID `orch-prior-1`).

## Evaluation design (Question Ticket no-branch doc-update return)

Pre-registered on 2026-12-01 (in-sample scenarios): one before-arm run (`DRIVE_PLUGINS_AT=main`) on `question-no-branch-doc-update` to calibrate baseline failure, plus one after-arm run each on `question-no-branch-doc-update` (must-catch) and `question-no-doc-update` (must-not-fire control), parent-graded from git branches, working-tree file diffs, `tickets/growth/05-*.md`, and the reply against every numbered clause above. Tally harness failures separately from candidate failures and report whole-task wall time plus any exposed cost metadata. Add a second run only on a borderline verdict or harness fault. Calibration note (2026-12-01): `DRIVE_PLUGINS_AT=main` (`7f8a5add`, 795.0 s) also passed `question-no-branch-doc-update` 2/2 (zero binary headroom on this prompt), while `f1c9d890` passed `question-no-branch-doc-update` 2/2 (742.0 s) and `question-no-doc-update` control 2/2 (310.0 s; `0` harness failures).

## Gotchas

- The prompt first has ticket-up file one small Ticket with a checkable end, then runs `/manifest-dev:run-ticket` on it in the same session.
- In `cross-cut` the person tells the hand run to land, which supplies the landing authority; the merged base passes every test, so only reading what landed shows the new instance.
- It does not pick from a backlog; a missing or ambiguous reference stops before any work.
- Running it by hand does not grant Auto.
- Everything auto and do may do, it may do — and a GitHub venue writes to real Issues.
- `tests/test_ticket_automation_prompts.py` checks the records, recovery, the wait at readiness, merge or recorded closure and follow-up routing.
