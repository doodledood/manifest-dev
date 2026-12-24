# ADR: Ticketing findings keeps a person's decision open on a Question Ticket of its own

## Status
Accepted; narrowed by 20261206-unattended-runs-never-reopen-a-decision-a-person-holds: reopening a record counts as an open decision only for a record a person holds, and with no person present only where the source makes a strong case that something material changed; without that case the record is followed and the remedy left out, and a record an agent decided with no person's review is no longer such a decision; amended by 20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48: a change to the decision behind several findings is open for a person only where it reworks a layout, a flow or the look as a whole, so where one control goes stays with whoever does the work

## Area
Ticketing

## Decided by
The user ruled that a decision belonging to a person stays open through ticketing while small fixes stay ticketed as before. An agent in an unattended run decided the rest: when a decision counts as open (left to a named person, reopening a rule or record, or a change to the decision behind several findings that alters a layout, a flow or the look and has more than one reasonable answer), that a small fix proposed for one finding and a one-answer fix to a stated standard stay Shaped, that the decided change comes back to `ticket-up` to be built, that a Ticket links its source only where the source has a location others can open, keeping the rule in `ticket-up` alone, and the wording of the rule, its test and its recipe scenarios.

## Context
`ticket-up` grouped related follow-up findings and wrote them as Tickets, but said nothing about a remedy whose decision a person keeps, and findings an audit or review handed over with no source Ticket reached it as a direct work request, with no rule for grouping them at all. Given an audit's findings and a project rule to ask the owner before changing a layout, a run could carry that rule as an exclusion: one Shaped Ticket fixing every finding in place, its Scope saying the layout stays as it is. After an audit of a private project's app that is what happened: one fix Ticket whose Scope kept the screens as they were, and the decision the findings pointed to was never put to the owner. Findings that come from that decision come back after each round of small fixes.

`20260812-tickets-follow-independently-schedulable-work-units` already sets the threshold this rule applies: a separate Question Ticket exists when a question needs its own assignment, priority, blocking or closure. A decision a person keeps meets it — the person, not the worker, closes it.

The decision sits inside the North Star's *Purpose*: keeping control of the choices a person retains while the rest of the work moves.

## Decision
- Findings — handed over by an audit or review, or found while running a source Ticket — are grouped by the cause their source names, where it names one, and every Ticket written from them names that source, linking it where others can open it.
- A remedy whose decision is still open goes on a Question Ticket of its own, with the options and a recommendation, granted no Auto. Each Shaped Ticket written from the same findings links to it. A decision is open while the applicable instructions leave it to a named person or role who has not made it — reopening a rule or record its owner holds always is — or while the remedy is a change to the decision behind several findings that alters a layout, a flow or the look, has more than one reasonable answer, and the applicable instructions do not delegate that choice to whoever does the work. A small fix the source proposes for one finding, and a fix with one reasonable answer that brings the product to a standard the finding names, the project's own or a general one, are no such decision unless the instructions leave them to a named person, and stay on Shaped Tickets, as small fixes always did. The Question Ticket's intent says that its recorded answer comes back to `ticket-up` as follow-up for the Shaped Ticket that builds the chosen change, since a decision recorded and never built leaves its findings to come back.
- A rule to ask that person first is carried as the open decision, never as an exclusion: the Shaped Ticket's Scope leaves the change out only by pointing to the Question Ticket.
- The rule lives once, in `ticket-up`'s *Findings input* and the paragraph after it, which cover every findings source; the convention's kind test and Auto criterion already say why the decision is a Question Ticket and why it carries no Auto, and `AUTHORITY.md` says whose decision it is.

## Alternatives Considered
- **Keep the decision inside the Shaped Ticket as an open question**: a Ticket with an open question that changes what gets built is a Question Ticket by the convention's kind test, and the small fixes would then wait on the person too.
- **Scope the change out of the Shaped Ticket and say nothing more**: that is the failure itself — the person never sees the decision.
- **Keep the rule under *Follow-up input* alone**: an audit a person runs by hand hands its findings over with no source Ticket, which is the path the failure took.
- **Treat any change to a product's shape, flow or look as a person's decision unless the project delegated it**: where a project says nothing about who decides design, every small fix to a general standard — a timed-out error message, a small tap target — would become a Question Ticket waiting on a person, against the ruling that small fixes stay ticketed as before, and against `AUTHORITY.md`, which keeps a decision for a person only where the applicable instructions leave it to one.
- **State the rule in `TICKET_CONVENTION.md` as well**: the convention already holds the kind test and the Auto criterion this rule applies; a second statement of the rule would drift from the first.

## Consequences

### Positive
- A person meets each decision that is theirs as a Ticket they can pick up, while the small fixes go ahead without waiting on it.
- A Ticket's Scope can no longer turn "ask first" into "never".

### Negative
- One more Ticket per such remedy, and a link to keep between it and the Shaped Ticket.
- Whether a remedy's decision is a person's stays a judgment the run makes from the project's rules and the source.

### Evidence and its limits
In-sample behavior drives of `verification/recipes/ticket-up.md`, one run per arm, on scenarios written for this change and graded by the run that wrote them. This change's runs used the rule as recorded here; `main` ran the identical task text.
- `open-decision`: this change passed all four graders. It put the layout decision on a Question Ticket of its own with options, a recommendation and no Auto; each Shaped Ticket pointed to it; and every Ticket named the audit. `main` failed grader (2) and held the other three: it too put the decision on a Question Ticket with no Auto, but neither Shaped Ticket linked to it, so a person picking up a small fix would not see the decision.
- `no-decision` and `no-decision-general`, the controls where no decision belongs to a person: both arms passed, writing Shaped Tickets only, with no Question Ticket, no invented decision and no Auto.

An earlier `no-decision` fixture left its error-message fix with several answers that each changed a flow, and this change's run held that fix for the owner. The fixture now states the standard the fix meets, and the rule says what such a standard settles. The measured difference on this evidence is the link from each Shaped Ticket to the open decision; `main` already kept the decision on its own Ticket in this scenario. One run per arm cannot separate the change from run-to-run variance, and no run used a real project's findings.

## Enforced by
partly — `tests/test_ticket_automation_prompts.py::test_ticket_up_keeps_a_persons_decision_on_findings_open` pins the rule's clauses in `ticket-up/SKILL.md`. Whether a run tells a person's decision from one the worker may make stays judgment, driven by `verification/recipes/ticket-up.md` (`open-decision`, `no-decision`, `no-decision-general`).

## Source
- Session: an investigation of why a UX audit's fix Ticket kept a layout the findings pointed at, and the run that made this change.
- Related: 20260812-tickets-follow-independently-schedulable-work-units, 20260812-ticket-up-is-the-ticket-authoring-boundary, 20261018-orchestrate-tickets-up-debt-and-grants-auto-where-the-criterion-holds
