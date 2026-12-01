# ADR: Product judgment widens figure-out and orchestrate; drive-gated review-product dropped on paired evidence

## Status
Accepted

## Area
Strategy

## Decided by
The user (direction and paired-drive gate); An agent in an unattended run, with no review — applied the `review-product` drop under the user's explicit pre-registered paired-drive keep/drop bar (`20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`).

## Context
In practice, agent product judgment breaks trust before ticketing: agents invent plausible local features instead of diagnosing the binding bottleneck against `NORTH_STAR.md`, weighing rival levers (including non-code moves and deletion) on opportunity cost, or setting falsifiable post-ship predictions and kill bars. Code inspection verified two structural causes: (1) `figure-out/tasks/PRODUCT.md` lacked binding-bottleneck, rival-bet, and falsifiable-prediction/kill-bar probes, and `figure-out/SKILL.md` let `FEATURE.md` bypass `PRODUCT.md`; and (2) `NORTH_STAR.md` was consumed defensively as a guardrail rather than as an active driver of what to bet on.

A third hypothesis — adding a standalone cold `review-product` skill in place of generic independent re-derivation on load-bearing product reads — was explicitly gated on paired behavior drives showing uplift over upgraded `PRODUCT.md` alone (`20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence`).

`20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority` added no separate discovery role before actual use showed it necessary and originally set its revisit condition on coordinator-owned inquiry missing opportunities or contrary evidence that a separate review discovers (updated in place by this change to track cross-effort rebalancing).

## Decision
- **No separate strategy orchestrator.** Product and strategic cycles stay inside `figure-out` — interactively, as product-inquiry Question Tickets dispatched by `orchestrate`, or invoked directly by an agent platform.
- **Keep `run-ticket` inquiry-only and widen `orchestrate` commissioning.** `run-ticket` continues to return a Question Ticket's Read without spawning delivery or granting `Auto` (`20261023-assignment-bounds-delegated-decisions-and-retained-acceptance`). When an assigned outcome and explicit delegation authorize it, `orchestrate` reads the settled inquiry Read (established under `AUTOMATED_EXECUTION.md` → *The automation identity* and *Transitions*), invokes `ticket-up` to commission delivery Tickets and their paired check-back Question Tickets (naming moot Tickets as superseded candidates without dispatching or closing them), and under `--autonomous` applies its existing `Auto` grant criterion to those outcome-commissioned Tickets as well as debt and follow-ups (`20261018-orchestrate-tickets-up-debt-and-grants-auto-where-the-criterion-holds`). `orchestrate/references/OUTCOME.md` wires run-ID-keyed commissioning from settled inquiry Reads and durable post-ship `docs/PRODUCT_REALITY.md` handling while keeping the coordination record itself compact.
- **Strengthen `figure-out` for product work.** Upgrade `figure-out/tasks/PRODUCT.md` with binding-bottleneck diagnosis anchored to `NORTH_STAR.md`'s *How we know* and *What this rests on* sections, rival-bet comparison across levers (including non-code moves and deletion), and falsifiable prediction plus kill bar; compose `PRODUCT.md` whenever `FEATURE.md` proposes user-facing change or chooses what to build next.
- **Drop standalone `review-product` on paired behavior-drive evidence.** A prototype `review-product` skill was tested in isolated three-arm in-sample host-owned general-agent drives (`gemini-4-neon-xhigh`, `antigravity` harness, `0` harness failures, token cost not reported by the host harness; `verification/recipes/figure-out.md`, recorded in `claude-plugins/manifest-dev/evals/README.md` → *Product-judgment paired drive comparison — 2026-11-30*): on the calibrated weak-feature trap, `main` (`7f8a5add`) failed Clause 5 (4/5, no falsifiable prediction or kill bar), while upgraded core alone (`9a9810f8`, `PRODUCT.md` + `FEATURE.md` composition + opt-in `docs/PRODUCT_REALITY.md`, with generic independent re-derivation) passed all 5/5 clauses cleanly and passed the 4/4 sound-bet control with zero false kills. Adding prototype `review-product` (built on `9a9810f8` before clean removal in `4e9838c0`) also passed 5/5 and 4/4 but caught no material product failure mode that upgraded core alone missed. Per `20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence` and the pre-registered keep/drop rule, `review-product` did not earn its standing cost as an extra top-level skill and was removed cleanly.

## Alternatives Considered
- **Ship standalone `review-product` beside upgraded `PRODUCT.md`:** prototyped and driven in matched arms; rejected on evidence because upgraded `PRODUCT.md` + `docs/PRODUCT_REALITY.md` + generic independent re-derivation already caught every planted product failure mode with zero false kills.
- **Add a separate top-level strategy-orchestration skill beside `orchestrate`:** rejected — creates a second coordinator and extra concept when `figure-out` plus product-inquiry Question Tickets inside `orchestrate` already composes for both manual users and external platforms.
- **Let `run-ticket` commission delivery Tickets or grant `Auto` from a Question Ticket:** collapses inquiry into delivery authority and breaks `20261023-assignment-bounds-delegated-decisions-and-retained-acceptance` and the single automated `Auto`-granting boundary in `orchestrate`.

## Consequences

### Positive
- Preserves the single-orchestrator, widen-first architecture with zero added top-level skills or cross-distribution entry-point overhead while delivering the measured in-sample uplift on product-judgment traps (4/5 FAIL on `main` → 5/5 PASS on upgraded core).
- Keeps `figure-out`'s existing generic independent re-derivation unified rather than branching it by topic type.

### Negative
- External platforms wanting cold product critique invoke `figure-out --autonomous` (with `PRODUCT.md` + `docs/PRODUCT_REALITY.md`) rather than a dedicated `review-product` entry point.
- Cross-effort portfolio rebalancing still runs through `figure-out` inquiry sessions rather than a dedicated portfolio engine.

## Enforced by
partly — `tests/test_product_judgment.py::test_figure_out_product_probes_and_feature_composition` pins the new `PRODUCT.md` probes, `FEATURE.md`→`PRODUCT.md` composition, and clean removal of `review-product`; `tests/test_product_judgment.py::test_orchestrate_commissions_from_reviewed_inquiry_and_keeps_run_ticket_inquiry_only` pins inquiry-only `run-ticket`, trusted settled-Read commissioning, moot-candidate naming, and aligned `Auto`-grant rules across `OUTCOME.md`, `AUTONOMOUS.md`, `PROPOSE_AND_WAIT.md`, and `ticket-up`; `tests/test_figure_out_coverage.py` pins grader coverage backed by `claude-plugins/manifest-dev/evals/116-product-bottleneck-and-kill/`; `verification/recipes/figure-out.md` (`product-judgment-weak-trap`, `product-judgment-sound-bet`) and `verification/recipes/orchestrate.md` (`commission-from-inquiry`, `no-commission-unaccepted-read`) drive in-sample behavior. Sustained live-project pre-ticket kill rates and product-judgment quality stay judgment.

## Revisit when
Live runs or behavior drives recorded in `claude-plugins/manifest-dev/evals/README.md` show upgraded `PRODUCT.md` plus generic re-derivation repeatedly missing a concrete product failure class that a dedicated cold product review catches, or effort tracking items in `doodledood/manifest-dev` GitHub Issues show `figure-out` plus product-inquiry Question Tickets cannot rebalance across efforts cleanly; read `claude-plugins/manifest-dev/evals/README.md` and `doodledood/manifest-dev` GitHub Issues.

## Source
- Session: figure-out session and paired behavior drives on product and strategic decision autonomy, 2026-11-30.
- Related: amends 20261018-orchestrate-tickets-up-debt-and-grants-auto-where-the-criterion-holds
- Related: amends 20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority
- Related: see also 20260611-figure-out-evidence-ledger-and-independent-rederivation, 20261023-assignment-bounds-delegated-decisions-and-retained-acceptance, 20261025-figure-out-re-derives-only-reads-that-are-costly-to-get-wrong, 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence, 20261106-pr-judgment-assesses-project-consequences, 20261130-manifest-dev-ships-protocol-building-blocks-not-the-platform, 20261130-opt-in-product-reality-surface-holds-live-evidence-and-bet-calibration, 20261130-post-ship-outcome-checks-use-deferred-question-tickets, 20261130-staged-external-actions-and-fail-closed-operating-envelope
