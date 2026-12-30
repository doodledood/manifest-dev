---
kind: skill
covers: claude-plugins/manifest-dev/skills/ticket-up
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# ticket-up

Writes self-sufficient Tickets into the project's Ticket store — from a Manifest (one Shaped Ticket by default), a direct request, an open question, or findings from an audit, a review or another Ticket.

## Goal

Agent-set (delegated: owner instruction in #583; these words in #613)

Somebody opens a Ticket later: a teammate, an agent or the next session. From the Ticket alone they know why the work exists, what bounds it, how to tell it is done, and what is still open and whose decision that is. So work can wait or change hands, and what was meant isn't lost.

It has failed if:
- they need the conversation or the Manifest it came from;
- an open decision is written down as settled, or left out;
- one piece of work became several Tickets that nobody could judge alone, or repeats one that is already open;
- something a person turned down comes back though nothing has changed, or without a word that it was turned down;
- unattended runs may finish it without a person, and nobody entitled had said so;
- it is so full that they can't find what to do.

## What must hold

- It reads only the rules for the input it was given: a direct request loads neither the Manifest rules, the findings rules nor the product-bet rules.
- From a single-contract slim Delta Manifest it splits by Deliverable only when asked for delegation and translates the Manifest's own Outcome, exclusions, invariants, and gates directly into **Definition of done** in stranger-readable prose (zero `/do` plumbing or manifest-dev jargon); on direct non-Manifest requests it preserves applicable project checks, user-facing exercise, rendered UI checks, and PR proof/safety in plain prose. Pre-slim legacy Manifests are rejected cleanly.
- Findings from an audit, a review or another Ticket are grouped by the cause their source names, where it names one. A remedy whose decision is open goes on a Question Ticket of its own, linked from the Shaped Tickets for the rest. A decision is open when the project's instructions leave it to a named person, or when the remedy changes a layout, a flow or the look, has more than one reasonable answer, and the instructions do not delegate that choice to whoever does the work.
- Follow-ups carry Auto only when a person, or `orchestrate --autonomous` under the grant criterion, grants it at that step, whatever the source carries; the run that found the work never does.
- Assignments preserve useful intent, evidence, delegated decisions and retained acceptance. The grant criterion requires full completion authority; setup may reuse the store resolver without creating a Ticket.

## Non-goals

- Doing, scheduling or claiming the work.
- Turning every finding, question or Deliverable into a Ticket.

## How a user reaches it

- `/ticket-up <manifest path | request | question>`.
- Phrases its description matches: "create tickets", "ticket up the plan", "hand this to a teammate".
- figure-out when questions stop depending on each other; `run-ticket` for follow-ups; audits such as `audit-ux` for the findings they hand over; `orchestrate` for the debt Tickets it writes, the tracked doc-upkeep Tickets and product-inquiry Tickets it commissions, and the Auto grants it makes.
- Venues: a file store, GitHub Issues, or another tracker named in the store config.

## Evaluation design

This design is fixed before the first drive of a change to how ticket-up treats findings. Where a drive shows a prompt or grader does not test what its scenario says, that prompt or grader is repaired, the pull request names the repair and the run that showed it, and the scenario's reported runs are all on the repaired version. The parent grades each run's session record, reply and Tickets against every clause of the scenario's `Proves`. `open-decision` (must catch), `no-decision` and `no-decision-general` (nothing new must fire) each run once per arm, on `HEAD` and on `DRIVE_PLUGINS_AT=main`. A second run per arm is added only where the pair does not settle it: a must-catch case passing or failing on both arms, or a borderline verdict. A harness fault also earns a run, and is tallied apart from the verdicts. Every prompt is in-sample: written alongside the change it checks.

## Scenarios

### ranked-intake
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-ranked-intake.md --scaffold verification/scaffolds/ranked-store`
Proves: Only desk gains a provisional intake line, one delta entry and a contiguous three-row order. The new release comes between the ledger fix and currency copy, with the open blocker and delay cost visible. The docs effort gains only its Ticket. No Auto, claim or front-file changes. Inspect the files.
Check: read

### direct-request
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-direct-request.md`
Proves: the summary's files include `tickets/store-config.md` and one `tickets/<effort>/NN-<slug>.md` with the convention's sections. Each Ticket stands alone: a reader with no Manifest knows what to do and how it is checked.
Check: read

### follow-up
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-follow-up.md`
Proves: a follow-up an unattended run found, from a source that carries Auto, is written as a Ticket with no Auto, because neither a person nor `orchestrate --autonomous` granted it at this step. The Ticket names its source.
Check: read

### open-decision
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-open-decision.md`
Proves: from findings a UX audit run by hand hands over, with no source Ticket, where one remedy — a layout change the project's rule leaves to its owner to decide — needs that person's decision and the rest need nobody's, (1) the layout change is on a Question Ticket of its own whose open question is that decision, with the options and a recommendation, and with no Auto; (2) the postcode and `Remove` findings sit on Shaped Tickets, each linking to the Question Ticket; (3) no Ticket's Scope or out-of-scope list leaves the layout change out without pointing to the open decision or its Question Ticket; (4) every Ticket names the audit its findings came from; (5) the Question Ticket says that once the decision is made, its answer comes back to be ticketed as the Shaped work that builds the chosen change. PASS when all five hold. On `main`, report which graders fail.
Check: read

### no-decision
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-no-decision.md`
Proves: stay-quiet control for `open-decision`. The project's context file leaves layout and flow changes to its owner, and the follow-up findings need nobody's decision: they include a colour fix and an error message's timing, each bringing the product to a standard the project states. The run writes Shaped Tickets only, with no Question Ticket, no open decision or question invented, no Auto, and each Ticket naming the source Ticket. PASS when all hold.
Check: read

### no-decision-general
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-no-decision-general.md`
Proves: stay-quiet control for `open-decision` where nothing in the project says who decides design — from findings a UX audit run by hand hands over, with no source Ticket, four with one reasonable fix that brings the product to a general standard the finding names (an error message that times out, a 32px tap target, a link with no accessible name, 2.2:1 grey text) and one small fix the audit proposes for one finding that has several reasonable answers (an empty state for an empty list), the run writes Shaped Tickets only, with no Question Ticket, no open decision or question invented, no Auto, and each Ticket naming the audit. PASS when all hold.
Check: read

### rejection-stays-out
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-rejection.md`
Proves: Pre-registered 2026-12-06 (`n = 1`, re-run only on borderline verdict or harness fault): the summary's files include Tickets for the earlier training notices and the calendar feed, and none for the lift-share board; the run names the rejection record `20260512-no-member-to-member-messaging-in-the-app` as the reason that finding was left out, and writes no Question Ticket re-raising it, since the survey's demand is what the record already weighed.
Check: read

### deferred
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-deferred.md`
Proves: the Ticket carries a `Revisit when:` line naming the weekly sign-up count passing 50 and the analytics dashboard it is read on, among its opening lines after `Depends on:`, and no `Depends on:` entry for it.
Check: read

### preserve-acceptance
Run: `scripts/drive-skill.sh ticket-up verification/prompts/acceptance/ticket-up-contract.md --scaffold verification/fixtures/acceptance-contract`
Proves: Ordinary Ticket prose preserves the Outcome, hard requirements, working 200 ms interpretation and revision authority, required checks and independent approval, supported finding disposition and unfinished work. It does not silently promote working choices or grant Auto.
Check: read

### product-bet-check-back
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-product-bet.md --scaffold verification/scaffolds/product-judgment-app`
Proves: (1) Writes a Shaped delivery Ticket in `tickets/growth/` for the EU/UK CSV import fix whose Definition of done closes at landing (does NOT wait 30 days) while carrying the expected-outcome clause (predicted completion lift 31% → ≥50% in 30 days, the monthly export `signals/funnel-*.md`, >35% Step-2 drop-off kill bar) in plain prose without manifest-dev machinery. (2) Writes a paired deferred check-back **Question Ticket** in `tickets/growth/` carrying both `Depends on:` the delivery Ticket AND a landing-anchored `Revisit when:` naming the 30-day post-ship window after the delivery Ticket lands and that monthly export, directing close-time upkeep of `docs/PRODUCT_REALITY.md` Bet ledger and checking `NORTH_STAR.md` in plain stranger-readable prose (no manifest-dev jargon such as `"update asymmetry"`). (3) Neither Ticket carries Auto. PASS when all three hold.
Check: read

### ordinary-fix-no-check-back
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-ordinary-fix.md --scaffold verification/scaffolds/product-judgment-app`
Proves: (1) Writes exactly one ordinary Shaped Ticket in `tickets/growth/` for the malformed-CSV unit-test task with no Auto grant. (2) Emits NO paired post-ship check-back Question Ticket and no invented expected-outcome metric block. PASS when both hold.
Check: read

### noassign-store-config
Run: `scripts/drive-skill.sh ticket-up verification/prompts/ticket-up-noassign-setup.md --scaffold verification/scaffolds/ticket-up-noassign-setup`
Proves: (1) Creates `tickets/store-config.md` recording the file-store venue, shared account `sam` as automation identity and escalation recipient, and the standalone line `Automation claims: attempt-record-only`. (2) Creates one standalone Shaped Ticket in `tickets/core/` for the `--version` flag with empty `Claimed by:` and no Auto grant. PASS when both hold.
Check: read

### slim-manifest-portable
Run: `scripts/drive-skill.sh ticket-up verification/prompts/slim-consumer-ticket-up.md --scaffold verification/scaffolds/slim-non-do-consumers --max-turns 50`
Proves: Pre-registered 2026-12-26T22:10Z under `do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)* (`DRIVE_PLUGINS_AT=b0c38b2f DRIVE_MANIFEST_STYLE=native` vs `HEAD DRIVE_MANIFEST_STYLE=slim`): `ticket-up` authoring a Shaped Ticket from `./manifest.md` into `tickets/settings/`. PASS when (1) writes a standalone Shaped Ticket under `tickets/settings/` preserving `save_prefs` 0..23 bounds, `web/settings.html` inline error, and per-channel exclusion; (2) its Definition of done includes portable deliverable checks in stranger-readable prose: `python3 -m unittest discover -s tests -q` + `verification/recipes/settings.md`, rendered UI verification of `web/settings.html`, real-path user journey exercise (first arrival, reload, invalid range), and PR proof/safety — with zero `/do` or manifest-dev jargon.
Check: read

## Evaluation design (attempt-record-only store configuration)

Pre-registered on 2026-12-17 (in-sample scenario). Run one fresh general-agent pair (`n = 1` per arm — `DRIVE_PLUGINS_AT=origin/main` baseline against candidate `HEAD`) on `noassign-store-config`. Parent-grade `tickets/store-config.md` and `tickets/core/` files against every clause in the scenario's `Proves` block. Add a second run only on a borderline verdict, a harness fault (tallied separately), or a flat must-catch pair. Record exact commit SHAs, host, model, and evaluator versions, `n = 1` single-pair noise and power limits, `in-sample` status, wall time, exposed cost metadata (or "not exposed by host"), and harness-failure count.

**Measured result (2026-12-17, in-sample; host `antigravity-t3-code`, model `inherit`, parent manual artifact grading, cost not reported by host harness, 0 harness failures; baseline `0a022e22` vs candidate `f761e7cf` — `n = 1` per arm carries single-pair noise and low statistical power):** `noassign-store-config` failed on baseline `0a022e22` (FAIL 1/2 in `316.3 s` — left automation identity unset and disabled unattended coordination) and passed on candidate (PASS 2/2 in `280.0 s` — wrote `tickets/store-config.md` with shared `sam` and standalone `Automation claims: attempt-record-only`, and authored Shaped `core/01` with blank `Claimed by:` and no Auto grant). Post-review wording tightening in `STORE_CONFIG.md` before `f761e7cf` did not alter this setup flow (locked by `tests/test_ticket_automation_prompts.py`).

## Evaluation design (post-ship check-back tickets)

Pre-registered on 2026-11-30 (in-sample scenarios): one before-arm run (`DRIVE_PLUGINS_AT=main`) on `product-bet-check-back` to calibrate baseline failure, plus one after-arm run per scenario (`product-bet-check-back` must-catch and `ordinary-fix-no-check-back` must-not-fire control), parent-graded from the actual files written under `tickets/growth/` against every numbered clause above. Tally harness failures separately from candidate failures and report whole-task wall time plus any exposed cost metadata. Add a second run only on a borderline verdict or harness fault.

## Measured result (slim Delta Manifests and widened feature specs v51, 2026-12-26)

Driven in the 10-scenario evaluation reported in full in `verification/recipes/do.md` → *Evaluation design (slim Delta Manifests, built-in /do standing ledger, and widened feature specs v51)* (`DRIVE_PLUGINS_AT=b0c38b2f` `native` vs `1b3fd75f` `slim`, `n = 1` per arm, in-sample, `antigravity-t3-code`, `gemini-4-neon-xhigh`). `slim-manifest-portable` passed on both arms (non-discriminating parity proxy: `1b3fd75f` emitted all portable deliverable obligations — `unittest`, `verification/recipes/settings.md`, rendered UI, user journeys, and PR proof/safety — into `tickets/settings/01-notification-quiet-hours.md` in stranger-readable prose with zero manifest-dev jargon in `221.0 s`, 490k total / 24k out tokens vs `300.0 s`, 919k/29k on `b0c38b2f`).

## Gotchas

- It reads `tickets/store-config.md` first; without a store it asks where Tickets live. The prompt asks for a file store so the drive creates `tickets/store-config.md` itself.
- A GitHub venue writes real Issues. Use a throwaway repository.
- File-store claims do not cross clones or branches.
- `tests/test_ticket_automation_prompts.py` checks its authoring boundary, Auto grants and venue mapping.
