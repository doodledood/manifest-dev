# ADR: Opt-in product reality surface holds live evidence, bottleneck diagnosis, and bet calibration

## Status
Accepted

## Area
Project context

## Decided by
The user

## Context
Every existing repository surface in manifest-dev deliberately excludes live user/business reality and post-ship bet outcomes: `NORTH_STAR.md` holds standing direction and forbids live readings or tactics (`20261021-the-north-star-holds-what-decisions-are-judged-against`), `docs/adr/` holds immutable decisions, `CONTEXT.md` holds vocabulary, and `~/.manifest-dev/logs/` is machine-local. As a result, `orchestrate/references/OUTCOME.md` points to an "existing project record" for durable findings that does not exist, and agents making product calls lack both a grounded picture of current reality and any record of whether prior shipped bets worked.

Mixing fast-changing metrics, mutable diagnoses, and append-only history into a mandatory always-loaded file would repeat the nine-field North Star bloat documented in `20261021-the-north-star-holds-what-decisions-are-judged-against` and create merge hotspots under parallel runs.

## Decision
- **Keep `NORTH_STAR.md` pure** as standing direction (ends, measures, principles, existential bets, and the derived Strategy list).
- **Add one narrow, opt-in, on-demand product reality surface** (not resident in the project context file, and never forced onto code-only repositories by `setup-project`), split by decay rate into three bounded parts:
  1. **Sources map** — durable pointers to where live reality is read (analytics, support, billing, live app).
  2. **Current bottleneck and dated snapshot** — every reading carries `as-of YYYY-MM-DD` and its source; product inquiry and review treat readings past their relevant window as stale leads to re-verify at the source, never as ground truth.
  3. **Bounded Bet ledger** — records each bet's Ticket, predicted observable signal and window, observed post-ship outcome, and calibration takeaway, rolling older rows off to linked closed check-back Question Tickets.
- **Self-maintaining upkeep:** updates ride two existing beats — `figure-out` docs mode when reality or a bottleneck is investigated, and closing a post-ship outcome-check Question Ticket — so upkeep depends on no separate maintenance pass and prediction-vs-outcome calibration needs no second ledger.

## Alternatives Considered
- **Put dated reality snapshots and diagnoses inside `NORTH_STAR.md`:** reopens `20261021-the-north-star-holds-what-decisions-are-judged-against`, bloats every coding session's resident context, and turns mutable snapshots into standing mission.
- **Keep a separate repo-resident Bets backlog and a separate Calibration ledger:** duplicates the Ticket Store's lifecycle, invites drift between the backlog and Tickets, and adds extra surfaces where one bounded surface suffices.
- **Keep no product reality surface and re-read external sources from scratch every run:** leaves `OUTCOME.md`'s durable-findings pointer dangling and discards accumulated customer episodes, bottleneck history, and prediction-vs-outcome calibration across sessions.

## Consequences

### Positive
- Closes the dangling durable-findings pointer in `OUTCOME.md` and grounds product inquiry in live reality and past bet accuracy.
- Keeps prediction-vs-outcome calibration inside the same surface rather than adding a separate ledger.
- Code-only repositories pay zero setup or context-window overhead.

### Negative
- Even an opt-in dated snapshot can go stale between runs if agents fail to treat old `as-of` entries as leads to re-check at the source.

## Enforced by
partly — `tests/test_product_judgment.py::test_opt_in_product_reality_surface_convention_and_non_resident_boundary` pins the three-part `docs/PRODUCT_REALITY.md` structure, its non-resident/opt-in boundary, zero `setup-project` mentions, the headless no-branch Read carve-out, and `OUTCOME.md`'s link; `verification/recipes/figure-out.md` (`product-reality-upkeep`) drives inline snapshot refresh and Bet-ledger recording. Whether live runs treat stale `as-of` entries as leads, keep `NORTH_STAR.md` free of transient readings, and roll older Bet-ledger rows off cleanly stays judgment.

## Revisit when
Issues in `doodledood/manifest-dev` GitHub Issues show dated snapshots in the product reality surface rot between runs and mislead agents worse than fresh source reads (then drop snapshots and keep only the Sources map and Bet ledger); read open and closed issues in `doodledood/manifest-dev`.

## Source
- Session: figure-out session on product and strategic decision autonomy, 2026-11-30.
- Related: see also 20261021-the-north-star-holds-what-decisions-are-judged-against, 20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority, 20261130-manifest-dev-ships-protocol-building-blocks-not-the-platform, 20261130-post-ship-outcome-checks-use-deferred-question-tickets
