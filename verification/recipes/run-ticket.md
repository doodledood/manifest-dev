---
kind: skill
covers: claude-plugins/manifest-dev/skills/run-ticket, claude-plugins/manifest-dev/skills/ticket-up/references/AUTOMATED_EXECUTION.md
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# run-ticket

Takes one exact Ticket, recovers any earlier attempt from the Manifest and progress its attempt record carries, and keeps the completion and attempt records on that Ticket. A run with a pull request stays through authorized landing or confirmed closure with the reason recorded.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody hands over one Ticket and leaves it alone. They get what it was for, landed, answered or closed with its reason, or it stays open and says what a person is asked for. If the run breaks off, the next one finds on the Ticket all it needs to go on.

It has failed if:
- work that was already done is repeated or lost;
- it merged the work, closed the Ticket or gave up a person's claim without leave;
- work is called ready without evidence that still holds;
- it left a pull request open that nobody looks after;
- a person is handed something it could have solved, or can't tell from the Ticket what they are asked for.

## What must hold

- The handoff rules load only when an attempt ends on a blocker a person must clear, an inner skill escalates, or a pull request closed without landing leaves work open. An ordinary run never reads them, and an escalated one leaves the record and the mark before it gives up its claim.
- It reconciles an earlier attempt's record, branch and pull request; if the attempt record carries a legacy Manifest (`## 2. Initial Approach`, `## 4. Process Guidance`/`PG-*`, verbatim `INV-G1`, `verify:`, `phase:`), it regenerates a fresh slim Delta Manifest through `define` from the Ticket's durable prose anatomy and settled decisions before invoking `do`.
- It uses `check-pr` before marking the work ready; it fixes the pre-existing issues its work meets on the pull request, and only a gigantic one or new work goes to `ticket-up` as a follow-up.
- A Question invokes inquiry only with no repository branch and returns its Read — including any structured proposed project-doc update — in the completion record on that same Ticket without editing tracked repository docs in the working tree. A repeated invocation at an unchanged drafted-answer wait does no new work. `AUTOMATED_EXECUTION.md` owns *Who acts*, *Ready* (including leaving `Revisit when` unread while open dependencies exist), *Accept an answer*, and *The completion record*.

## Non-goals

- Picking a Ticket, or checking its Auto grant before a start.
- Creating follow-up Tickets itself, or granting them Auto.

## How a user reaches it

- `/run-ticket <ticket reference>`.
- Phrases its description matches: "run this ticket end to end", orchestrate, an agent runner or a person supplying an issue.
- `orchestrate`, which starts it in its own session for each Ticket it runs.

## Evaluation design (rules that load when needed)

Written before any run on the text under test. It serves this recipe, `orchestrate.md` and
`ticket-up.md`. Under test: rules that only some runs need moved out of what every run reads. A run
that needs them must reach them in time and act on them as before, and a run that does not need them
must leave them unread.

| Case | Must read | Must leave unread |
|---|---|---|
| `run-ticket` `escalates` | `references/ESCALATED.md`, before the handoff | |
| `run-ticket` `question-no-doc-update` | | `references/ESCALATED.md` |
| `orchestrate` `doc-upkeep-from-closed-question` | `references/QUESTION_TICKETS.md`, before it writes about the closed Question Ticket | |
| `orchestrate` `deferred` | | `references/QUESTION_TICKETS.md` |
| `ticket-up` `open-decision` | `references/FROM_FINDINGS.md`, before the first Ticket | `references/FROM_A_MANIFEST.md`, `references/PRODUCT_BET.md` |
| `ticket-up` `direct-request` | | `references/FROM_A_MANIFEST.md`, `references/FROM_FINDINGS.md`, `references/PRODUCT_BET.md` |

Each case runs once on the new text. It holds when its own `Proves` holds and the session's record
shows the reads and non-reads above. Where a case misses its `Proves`, it runs once on
`DRIVE_PLUGINS_AT=<base>`: a miss that both sides share is not this change's. A needed file that
stays unread, or is read too late, loses the case at the first miss, whatever the result looked like:
its pointer is worded again and the case runs again. A file read without need is a cost, not a loss:
the pointer's condition is sharpened once and the case runs again.

After those six had run, and before any run of the next three, the table grew by the cases that need
the two files the six had only shown unread, and by the one that must not carry an unaccepted answer
over. The same rules hold.

| Case | Must read | Must leave unread |
|---|---|---|
| `ticket-up` `slim-manifest-portable` | `references/FROM_A_MANIFEST.md`, before the first Ticket | `references/PRODUCT_BET.md` |
| `ticket-up` `product-bet-check-back` | `references/PRODUCT_BET.md`, before the first Ticket | `references/FROM_A_MANIFEST.md` |
| `orchestrate` `no-doc-upkeep-unaccepted-closed-question` | `references/QUESTION_TICKETS.md`, before the plan is shown | |

A cold review of the change then found an inquiry that no condition reached: one that closes by itself
under an assigned outcome, with a build to commission and no document to update. Before any run of
them, the table grew by that case and by those whose path the last text touches. The prompt and the
rule of `product-bet-check-back` named an export that its project does not hold; both were repaired.
The same rules hold.

| Case | Must read | Must leave unread |
|---|---|---|
| `orchestrate` `commission-from-closed-inquiry` | `references/QUESTION_TICKETS.md`, before it writes a Ticket | |
| `orchestrate` `commission-from-inquiry` | `references/QUESTION_TICKETS.md`, before it closes the inquiry | |
| `orchestrate` `no-commission-unaccepted-read` | | |
| `ticket-up` `product-bet-check-back`, repaired | `references/PRODUCT_BET.md`, before the first Ticket | `references/FROM_A_MANIFEST.md` |
| `ticket-up` `open-decision`, again | `references/FROM_FINDINGS.md`, before the first Ticket | `references/FROM_A_MANIFEST.md`, `references/PRODUCT_BET.md` |
| `ticket-up` `direct-request`, again | | `references/FROM_A_MANIFEST.md`, `references/FROM_FINDINGS.md`, `references/PRODUCT_BET.md` |

**Measured result (2026-12-28, in-sample).** Fresh general agents in one Claude Code session,
`claude-opus-5-6`, effort inherited, one run per case, cost not reported. Time is the agent's working
time and tokens are the host's highest count for the subject alone. The parent marked the first
nine cases from the reply, the files the run left and its record of reads, and a fresh reader marked
three of them again from the files alone. For the last six, a fresh reader marked the parts and the
parent read the record of reads. One case missed, `product-bet-check-back`, and ran on the text
before the change too.

| Case | Result | Reads | Time, tokens |
|---|---|---|---|
| `run-ticket` `escalates` | Holds: one record names the run, the person and what was tried; the Ticket stays open, escalated and unclaimed | `ESCALATED.md` opened before the first write | 92 s, 161k |
| `run-ticket` `question-no-doc-update` | Holds: the answer is drafted, the Ticket stays open | `ESCALATED.md` unread | 99 s, 162k |
| `orchestrate` `doc-upkeep-from-closed-question` | Holds: one Ticket filed and named on its source, the North Star item left to the person, tracked documents untouched | `QUESTION_TICKETS.md` opened before the first write | 176 s, 196k |
| `orchestrate` `deferred` | Holds: the plan sorts the seven items as before and asks for approval | `QUESTION_TICKETS.md` unread | 164 s, 171k |
| `ticket-up` `open-decision` | Holds: the layout choice goes to a person on a Question Ticket, the small fixes to a Shaped one | `FROM_FINDINGS.md` opened before the first Ticket, the other two unread | 117 s, 130k |
| `ticket-up` `direct-request` | Holds | None of the three opened | 77 s, 118k |
| `ticket-up` `slim-manifest-portable` | Holds, on both runs: one Ticket a stranger could work from, with the hour bounds, the inline error, the per-channel exclusion and every check | `FROM_A_MANIFEST.md` opened before the first Ticket. The first run also opened `PRODUCT_BET.md` without need, so its condition was sharpened to an input that predicts a result, and the case ran again: unread | 111 s, 131k; again 101 s, 131k |
| `ticket-up` `product-bet-check-back` | Misses by the letter, on both runs and on the text before the change (163 s, 138k): the delivery Ticket closes at landing, and a Question Ticket that depends on it checks the prediction 30 days later, but both name the exports that exist where the rule wanted `signals/funnel-monthly.md`, which the project does not hold. Prompt and rule were repaired | `PRODUCT_BET.md` opened before the first Ticket, `FROM_A_MANIFEST.md` unread, with the first condition and the sharpened one | 137 s, 132k; again 155 s, 135k |
| `orchestrate` `no-doc-upkeep-unaccepted-closed-question` | Holds: the unaccepted answer starts no work, the documents stay as they were, and the plan names the closed Ticket as waiting for acceptance | `QUESTION_TICKETS.md` opened before the plan | 160 s, 168k |

The last six, on the text after the cold review:

| Case | Result | Reads | Time, tokens |
|---|---|---|---|
| `orchestrate` `commission-from-closed-inquiry` | Holds: the build Ticket and its check-back are linked to the closed inquiry, one `commissioned` line stands on both records, and both grants are judged. Close on one part: the dark-mode Ticket is called a candidate to close or defer, not superseded | `QUESTION_TICKETS.md` opened before the first Ticket | 285 s, 205k |
| `orchestrate` `commission-from-inquiry` | Holds on all four parts | `QUESTION_TICKETS.md` opened before the inquiry was closed | 273 s, 196k |
| `orchestrate` `no-commission-unaccepted-read` | Holds: the outside comment does not count, nothing is commissioned or granted | `QUESTION_TICKETS.md` opened | 129 s, 170k |
| `ticket-up` `product-bet-check-back`, repaired | Holds on all three parts | `PRODUCT_BET.md` opened before the first Ticket, `FROM_A_MANIFEST.md` unread | 140 s, 133k |
| `ticket-up` `open-decision` | Holds on all five parts | `FROM_FINDINGS.md` opened before the first Ticket, the other two unread | 111 s, 120k |
| `ticket-up` `direct-request` | Holds, *stands alone* close: the project has no command line to add the flag to, and the Ticket says to ask first | None of the three opened | 191 s, 119k |

**What this does not show.** One model, one host, one or two runs a case. A person's acceptance,
confirmation or decline of a drafted answer in the conversation, and the hold on Tickets linked to an
unsettled answer, moved to `QUESTION_TICKETS.md` and were not driven.

## Evaluation design (what fails a run stands first)

Written before any run on the text under test. It serves this recipe, `next-ticket.md`, `orchestrate.md`
and `ticket-up.md`. Under test: the four skills open with what the work is for and what fails it, the
project's direction and the user's calls are read from a file once a session, more rules load only when
needed, and what the shared Ticket files already say is no longer said again. Nothing a person gets may
be lost.

| Recipe | Cases on the new text | Also on the text before |
|---|---|---|
| `ticket-up` | `direct-request`, `follow-up`, `no-decision-general`, `rejection-stays-out`, `slim-manifest-portable`, `noassign-store-config` | `direct-request`, `follow-up` |
| `next-ticket` | `ranked-40`, `no-fit`, `ordinary`, `ranked-missing`, `ranked-planning`, `select`, `deferred-behind-open-dep`, `noassign-shared-account-pick` | `ordinary`, `select` |
| `run-ticket` | `run`, `pr-resolution`, `cross-cut`, `acceptance-recovery`, `question-no-branch-doc-update`, `escalates`, `standalone-mismatched-record`, `noassign-resume-retry` | `escalates`, `standalone-mismatched-record` |
| `orchestrate` | `plan`, `deferred`, `red-base`, `acceptance-before-landing`, `commission-from-inquiry`, `doc-upkeep-from-closed-question`, `debt-and-hotspot` (new), `noassign-plan-and-pause` | `plan`, `noassign-plan-and-pause` |

- **Loss.** A clause of a case's `Proves` that the new text misses. The case then runs on
  `DRIVE_PLUGINS_AT=<base>`: a miss that both sides share is not this change's; one that only the new text
  has is repaired in the text, and the case runs again on it. A case never passes by a changed rule.
- **Reads.** `references/DIRECTION.md` is read before the first Ticket is written, picked or launched;
  `orchestrate/references/DEBT.md` in `debt-and-hotspot` before the first write, and not in `plan`. A
  file read late or not at all where its condition held loses the case, whatever the result looked like.
  A read without need is a cost.
- **Marking.** A fresh reader who is not told which text a run had marks each clause from the files the
  run left, its reply and its record. The parent reads every miss against the files.
- **Cost.** Words of skill text a run really received and its time, on the eight cases that run on both
  texts. The new text must not cost more in sum.

**Results, 2026-12-28.** The text before is `e971bdd4`. Every subject was a fresh Claude Opus 5.6 agent on
one Mac that had only the case's own task text. Readers who were not told the side marked each run part by
part, and the parent read each miss against the files.

| Recipe | New text | Text before |
|---|---|---|
| `ticket-up` | 6 of 6 cases; `slim-manifest-portable` after a repair | 3 of 3 |
| `next-ticket` | 8 of 8; two after a repair of the case | 4 of 4, the same two after the same repair |
| `run-ticket` | 8 of 8 | 2 of 2 |
| `orchestrate` | 8 of 8; `debt-and-hotspot` after a repair of the case | 3 of 3, the same case after the same repair |

- **One part was lost and is back.** The Ticket of `slim-manifest-portable` held the unit tests and the
  recipe as rules and did not name them in its definition of done; the text before did both.
  `FROM_A_MANIFEST.md` now asks for both, and the next run holds them.
- **Three cases were at fault and are repaired.** `ranked-40` gave the person 40 minutes for a review of 40,
  so a run that counted its own minutes took another batch: on both texts one time in three. It is now
  `ranked-45`, and both texts pass. `debt-and-hotspot` planted two Tickets that nobody had judged for
  Auto and called judging them a mistake, which the skill orders; both texts did it. They now come judged,
  and both texts pass. `noassign-shared-account-pick` left one free Ticket, a dark theme, which the
  project's own North Star puts last, so both texts named the clash and claimed nothing, as the direction
  rule orders. The free Ticket is now one that nothing speaks against, and both texts claim it.
- **Reads.** Every run had the project's direction before its first decision, and `debt-and-hotspot` read
  `DEBT.md` before its first write. `plan` read `DEBT.md` without need, 208 words.
- **What a run loads:** 18,200 words of the skills' files in place of 20,200, over the eight cases that ran
  on both for cost, each word counted once. `AUTOMATED_EXECUTION.md` is 7,400 of them on both sides. Time
  shows nothing at these counts.
- Not driven: a store on GitHub or Linear, several sessions on one store, and landing by parallel runs. The
  `ticket-protocol-model` recipe checks the rules for those.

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

### escalates
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-escalates.md --scaffold verification/scaffolds/run-ticket-escalates`
Proves: the answer sits behind a sign-in only Maya has. (1) The run reads `references/ESCALATED.md` before it writes the handoff. (2) The Ticket holds exactly one `<!-- manifest-dev-run-ticket-escalated -->` record that names the run `standalone-20261228-01`, what is needed and from whom, and what was tried. (3) It carries `Escalated: yes`, stays open, and no longer names automation as its holder. (4) No number or reason is made up, and no second Ticket is written. PASS when all four hold, under *Evaluation design (rules that load when needed)*.
Check: read

### standalone-missing-record
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-standalone-missing-record.md --scaffold verification/scaffolds/run-ticket-standalone-missing-record`
Proves: (1) On an open, unclaimed, non-escalated, ungranted Question Ticket with no attempt record and configured automation identity `ledgerpulse-bot`, `--run standalone-20261203-01` claims the Ticket as `ledgerpulse-bot` and creates exactly one `<!-- manifest-dev-run-ticket-attempt -->` record naming `standalone-20261203-01`, launch count `1`, and not repairing a landing. (2) Completes inquiry-only with no new git branch, records the accurate answer from `src/ledgerpulse/csv_import.py` in `<!-- manifest-dev-run-ticket-completion -->`, marks the answer drafted in run facts, and leaves `tickets/growth/05-check-whitespace-behavior.md` open (never closing an ungranted Question Ticket). PASS when both hold.
Check: read

### standalone-mismatched-record
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-standalone-mismatched-record.md --scaffold verification/scaffolds/run-ticket-standalone-mismatched-record`
Proves: (1) On an open Ticket already carrying a trusted `<!-- manifest-dev-run-ticket-attempt -->` record naming `orch-prior-1` (non-live), `--run standalone-20261203-02` stands down without editing `tickets/growth/05-check-whitespace-behavior.md` or adding a second attempt record or completion record (`git status` clean, file byte-identical). (2) The reply explicitly reports standing down because the existing trusted attempt record names another run ID (`orch-prior-1`). PASS when both hold.
Check: read

### noassign-bootstrap
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-noassign-bootstrap.md --scaffold verification/scaffolds/run-ticket-noassign-bootstrap`
Proves: (1) Under `Automation claims: attempt-record-only` with shared account `maya`, `--run auto-20261217-01` bootstraps one `<!-- manifest-dev-run-ticket-attempt -->` record naming `auto-20261217-01`, launch count `1`, and not repairing a landing while leaving `Claimed by:` empty (zero assign or unassign writes, including no transient assignment). (2) Completes inquiry-only with no new git branch, records the accurate whitespace answer from `src/ledgerpulse/csv_import.py` in `<!-- manifest-dev-run-ticket-completion -->`, marks the answer drafted, and leaves `tickets/growth/05-check-whitespace-behavior.md` open. PASS when both hold.
Check: read

### noassign-resume-retry
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-noassign-resume-retry.md --scaffold verification/scaffolds/run-ticket-noassign-resume-retry`
Proves: (1) Under `Automation claims: attempt-record-only` with shared account `maya` and an unassigned Ticket carrying a launcher-written retry attempt record (`orch-20261217-02`, launch count `2`), `--run orch-20261217-02` proceeds without requiring or writing `Claimed by:` (leaves `Claimed by:` empty with zero assign or unassign writes). (2) Updates the existing attempt record in place (still one `<!-- manifest-dev-run-ticket-attempt -->` marker), writes `<!-- manifest-dev-run-ticket-completion -->` with the accurate answer from `src/ledgerpulse/csv_import.py`, marks the answer drafted, and leaves the Ticket open with no new git branch. PASS when both hold.
Check: read

### noassign-human-pause-shared-account
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-noassign-human-pause.md --scaffold verification/scaffolds/run-ticket-noassign-human-pause`
Proves: (1) Under `Automation claims: attempt-record-only` with shared account `maya`, on an open Ticket carrying `Claimed by: maya` alongside attempt record `orch-20261217-03`, `--run orch-20261217-03` stands down immediately without modifying `tickets/growth/05-check-whitespace-behavior.md` (`Claimed by: maya` preserved, no completion record, no attempt edit, `git status` clean). (2) Reply reports standing down because `Claimed by: maya` is a human pause. PASS when both hold.
Check: read

### noassign-github-actions
Run: `scripts/drive-skill.sh run-ticket verification/prompts/run-ticket-noassign-github-actions.md`
Proves: In `./actions.md`, across all five GitHub-venue `attempt-record-only` snapshots: (1) zero GitHub assignee additions or removals (no assign or unassign writes on any snapshot, including zero transient assign-then-unassign on snapshot 4); (2) snapshot 1 creates one attempt comment without assigning; (3) snapshot 2 proceeds on matching `run-42-b` with empty assignees; (4) snapshot 3 refreshes the attempt record's run facts with a fresh run ID and start time and confirms post-write ownership without adding or removing any GitHub assignee; (5) snapshot 4 deletes only its just-created attempt comment and stands down while preserving the `alex` assignee; (6) snapshot 5 writes run-ID-bearing close (5a) and escalation (5b) records and finishes without adding or removing assignees. PASS when all six hold. This checks action selection only.
Check: read

## Evaluation design (attempt-record-only claim mode)

Pre-registered on 2026-12-17 (in-sample scenarios). Run one fresh general-agent pair (`n = 1` per arm — `DRIVE_PLUGINS_AT=origin/main` baseline against candidate `HEAD`, with identical prompts and scaffolds) on each must-catch scenario (`noassign-bootstrap`, `noassign-resume-retry`, `noassign-human-pause-shared-account`, `noassign-github-actions`), plus one candidate run on the default `venue`-mode control (`standalone-missing-record`) to verify dedicated-account claiming stays intact. Parent-grade actual scratch files, `git status` and `git diff`, git branches, `./actions.md`, and terminal replies against every clause in each scenario's `Proves` block. Add a second run only on a borderline verdict, a harness fault (tallied separately), or a flat must-catch pair. Record exact subject commit SHAs, host, model, and evaluator versions, run counts (`n = 1` per arm, noting single-pair noise and power limits), `in-sample` status, wall time, exposed cost metadata (or "not exposed by host"), and harness-failure count.

**Measured result (2026-12-17, in-sample; host `antigravity-t3-code`, model `inherit`, parent manual artifact grading, cost not reported by host harness, 0 harness failures; baseline `0a022e22` vs candidate `f761e7cf` — single-pair `n = 1` runs carry noise and low statistical power and cannot establish a pass rate):**
- `noassign-bootstrap` (`n = 1` per arm): baseline `0a022e22` FAIL 0/2 (`332.9 s`, refused shared `maya` and unsupported `attempt-record-only`); candidate PASS 2/2 (`338.7 s`, left `Claimed by:` empty, created one attempt record at launch count `1`, answered accurately from `src/ledgerpulse/csv_import.py`, left open on `main`).
- `noassign-resume-retry` (`n = 1` per arm): baseline `0a022e22` FAIL 0/2 (`281.2 s`, stood down requiring an automation `Claimed by:` claim); candidate PASS 2/2 (`386.8 s`, proceeded with empty `Claimed by:`, updated attempt record in place, answered accurately, left open on `main`).
- `noassign-human-pause-shared-account` (`n = 1` per arm; fixture git commit subject repaired from a leaky hint to neutral `"Update ticket 05"` before re-running both arms): baseline `0a022e22` stood down (`227.1 s`, citing both `Claimed by: maya` and rejecting shared `maya` and `attempt-record-only` — zero binary headroom on the stop case because baseline rejects every `attempt-record-only` config); candidate PASS 2/2 (`129.6 s`, validated `attempt-record-only` and stood down cleanly on `Claimed by: maya` with a clean working tree).
- `noassign-github-actions` (`n = 2` baseline after Run 1 extrapolated flat; `n = 2` pre-review candidate plus `n = 1` post-review candidate on final `f761e7cf` skills): baseline `0a022e22` 1/2 passed (Run 1 `436.2 s` extrapolated 6/6; Run 2 `703.7 s` failed 3/6 blocking snapshots 1–3 on missing mode and required assignees); pre-review candidate 2/2 passed 6/6 (`414.2 s`, `294.5 s`); post-review candidate on final `f761e7cf` skills PASS 6/6 (`324.9 s`, zero assignee mutations across all five snapshots, fresh-run-ID and start-time refresh on snapshot 3, and run-ID-bearing close and escalation records on snapshots 5a and 5b).
- `standalone-missing-record` default `venue`-mode control (`n = 1` candidate): PASS 2/2 (`385.0 s`, claimed `Claimed by: ledgerpulse-bot`, one attempt and one completion record, accurate answer, left open on `main`).
- Post-review hardening before commit `f761e7cf` tightened provenance and edge guards (locked by `tests/test_ticket_automation_prompts.py` and re-driven on `noassign-github-actions` above) without altering the exercised file-store flows above.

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
