# ADR: A follow-up keeps a person's decision open on a Question Ticket of its own

## Status
Accepted

## Area
Ticketing

## Decided by
The user. The owner ruled that a decision belonging to a person stays open through ticketing while small fixes stay ticketed as before. The wording of the rule, its test and its recipe scenarios are an agent's, in an unattended run.

## Context
`ticket-up` grouped related follow-up findings and wrote them as Tickets, but said nothing about a remedy whose decision a person keeps. Given an audit's findings and a project rule to ask the owner before changing a layout, a run could carry that rule as an exclusion: one Shaped Ticket fixing every finding in place, its Scope saying the layout stays as it is. After an audit of a private project's app that is what happened: one fix Ticket whose Scope kept the screens as they were, and the decision the findings pointed to was never put to the owner. Findings that come from that decision come back after each round of small fixes.

`20260812-tickets-follow-independently-schedulable-work-units` already sets the threshold this rule applies: a separate Question Ticket exists when a question needs its own assignment, priority, blocking or closure. A decision a person keeps meets it — the person, not the worker, closes it.

The decision sits inside the North Star's *Purpose*: keeping control of the choices a person retains while the rest of the work moves.

## Decision
- Follow-up findings are grouped by the cause their source names, where it names one.
- A remedy whose decision a person keeps — a change to a product's shape, flow or look, or to a rule or record its owner must reopen — goes on a Question Ticket of its own, with the options, a recommendation and no Auto, linked from the Ticket that holds the findings needing no such decision. That Ticket stays Shaped.
- A rule to ask that person first is carried as the open decision, never as an exclusion: the Shaped Ticket's Scope leaves the change out only by pointing to the Question Ticket.
- The rule lives once, in `ticket-up`'s *Follow-up input*; the convention's kind test and Auto criterion already say why the decision is a Question Ticket and why it carries no Auto.

## Alternatives Considered
- **Keep the decision inside the Shaped Ticket as an open question**: a Ticket with an open question that changes what gets built is a Question Ticket by the convention's kind test, and the small fixes would then wait on the person too.
- **Scope the change out of the Shaped Ticket and say nothing more**: that is the failure itself — the person never sees the decision.
- **State the rule in `TICKET_CONVENTION.md` as well**: the convention already holds the kind test and the Auto criterion this rule applies; a second statement of the rule would drift from the first.

## Consequences

### Positive
- A person meets each decision that is theirs as a Ticket they can pick up, while the small fixes go ahead without waiting on it.
- A Ticket's Scope can no longer turn "ask first" into "never".

### Negative
- One more Ticket per such remedy, and a link to keep between it and the Shaped Ticket.
- Whether a remedy's decision is a person's stays a judgment the run makes from the project's rules and the source.

### Evidence and its limits
EVIDENCE_PENDING

## Enforced by
partly — `tests/test_ticket_automation_prompts.py::test_ticket_up_keeps_a_persons_decision_on_a_follow_up_open` pins the rule's clauses in `ticket-up/SKILL.md`. Whether a run tells a person's decision from one the worker may make stays judgment, driven by `verification/recipes/ticket-up.md` (`open-decision`, `no-decision`).

## Source
- Session: an investigation of why a UX audit's fix Ticket kept a layout the findings pointed at, and the run that made this change.
- Related: 20260812-tickets-follow-independently-schedulable-work-units, 20260812-ticket-up-is-the-ticket-authoring-boundary, 20261018-orchestrate-tickets-up-debt-and-grants-auto-where-the-criterion-holds
