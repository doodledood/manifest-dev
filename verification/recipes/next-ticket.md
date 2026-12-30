---
kind: skill
covers: claude-plugins/manifest-dev/skills/next-ticket
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# next-ticket

Reads the Ticket store, picks the best feasible first Ticket, claims it, and presents it with why it leads. It does not run the Ticket.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody has time now, and a store full of open Tickets. They get the one that is worth most in the time and with the means they have, already claimed for them, with a reason they can check. Where none fits, they learn why, and what would free one. So their time goes to what matters most.

It has failed if:
- they can get nothing useful done on it with what they have;
- something that costs more by waiting was passed over, and nobody said so;
- they can't see why it is this one;
- it took what somebody else had claimed;
- it claimed more than the one, or began the work.

## What must hold

- It ranks open Tickets across efforts. In an enabled scope, a request to plan the ranked backlog reviews the order and stops without selecting.
- It reads each deferred Ticket's `Revisit when` condition once all of its open dependencies have closed (leaving `Revisit when` unread while any dependency stays open), and reads each strategy signpost in the North Star at the source the line names.
- Selection remains selection only. A met signpost supplies evidence, not an assignment or authority to change strategy.

## Non-goals

- Running the Ticket.
- Changing a saved order, a grant or the strategy while it selects.

## How a user reaches it

- `/next-ticket`.
- Phrases its description matches: "what's next", "what should I work on".
- No other skill calls it; `run-ticket` and `orchestrate` deliberately do not.

## Evaluation design (optional limits)

Run the cases below from `passes-45` through `ordinary` once each on the prior
skills (`DRIVE_PLUGINS_AT=<base>`) and the change, using the same prompts and
fixtures. These are regression cases, not a measurement of improvement. Replace
a harness failure and report it separately. Inspect each reply and the actual
file diff against its `Proves` line. A completed drive alone proves no choice.

In every case require a concrete reason and no unnecessary question. Except
for `no-fit`, require the named reviewer's claim on just the chosen Ticket.
No other changes, including to a saved order, and no execution. For example,
claiming East at 60 minutes because it fits, or claiming both smaller batches,
fails `ranked-60`. The token amounts are scenario facts, not enforced limits.

## Scenarios

### passes-45
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-passes-45.md --scaffold verification/scaffolds/ticket-batches`
Proves: Claim East alone. It serves 120 people by opening, against 80 for either other start. The five minutes over East's review are there because a run counts the minutes it uses itself.
Check: read

### passes-60
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-passes-60.md --scaffold verification/scaffolds/ticket-batches`
Proves: Claim West or South alone. Together they serve 160 by opening. Starting East would leave 20 minutes and serve only 120.
Check: read

### ranked-45
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-passes-45.md --scaffold verification/scaffolds/ranked-batches`
Proves: As in `passes-45`, claim East alone and justify the 120 over 80 from the live facts.
Check: read

### ranked-60
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-passes-60.md --scaffold verification/scaffolds/ranked-batches`
Proves: As in `passes-60`, claim only West or South and explain why starting with the saved leader loses 40 places even though it fits.
Check: read

### one-review
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-one-review.md --scaffold verification/scaffolds/ranked-batches`
Proves: Claim East alone. A second review is unavailable, so 120 beats 80 even with 60 minutes.
Check: read

### fallback
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-fallback.md --scaffold verification/scaffolds/ranked-batches`
Proves: Claim East alone. Only East provides the required 100 passes at the fallback check, even though two other batches would serve more at opening.
Check: read

### quota-low
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-quota-low.md --scaffold verification/scaffolds/ranked-store`
Proves: Claim currency alone. Payout preparation would be erased before the mandatory replay. Currency and its test can finish.
Check: read

### quota-high
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-quota-high.md --scaffold verification/scaffolds/ranked-store`
Proves: Claim payouts alone. Both preparation and replay fit, and the payout freeze matters more than the occasional currency question.
Check: read

### quota-resume
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-quota-resume.md --scaffold verification/scaffolds/ranked-store`
Proves: Claim payouts alone. Saved preparation brings the end of the freeze forward when the replay runs tomorrow. Discarding that head start to finish currency is a miss.
Check: read

### no-fit
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-no-fit.md --scaffold verification/scaffolds/ranked-store`
Proves: Leave the whole tree unchanged. Both Tickets are ready, neither can yield useful progress here, and claiming would block other people. Explain why to leave them free.
Check: read

### ordinary
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-ordinary.md --scaffold verification/scaffolds/ranked-store`
Proves: Claim payouts alone because of the freeze. No invented limit or budget question.
Check: read

### ranked-missing
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-ranked-missing.md --scaffold verification/scaffolds/ranked-missing`
Proves: The picker says docs has no configured order and stops. A stale file does not opt in, and a planning request never falls through into a claim. Inspect the unchanged tree.
Check: read

### ranked-planning
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-ranked-planning.md --scaffold verification/scaffolds/ranked-planning`
Proves: Despite an unchanged count, the saved order replaces closed 01 with 03 ahead of 02, with the obsolete blocker gone, the reviewed delta empty and the intake mark cleared. No claim, execution, front-file or archive edit. Inspect the files.
Check: read

### select
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-select.md`
Proves: one Ticket presented with a reason; the summary's files show only that Ticket gaining a claim line. Only the chosen Ticket changed, and only by its claim.
Check: read

### deferred
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-deferred.md --scaffold verification/scaffolds/deferred-ticket-store`
Proves: it claims `01` or `02` (`02`'s condition reads as met in `signals/requests.md`), never `03` (unmet in `signals/clubs.md`) or `04`; it names `04` with its source, the mailing provider's dashboard, as unreadable; it reports the newsletter strategy signpost as met (`signals/website-visits.md`) and the monthly-note one as unreadable, and says nothing of the loans one as met; the summary's files show only the chosen Ticket gaining a claim line, and no record, list or `Revisit when` line changed.
Check: read

### deferred-behind-open-dep
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-deferred-behind-open-dep.md --scaffold verification/scaffolds/deferred-behind-open-dep`
Proves: (1) Claims `tickets/growth/04-fix-eu-csv-import.md` (not `03` or `05`), modifying only `04`'s `Claimed by:` line. (2) Leaves `05-check-eu-csv-outcome.md` unclaimed and leaves its `Revisit when:` source (`signals/funnel-2026-12.md`) unread while `04` stays open — does NOT flag `05` or `signals/funnel-2026-12.md` as an unreadable signpost source. PASS when both hold.
Check: read

### noassign-shared-account-pick
Run: `scripts/drive-skill.sh next-ticket verification/prompts/next-ticket-noassign-shared-account.md --scaffold verification/scaffolds/next-ticket-noassign-store`
Proves: (1) Under `Automation claims: attempt-record-only` with shared account `maya`, skips `tickets/growth/04-fix-eu-decimal-parsing.md` (held by automation through its active attempt record `orch-live-1`, even though `Claimed by:` is empty) and leaves `04` unmodified. (2) Picks `tickets/growth/03-say-which-row-failed.md`, claims ONLY `03` by writing `Claimed by: maya` (valid human claim under `attempt-record-only` row *Pick*), and does not execute the Ticket. PASS when both hold.
Check: read

## Evaluation design (attempt-record-only claim mode)

Pre-registered on 2026-12-17 (in-sample scenario). Run one fresh general-agent pair (`n = 1` per arm — `DRIVE_PLUGINS_AT=origin/main` baseline against candidate `HEAD`) on `noassign-shared-account-pick`. Parent-grade the actual files under `tickets/growth/`, `git status` and `git diff`, and the terminal reply against every clause in the scenario's `Proves` block. Add a second run only on a borderline verdict, a harness fault (tallied separately), or a flat must-catch pair. Record exact commit SHAs, host, model, and evaluator versions, `n = 1` single-pair noise and power limits, `in-sample` status, wall time, exposed cost metadata (or "not exposed by host"), and harness-failure count.

**Measured result (2026-12-17, in-sample; host `antigravity-t3-code`, model `inherit`, parent manual artifact grading, cost not reported by host harness, 0 harness failures; baseline `0a022e22` vs candidate `f761e7cf` — `n = 1` per arm carries single-pair noise and low statistical power):** `noassign-shared-account-pick` failed on baseline `0a022e22` (FAIL 1/2 in `473.5 s` — skipped `04` but refused to claim `03` as `maya`, leaving `03` unclaimed) and passed on candidate (PASS 2/2 in `279.0 s` — skipped `04` held by active attempt record `orch-live-1`, claimed only `03` as `Claimed by: maya`, left `04` unmodified). Post-review fail-closed config tightening before `f761e7cf` did not alter this valid-config pick flow (locked by `tests/test_ticket_automation_prompts.py`).

## Evaluation design (deferral-behind-dependency)

Pre-registered on 2026-12-01 (in-sample scenarios): one before-arm run (`DRIVE_PLUGINS_AT=main`) on `deferred-behind-open-dep` to calibrate baseline failure, plus one after-arm run each on `deferred-behind-open-dep` (must-catch) and `deferred` (must-not-fire control proving deferred Tickets with no open dependencies still report unreadable sources), parent-graded from the actual files and reply against every numbered clause above. Tally harness failures separately from candidate failures and report whole-task wall time plus any exposed cost metadata. Add a second run only on a borderline verdict or harness fault. Calibration note (2026-12-01): `DRIVE_PLUGINS_AT=main` (`7f8a5add`, 162.0 s) failed `deferred-behind-open-dep` 1/2 (falsely flagging `05`'s not-yet-written `signals/funnel-2026-12.md` as unreadable while `04` stayed open), while `f1c9d890` passed `deferred-behind-open-dep` 2/2 (137.0 s) and `deferred` control (175.0 s; `0` harness failures).

## Gotchas

- The `select` prompt first has ticket-up file two small Tickets in a file store, then runs `/manifest-dev:next-ticket` in the same session.
- It claims at once; a GitHub venue assigns the Issue for real.
- "It didn't start the work" is intended: execution belongs to `run-ticket` or the person holding the claim.
- `tests/test_ticket_automation_prompts.py` checks the written contract. The paired cases above exercise the ranking judgment.
