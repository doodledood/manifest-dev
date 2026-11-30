# ADR: manifest-dev ships protocol building blocks for people and agent platforms, not the platform

## Status
Accepted

## Area
Strategy

## Decided by
The user

## Context
The North Star already named ongoing business operation as a destination, but its wording left the boundary blurry: *Purpose → For* still described only developers using a coding CLI (last ruled 2026-10-15), *What this rests on* named a fixed list of four CLIs that had already fallen behind new host packages and carried no explicit bet on upfront autonomous product judgment, and the project's "skills as protocol, never the platform" boundary lived only in `.claude/skills/architecture-principles/SKILL.md` rather than among the project's Strategy choices.

Enabling a full business to run on manifest-dev requires clarifying what belongs in manifest-dev versus an external agent platform built on top of it, and bringing `NORTH_STAR.md` into step with the actual direction.

## Decision
- **Protocol building blocks, never the platform.** manifest-dev owns domain-general, repo- and store-native protocol building blocks — standing direction, an opt-in product reality surface, product and strategic inquiry and review, ticketing, execution, verification, and authority conventions — usable standalone by a person or driven by an external agent platform. External platforms own runtime, schedulers and event wakes, connectors (analytics, billing, CRM, support), hard spend and external-send enforcement outside the model, UI, and function-specific business operations (sales, support, billing, ads).
- **Update `NORTH_STAR.md` on the owner's ruling:**
  - *Purpose → For* widens beyond coding CLIs to quality-first developers and product builders working with an agentic CLI or an agent platform built on skills, on a project or business of their own or inside a team.
  - *Purpose → When they reach for it* adds a fifth `hypothesis` situation: **Deciding what to work on next** (diagnosing what holds a product or business back from live evidence, weighing rival bets including non-code moves, killing weak ideas, and checking whether shipped work worked).
  - *Goal* clarifies that ongoing business operation may be driven directly by a person or through an agent platform built on manifest-dev, still optional and still a destination rather than a demonstrated capability.
  - *Principles → Each piece stands alone* notes that an agent platform can adopt individual pieces just as a person can, and that shared additions depend on no hosted service or runtime of manifest-dev's own.
  - *What this rests on* updates the `evidence` distribution line to the actual shipped shape (multiple agentic coding CLIs and editors, without claiming unshipped platform packages as evidence) and adds the upfront product-judgment bet (`hypothesis`): standing direction, a grounded picture of live reality, pre-commitment product critique, and post-ship outcome checks make an agent's product and strategic decisions trustworthy enough to automate ticketing and delivery within delegated bounds.

## Alternatives Considered
- **Stateless judgment and delivery skills only, leaving all business state and strategy loops to external platforms:** breaks standalone CLI use, violates *Each piece stands alone*, and forces every platform to reinvent how standing direction, evidence, bets, and post-ship checks connect to `figure-out`, `define`, and `ticket-up`.
- **Ship a full business-function suite (dedicated sales, support, billing, and ad skills) inside manifest-dev:** adds domain-specific machinery outside the core protocol, duplicates platform connectors and ops, and violates widening existing owners before adding concepts.
- **Keep `NORTH_STAR.md` unchanged and record only technical ADRs:** leaves the always-loaded direction file framing the project around coding CLIs alone and leaves the upfront product-judgment bet unstated.

## Consequences

### Positive
- Every session starts with an accurate picture of who manifest-dev serves, why it refuses platform lock-in, and what its upfront product-judgment bet must still prove.
- External agent platforms get a clear contract of what manifest-dev supplies versus what the platform must enforce and operate.

### Negative
- Broadening `For` to product builders and platform-backed runs raises the bar on keeping every convention non-code-friendly rather than git-PR-only.
- The new product-judgment bet and fifth situation remain untested hypotheses until drives and real projects produce evidence.

## Enforced by
partly — `tests/test_north_star_strategy_list.py` holds the *Strategy choices in force* list; whether future work stays protocol building blocks rather than platform machinery stays judgment.

## Revisit when
Issues tracked in `doodledood/manifest-dev` GitHub Issues repeatedly show external platform integrations or business-running projects stalling because no available host supplies scheduling, connectors, or hard spend/send enforcement outside the skills; read open and closed issues in `doodledood/manifest-dev`.

## Source
- Session: figure-out session on product and strategic decision autonomy, 2026-11-30.
- Related: amends 20261015-projects-drive-themselves-as-far-as-each-user-climbs
- Related: amends 20261023-projects-advance-toward-assigned-outcomes-within-delegated-authority
- Related: amends 20261025-name-the-situations-people-reach-for-manifest-dev-in
- Related: see also 20261130-opt-in-product-reality-surface-holds-live-evidence-and-bet-calibration, 20261130-post-ship-outcome-checks-use-deferred-question-tickets, 20261130-product-judgment-widens-figure-out-and-orchestrate-with-drive-gated-review-product, 20261130-staged-external-actions-and-fail-closed-operating-envelope
