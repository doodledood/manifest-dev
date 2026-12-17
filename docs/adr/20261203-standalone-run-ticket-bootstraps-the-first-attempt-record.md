# ADR: Standalone `run-ticket --run` bootstraps only the first attempt record and requires pre-write on retries

## Status
Accepted — amended by 20261214-ticket-runs-stay-with-their-pull-requests: a fourth consecutive repair needs a decision in the same thread while the request stays open; amended by 20261217-attempt-record-only-claim-mode-for-shared-account-stores: under `Automation claims: attempt-record-only`, row *Bootstrap an unattended run* creates the first attempt record and cleans up on post-write stand-down without adding or removing any venue claim or assignee

## Area
Ticketing

## Decided by
An agent in an unattended run, with no review (under explicit delegation to resolve and merge issue #469)

## Context
Issue #469 reported an unspecified case in the unattended Ticket protocol: a standalone bot prompt
invoked `run-ticket <ticket> --run <run-id> --land` without `orchestrate`, on a Ticket carrying no
attempt record. `run-ticket/SKILL.md` assumed every `--run <run-id>` launch had already been
claimed and given launch facts by a launcher such as `orchestrate`, while `AUTOMATED_EXECUTION.md`
had no rule for a missing attempt record under `--run`, left `run-ticket/SKILL.md`'s escalation-ignore
wording conflicting with row *Stand down*, did not explicitly name an unattended `--run --land`
run as a lander on granted Tickets in row *Land*, and left in-place landing repairs unbounded.

The subject sits inside the North Star's Purpose: unattended work a person can delegate and trust,
where each skill stands alone without requiring `orchestrate`.

## Decision
- Add row **Bootstrap an unattended run** to `AUTOMATED_EXECUTION.md` → *Transitions*: when
  `run-ticket --run <run-id>` starts on an open, unescalated Ticket that is unclaimed or held by
  automation and carries **no trusted attempt record yet**, and the session writes as the verified
  automation identity, `run-ticket` claims the Ticket as automation, creates one attempt record
  (`run ID: <id>`, `launch count: 1`, `repairs a landing: no`, start time, and session if named),
  and re-reads the Ticket after writing.
- Post-write re-read cleanup handles both races safely: (a) if another trusted attempt record was
  created first, the run removes only its own non-first comment (leaving the automation claim
  intact) and stands down; (b) if its own comment is first yet a post-write stop now holds
  (closed, escalated, or not held by automation), it deletes that just-created comment, drops any
  automation claim it applied when no other attempt record remains (never a person's), and stands
  down.
- Once any trusted attempt record exists, an unattended `--run` run whose run ID does not match the
  deciding record stands down without writing (row *Stand down*). Admit **An external launcher** in
  `*Who acts*`, row *Launch*, row *Take over*, and row *Escalate* (launching), and broaden rows
  *Launch* and *Take over*'s foreign-run wording to cover another launcher's or standalone run
  (keeping ready-mark adoption on orchestrators via row *Adopt a ready mark*) so an external
  launcher starting a retry, takeover, or relaunch applies rows *Launch*, *Take over*, and
  *Escalate* consistently before starting `--run <new-id>`.
- Reconcile `run-ticket/SKILL.md` → *Resolve and claim*: Auto remains unchecked to begin and
  neither Auto nor an escalation mark stops a hand run, while unattended `--run` obeys the
  escalation stop in rows *Bootstrap an unattended run* and *Stand down*.
- Update *Who acts*, row *Land*, row *Escalate* (`steps 2–4`), *The attempt record*, and *Landing*:
  an unattended `--run --land` run may land its own ready run only after positively verifying the
  Ticket's stored `Auto` grant (never landing an ungranted Ticket), and before each in-place
  landing repair in *Landing* steps 3 or 4 it sets `repairs a landing: yes` and computes the next
  launch count per *The attempt record* (one on the first landing repair after a non-repair
  outcome, then one more on each consecutive repair), escalating past three consecutive repairs
  (row *Escalate*).

## Alternatives Considered
- **Strict pre-write only (Option 2 — refuse every missing attempt record under `--run`)**: Keeps
  all launch writes inside external launchers, but breaks standalone bot prompts (`NORTH_STAR.md`
  *Each piece stands alone*) by forcing every external runner to duplicate claim, comment-marker,
  and post-write race logic, or tempting callers to drop `--run` into hand-run mode (which ignores
  escalation and ungranted `--land` limits).
- **Unconditional record creation / overwrite on `--run` (naive Option 1)**: Allowing `--run` to
  overwrite an existing record whose run ID differs would resurrect overtaken `orchestrate` runs,
  clobber human claims or escalations, and break single-record ownership.

## Consequences

### Positive
- Standalone bots and external runners can invoke `run-ticket <ticket> --run <id> [--land]` on a
  fresh Ticket without duplicating attempt-record creation or dropping `--run` safety guarantees.
- Overtaken `orchestrate` runs can never bypass row *Stand down* because winning attempt records
  are never deleted, so an overtaken run never sees an absent record.
- TLA+ model checking (`standalone`, `standalone-land`, and `prefix-standalone`) verified the new
  races across `Orchs`, `Standalone`, and human/adversarial events, preserving `TheRec.timedOut` on
  `RWriteReady` for non-orchestrator runners (which have no live holder refreshing their start time).

### Evidence and its limits
- `verification/models/ticket-protocol/` (`standalone`: 434,434 distinct states; `standalone-land`:
  431,226 distinct states; `prefix-standalone` expected `OneAttemptRecord` violation;
  `prefix-standalone-cap` expected `LandingRepairsBounded` violation in 2,772 distinct states)
  passes TLC with zero violations on the fixed protocol and catches both unverified bootstrap and
  uncapped in-place landing repairs.
- Pre-registered in-sample behavior drives (`verification/recipes/run-ticket.md`, host
  `antigravity-t3-code`, model `inherit`, cost/tokens not reported by host harness, 0 harness
  failures) show paired discrimination on `standalone-missing-record` (`DRIVE_PLUGINS_AT=origin/main`
  `374e3544`: FAIL 0/2 in 448.4 s — stood down without claiming or answering; `HEAD`: PASS 2/2 in
  355.2 s — bootstrapped under row *Bootstrap an unattended run*, claimed as `ledgerpulse-bot`,
  created one attempt record at launch count `1` / `repairs a landing: no`, answered accurately,
  left the ungranted Question Ticket open) and pass `standalone-mismatched-record` on `HEAD`
  (PASS 2/2 in 189.4 s — stood down without writing against `orch-prior-1`). These drives test
  file-store Question Tickets in-sample; GitHub API comment deletion races are covered by the TLA+
  model rather than live GitHub mutations.

### Negative
- Standalone launchers performing retries or takeovers on a Ticket that already has an attempt
  record must still implement the row *Launch* pre-write contract before invoking a new `--run`.
- Adds one row to `*Transitions*` and one post-write re-read on first standalone launch.

## Enforced by
partly — `tests/test_ticket_automation_prompts.py`
(`test_standalone_run_ticket_bootstraps_first_record_and_stands_down_on_mismatch`,
`test_unattended_run_ticket_told_to_land_requires_grant_and_caps_in_place_repairs`,
`test_run_ticket_has_exact_input_and_dispatch_boundaries`, `test_no_other_file_restates_a_move`,
`test_no_two_rows_state_one_condition`), `tests/test_ticket_protocol_model.py`,
`verification/recipes/ticket-protocol-model.md` (`standalone`, `noassign`, `prefix`), and
`verification/recipes/run-ticket.md` (`standalone-missing-record`, `standalone-mismatched-record`,
`noassign-bootstrap`, `noassign-github-actions`); `test_attempt_record_only_unattended_moves_leave_venue_claims_untouched`
(in `tests/test_ticket_automation_prompts.py`) holds the `attempt-record-only` amendment.
Runtime venue API behavior beyond the model's bound stays judgment.

## Revisit when
External launchers routinely need `run-ticket --run` to take over timed-out failed runs on its own
without pre-writing launch facts, observed in repeated stand-down reports from standalone bots in
`doodledood/manifest-dev` issues.

## Source
- Issue: https://github.com/doodledood/manifest-dev/issues/469
- Related: Amends [20261108-the-ticket-protocols-moves-have-one-owning-table](20261108-the-ticket-protocols-moves-have-one-owning-table.md), [20261018-orchestrate-lands-and-run-ticket-stops-at-a-ready-pull-request](20261018-orchestrate-lands-and-run-ticket-stops-at-a-ready-pull-request.md), [20260812-run-ticket-owns-attempt-not-dispatch](20260812-run-ticket-owns-attempt-not-dispatch.md); see also [20261019-the-comment-the-venue-created-first-decides-each-ticket-fact](20261019-the-comment-the-venue-created-first-decides-each-ticket-fact.md)
