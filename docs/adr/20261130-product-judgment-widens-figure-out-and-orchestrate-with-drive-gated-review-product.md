# ADR: Product judgment widens figure-out and orchestrate, with a drive-gated review-product skill

## Status
Accepted

## Area
Strategy

## Decided by
The user

## Context
In practice, agent product judgment breaks trust before ticketing: agents invent plausible local features instead of diagnosing the binding bottleneck against `NORTH_STAR.md`, weighing rival levers (including non-code moves and deletion) on opportunity cost, or killing weak bets. Code inspection verified three structural causes: (1) `figure-out/tasks/PRODUCT.md` lacks bottleneck, rival-bet, and kill-bar probes, and `figure-out/SKILL.md` lets `FEATURE.md` bypass `PRODUCT.md`; (2) `NORTH_STAR.md` is consumed defensively as a guardrail rather than as an active driver of what to bet on; and (3) code, design, writing, and manifests each have a cold fresh-context review, while pre-ticket product bets have none (`review-pr-judgment` lives in `manifest-dev-tools` and runs only after code is written).

`20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority` added no separate discovery role before actual use showed it necessary and originally set its revisit condition on coordinator-owned inquiry missing opportunities or contrary evidence that a separate review discovers (updated in place by this change to track cross-effort rebalancing); `20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence` requires any new review pass to prove measurable uplift.

## Decision
- **No separate strategy orchestrator.** Product and strategic cycles stay inside `figure-out` — interactively, as product-inquiry Question Tickets dispatched by `orchestrate`, or invoked directly by an agent platform.
- **Keep `run-ticket` inquiry-only and widen `orchestrate` commissioning.** `run-ticket` continues to return a Question Ticket's Read without spawning delivery or granting `Auto` (`20261023-assignment-bounds-delegated-decisions-and-retained-acceptance`). When an assigned outcome and explicit delegation authorize it, `orchestrate` reads the reviewed inquiry Read, invokes `ticket-up` to commission delivery Tickets (and flag or supersede moot Tickets), and under `--autonomous` applies its existing `Auto` grant criterion to those outcome-commissioned Tickets as well as debt and follow-ups (`20261018-orchestrate-tickets-up-debt-and-grants-auto-where-the-criterion-holds`). `orchestrate/references/OUTCOME.md` slims to triggering inquiry, applying reviewed Reads, and reading post-ship checks.
- **Strengthen `figure-out` for product work.** Upgrade `figure-out/tasks/PRODUCT.md` with binding-bottleneck diagnosis anchored to `NORTH_STAR.md`'s *How we know* and *What this rests on* sections, rival-bet comparison across levers (including non-code moves and deletion), and falsifiable prediction plus kill bar; compose `PRODUCT.md` whenever `FEATURE.md` proposes user-facing change or chooses what to build next.
- **Add one standalone cold `review-product` skill** (in core, parallel to `review-code`, `review-design`, and `review-writing`), callable by `figure-out`, `ticket-up`, `orchestrate`, and external platforms. It requires raw reality evidence plus active Efforts and open Tickets (marking claims unverified or speculative when missing), returns a decision-shaped advisory verdict (`proceed` / `reframe or narrow` / `cheap test first` / `kill`) grounded in concrete product failure classes, **replaces** (never stacks on) generic `figure-out` re-derivation on load-bearing product reads (`20261025-figure-out-re-derives-only-reads-that-are-costly-to-get-wrong`), and stays distinct from post-build `review-pr-judgment` in `manifest-dev-tools`. Merging `review-product` is **gated on paired `scripts/verify drive` runs** showing uplift over upgraded `PRODUCT.md` alone (`20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`).

## Alternatives Considered
- **Add a separate top-level strategy-orchestration skill beside `orchestrate`:** rejected — creates a second coordinator and extra concept when `figure-out` plus product-inquiry Question Tickets inside `orchestrate` already composes for both manual users and external platforms.
- **Keep pre-ticket product review as an internal reference inside `figure-out` only (zero new skills):** prevents `ticket-up`, `orchestrate`, and external platforms from invoking one shared cold review directly without duplicating standards.
- **Let `run-ticket` commission delivery Tickets or grant `Auto` from a Question Ticket:** collapses inquiry into delivery authority and breaks `20261023-assignment-bounds-delegated-decisions-and-retained-acceptance` and the single automated `Auto`-granting boundary in `orchestrate`.

## Consequences

### Positive
- Preserves the single-orchestrator, widen-first architecture and clean inquiry-vs-delivery separation while giving pre-ticket product bets the same cold-review rigor that code, design, writing, and manifests rely on.
- Avoids stacked fresh-context cost by replacing generic re-derivation on load-bearing product reads and requiring paired drive uplift before `review-product` lands.

### Negative
- `review-product` must enforce raw reality inputs strictly or it risks frame-bound rubber-stamping.
- Cross-effort portfolio rebalancing still runs through `figure-out` inquiry sessions rather than a dedicated portfolio engine.

## Enforced by
not yet — paired `scripts/verify drive` cases measuring `review-product` uplift over upgraded `PRODUCT.md` alone, plus property tests on `figure-out` composition and `orchestrate` commissioning once implemented.

## Revisit when
Paired behavior-drive results recorded in `claude-plugins/manifest-dev/evals/README.md` show upgraded `PRODUCT.md` alone rejects weak feature bets as well as `review-product` (then drop `review-product`), or effort tracking items in `doodledood/manifest-dev` GitHub Issues show `figure-out` plus product-inquiry Question Tickets cannot rebalance across efforts cleanly; read `claude-plugins/manifest-dev/evals/README.md` and `doodledood/manifest-dev` GitHub Issues.

## Source
- Session: figure-out session on product and strategic decision autonomy, 2026-11-30.
- Related: amends 20260611-figure-out-evidence-ledger-and-independent-rederivation
- Related: amends 20261018-orchestrate-tickets-up-debt-and-grants-auto-where-the-criterion-holds
- Related: amends 20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority
- Related: amends 20261025-figure-out-re-derives-only-reads-that-are-costly-to-get-wrong
- Related: see also 20261023-assignment-bounds-delegated-decisions-and-retained-acceptance, 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence, 20261106-pr-judgment-assesses-project-consequences, 20261130-manifest-dev-ships-protocol-building-blocks-not-the-platform, 20261130-opt-in-product-reality-surface-holds-live-evidence-and-bet-calibration, 20261130-post-ship-outcome-checks-use-deferred-question-tickets, 20261130-staged-external-actions-and-fail-closed-operating-envelope
