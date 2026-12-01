# ADR: Staged external actions and a fail-closed operating envelope follow product judgment

## Status
Accepted

## Area
Ticketing

## Decided by
The user

## Context
Running a business on manifest-dev includes non-repository actions — pricing updates, outbound campaigns, customer outreach, listings, and external configuration changes — alongside code pull requests. Today `run-ticket` and `AUTOMATED_EXECUTION.md` handle only Question Tickets and git pull requests, leaving non-repository outcomes to one-line stubs with no staging version pin, pre-fire idempotency key, rollback record, or durable receipt. Likewise, `setup-project`'s optional `Scoped instructions` bullet in the project context file (governed by `ticket-up/references/AUTHORITY.md`) holds only free-form prose that an external agent platform cannot parse for hard spend or external-action enforcement.

At the same time, `AUTOMATED_EXECUTION.md` → *Transitions* is verified by a formal TLA+ specification (`TicketProtocol.tla`) and extensive prompt locks, and `.claude/skills/prompt-principles/SKILL.md` states without a yield that irreversible model-started actions require a check outside the model (in code or human confirmation). Hardening speculative external-action states into `TicketProtocol.tla` before the product-judgment changes prove out — or shipping an advisory Markdown policy that owners mistake for hard enforcement — would create both maintenance drag and a security illusion.

## Decision
- **Phase external-action execution behind product judgment and a concrete platform boundary.** Ship the product-judgment changes first (upgraded `PRODUCT.md`, opt-in product reality surface, deferred post-ship Question Tickets, and widened `orchestrate` commissioning), then implement the external-action and operating-envelope protocol against real external-platform integration requirements so no speculative state hardens into `TicketProtocol.tla`.
- **Add one sibling ready state for non-repository work: Staged external action.** Rather than forking `AUTOMATED_EXECUTION.md` or creating a new Ticket kind, widen `run-ticket`'s completion boundary beside pull requests (`head commit`) and Question Tickets (`drafted answer`) with four fields in the existing attempt and completion records:
  1. `artifact_ref` and `version_hash` — pins retained acceptance to the exact staged payload (`ticket-up/references/AUTHORITY.md`).
  2. `reversibility` (`reversible` with rollback procedure, or `irreversible`).
  3. `idempotency_key` — recorded durably *before* any non-idempotent external effect fires.
  4. `external_receipt` — observed durable landing reference required before closing the Ticket.
- **Widen `Scoped instructions` with an optional parseable operating envelope that fails closed.** Extend the project context file's optional `Scoped instructions` slot (or its reachable companion, remaining absent on ordinary repositories per `20261023-assignment-bounds-delegated-decisions-and-retained-acceptance`) with a structured schema declaring action classes (`read`, `draft_stage`, `execute_reversible`, `execute_irreversible`), caps (spend, volume, rate), retained domains, kill-switch pointer, and an explicit `enforcement: platform-enforced | advisory-only` field.
- **Fail-closed rule:** any irreversible or spend-bearing action class marked `advisory-only` (or with no declared external enforcer outside the model) never executes under unattended `Auto`; it always stages and stops for human confirmation.

## Alternatives Considered
- **Ship external-action states into `AUTOMATED_EXECUTION.md` and `TicketProtocol.tla` immediately alongside the product-judgment changes:** risks rewriting the TLA+ model, venue references, status page, and protocol test suite around guessed states before a real platform exercises them.
- **Leave non-code external execution and operating envelopes wholly to each external platform:** leaves `run-ticket`'s non-repository stub broken for standalone users and forces every platform to invent incompatible staging and authority handoffs.
- **Ship a structured Markdown operating envelope without an explicit `enforcement` field:** invites owners to assume spend caps or external-send limits are hard-enforced when a model reading Markdown can only treat them as advisory instructions.

## Consequences

### Positive
- Gives external platforms and standalone runs one consistent, fail-closed staging and authority contract without adding a mandatory policy file for ordinary repositories.
- Avoids speculative churn in `TicketProtocol.tla` until the product-judgment changes prove out and a concrete platform tests the boundary.

### Negative
- Non-code external business actions remain staged/manual until these external-action changes land.
- Implementing this protocol will require updating `TicketProtocol.tla`, venue references, `STATUS_PAGE.md`, and `tests/test_ticket_automation_prompts.py`.

## Enforced by
not yet — `TicketProtocol.tla` model checks, `tests/test_ticket_automation_prompts.py`, and fail-closed `scripts/verify drive` cases once external-action staging and the operating envelope are implemented.

## Revisit when
A real external platform integration tracked in `doodledood/manifest-dev` GitHub Issues shows the platform owns non-code staging, idempotency, and policy enforcement natively without needing `AUTOMATED_EXECUTION.md` ready states; read open and closed issues in `doodledood/manifest-dev`.

## Source
- Session: figure-out session on product and strategic decision autonomy, 2026-11-30.
- Related: see also 20261023-assignment-bounds-delegated-decisions-and-retained-acceptance, 20261130-manifest-dev-ships-protocol-building-blocks-not-the-platform, 20261130-product-judgment-widens-figure-out-and-orchestrate-with-drive-gated-review-product
