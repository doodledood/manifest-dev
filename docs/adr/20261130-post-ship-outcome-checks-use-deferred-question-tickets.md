# ADR: Post-ship outcome checks use existing deferred Question Tickets

## Status
Accepted

## Area
Ticketing

## Decided by
The user

## Context
`setup-project`'s product starter principles already state that each feature names the observable result that will show it worked and where to read it before it is built. In practice, `ticket-up`, `run-ticket`, and `AUTOMATED_EXECUTION.md` carry no expected-outcome check and close every Shaped Ticket as soon as its pull request merges.

Keeping a delivery Ticket open through a multi-week post-ship observation window would block dependent Tickets on already-merged code and bloat open-set queries. Closing the delivery Ticket and attaching the outcome check to it makes the check invisible because `next-ticket` and `orchestrate` query only open Tickets.

## Decision
- **Keep delivery Ticket closure at landing.** A Shaped delivery Ticket may carry an optional expected-outcome clause (predicted observable result, source, observation window, and kill/revert bar) and still closes as `done` when its landing is observed, unblocking dependents immediately.
- **Track post-ship verification as a deferred Question Ticket.** When a shaped product bet warrants post-ship verification, `ticket-up` emits a paired deferred Question Ticket carrying `Depends on:` the delivery Ticket and `Revisit when: <window or exposure condition> — read <source>`.
- **Close the learning loop on existing mechanics.** Because deferred `Revisit when` is already proven in `AUTOMATED_EXECUTION.md` and `TicketProtocol.tla`, this adds zero new Ticket states. Every `next-ticket` and `orchestrate` sort automatically surfaces the check once its observation window matures, and closing that Question Ticket records the observed result in the project's product reality surface Bet ledger and updates `NORTH_STAR.md` under its update asymmetry (lowering states inline on contrary evidence, and flagging contradictions or proposed fills for an authorized ruling).

## Alternatives Considered
- **Keep the delivery Ticket open in an `observing` state until post-ship results arrive:** stalls dependent Tickets for weeks, bloats open-set scans, and adds new lifecycle states to `AUTOMATED_EXECUTION.md`, venue references, status pages, and `TicketProtocol.tla`.
- **Store post-ship checks on closed delivery Tickets and scan closed history on every sort:** breaks the O(open) scaling invariant of the Ticket Store and turns closed history into live queue state.

## Consequences

### Positive
- Closes the post-ship feedback loop with zero new states in `TicketProtocol.tla` or `AUTOMATED_EXECUTION.md`.
- Surfacing post-ship checks rides normal `next-ticket` and `orchestrate` sorts rather than depending on anyone remembering to check back.

### Negative
- Each product bet with a post-ship outcome check creates a paired deferred Question Ticket, modestly increasing open-ticket volume while observation windows are pending.

## Enforced by
partly — `tests/test_product_judgment.py::test_post_ship_outcome_checks_use_deferred_question_tickets_without_holding_delivery_open` and `tests/test_orchestrate_sort.py` pin `define` (`SKILL.md` + `MANIFEST.md`) non-binding expected-outcome clauses, landing-anchored paired check-back Question Tickets in `ticket-up` and `TICKET_CONVENTION.md`, deferral-behind-dependency handling in `AUTOMATED_EXECUTION.md`/`orchestrate`/`next-ticket`, and the headless no-branch doc-update handoff across `run-ticket` and `orchestrate`; `verification/recipes/define.md` (`product-bet-expected-outcome`, `ordinary-fix-no-expected-outcome`), `verification/recipes/ticket-up.md` (`product-bet-check-back`, `ordinary-fix-no-check-back`), `verification/recipes/next-ticket.md` (`deferred-behind-open-dep`, `deferred`), `verification/recipes/run-ticket.md` (`question-no-branch-doc-update`, `question-no-doc-update`), and `verification/recipes/orchestrate.md` (`doc-upkeep-from-closed-question`, `no-doc-upkeep-unaccepted-closed-question`) drive must-catch and must-not-fire behavior in-sample. Whether live projects consistently distinguish product bets from routine work and close the post-ship learning loop stays judgment.

## Revisit when
Issues or closed check-back Question Tickets in `doodledood/manifest-dev` GitHub Issues show deferred Question Tickets repeatedly failing to surface or close the post-ship learning loop; read open and closed issues in `doodledood/manifest-dev`.

## Source
- Session: figure-out session on product and strategic decision autonomy, 2026-11-30.
- Related: see also 20261021-the-north-star-opens-with-its-end-and-signposts-reopen-choices-and-deferred-work, 20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority, 20261130-opt-in-product-reality-surface-holds-live-evidence-and-bet-calibration
