# ADR: Unattended runs never reopen a decision a person holds

## Status
Accepted; narrowed by 20261211-a-held-record-binds-its-reason-not-the-specifics-it-names-as-means: a held record binds its reason and the trade-off it settled, not a concrete specific it names only as one way of meeting that reason, unless a person plainly chose it; amended by 20261211-guards-stacked-on-a-held-decision-make-the-case-to-raise-it: a change that adds another guard or exception to keep a held decision working is evidence the record could not weigh, so it makes the strong case for raising that record to its holder

## Area
ADR conventions

## Decided by
The user, for the rule: which records a person holds, that a record with no `Decided by` counts as
a person's, that an unattended run raises such a record rather than reopening it, and that records
an agent decided keep today's rule. An agent in an unattended run, with no review, for where the
rule lives, its wording, and the reading of split records.

## Context
`20261026-decision-records-give-grounds-not-a-veto` let a run with no person present reopen any
record outside the `Strategy` area whose premise no longer holds, or that did not weigh a need that
makes sense, and write the superseding record itself. It did not ask who made the decision. A
choice the owner ruled and a choice an earlier unattended run made alone were equally open to the
next unattended run, so an owner's ruling could be overturned with nobody present, and the owner
met the change only in a pull request after the work was built on it.

`20261012-decision-records-name-who-decided` already gives each new record a `Decided by` line
that tells a person's ruling from an agent's. Older records have none, and the corpus does not
say who decided most of them.

The rule had more than one home. The ADR conventions and their shipped copy stated it in full;
figure-out's autonomous mode, the context-file section setup-project emits, this repository's
context file, the glossary and its restatement each stated a short form. `ticket-up`'s
`references/AUTHORITY.md` is the reference every acting and proposing skill loads, and it said
nothing about records.

## Decision
A record a person holds is never reopened by a run with no person present. A person holds a record
when its `Decided by` names a person as the one who decided, when it records a person's rejection, when it carries the
area `Strategy`, or when its `Decided by` is missing or does not plainly say that an agent decided
with no person's review. Where a record splits its decision, the parts a person ruled are held and
the parts an agent decided are not. An agent's choice under a person's delegation is the agent's:
delegation is not a person's review.

The run follows a held record. Only on a strong case that something material changed — a premise
the record states no longer holds, or evidence it could not weigh — it raises the option the record
cuts against to the person who holds it, as a decision for them, citing the record and giving its
reasoning. It writes no record superseding it. The answer is a decision when the person who holds
the record gives or accepts it; anyone else's answer goes to that person. It is recorded as a
decision record naming them: a yes supersedes or narrows the held record and every record amending
it; a no amends it, keeping its kind, with the evidence weighed; "not yet" amends it the same way, with their condition as its `Revisit when`, so a later run meets the condition rather than raising the case again. A raise that goes on a Ticket is a Question Ticket
whose holder retains acceptance of its answer, and whose answer carries that record's exact text
as a proposed project-doc update, the channel a Question Ticket's other proposed updates
already take, so a later run's record check meets the answer once it is written. While the raise is
open, a run cites it instead of raising it again. The one exception is an assignment that explicitly
delegates that decision; general leave to reopen records, such as the older conventions default,
delegates nothing. Recording a ruling the person gives in the assignment or the session is their
decision, not a reopening.

A record an agent decided with no person's review keeps the earlier rule: the run reopens it where
a premise no longer holds or an unweighed need makes sense, writes the superseding record naming
itself as decider, and lists it first. The one change is that a reopening which spends more money
waits for a person, as `20261206-spending-more-money-is-a-persons-decision` says. Reopening only an
agent's part of a split record narrows that record and never supersedes it. Where decisions are
reported, each reopened record comes first, then each held record raised to its person, then each
rejection record the run could not write, then the user's calls.

`ticket-up` applies the same bar to findings: with no person present, a remedy that would reopen a
record a person holds is an open decision for a Question Ticket only where its source makes the
strong case, and is otherwise left out with the record named; a remedy that would reopen a rule its owner holds stays
an open decision, as before.

A person who knows who decided may add a missing `Decided by` in place, so an older record can move
out of the held set by a person's word, never by a run's guess.

The full rule lives once in `ticket-up/references/AUTHORITY.md`, which figure-out, define, do,
auto, ticket-up and setup-project load, and in the ADR conventions (`docs/adr/CONVENTIONS.md` and
the shipped `figure-out/references/ADR_FORMAT.md`, kept identical). The other surfaces state a
short form that names the held set and the bar for raising one.

## Alternatives Considered
- **A new field naming the decider, separate from `Decided by`.** Rejected: `Decided by` already
  separates a person's ruling from an agent's, and a second field could disagree with it.
- **Treat a record with no `Decided by` as an agent's.** Rejected: most older records were ruled by
  a person, and reading them as open would keep the overturning this record stops.
- **Hold every record, agent-decided ones included.** Rejected: it would undo the autonomy the
  earlier record gave for choices no person made, and fill pull requests with raises nobody needs.
- **Restate the full rule in every skill.** Rejected: the copies would drift; one seam every skill
  already loads holds it, with a lock on the short forms.

## Consequences

### Positive
- An owner's ruling, rejection or strategy holds until that owner changes it, whoever runs next.
- Records an agent decided stay as reopenable as before.
- A raised record reaches its holder ahead of the run's own calls, with the case for it.

### Negative
- A held record whose premise failed still binds an unattended run until its holder answers, so the
  run builds on the older choice in the meantime.
- Older records without a decider are held until a person adds one, which may hold records an
  agent wrote.
- The emitted conventions change again, so projects take a new surfaces version.
- Until the record of an answer is written, a later run has nothing to meet, so the person can be
  asked the same case again. This errs toward asking. orchestrate tickets the proposed update an
  accepted answer carries or puts it on the person's attention list; where no orchestrator runs,
  it waits on the Ticket.

## Enforced by
partly — `tests/test_held_decisions.py` fails when a surface stating the rule loses a held-record
clause from the paragraph or item that states it, and when any instruction file among the shipped
skills, this repository's skills and its project surfaces lets a run with no person present reopen a
decision record in a paragraph or item that does not name the held set; it catches each wording
the rule had before this record, and each pin is shown failing when its clause is cut.
`tests/test_project_conventions_forks.py` keeps the two conventions copies identical. Eval cases
`89-record-premise-no-longer-holds` (an agent-decided record is still reopened) and
`122-held-record-raised-not-reopened` (a person's is raised, not reopened) are driven through
`verification/recipes/figure-out.md`. Whether a case is strong enough to raise stays judgment

## Revisit when
In the next five pull requests in this repository that carry a held record raised by an unattended
run, the owner dismisses more than one raise as noise, or any held record is reopened unattended;
read in those pull requests' decision lists and the owner's review comments on them.

## Source
- Session: a figure-out session on when a run may reopen a decision record, 2026-12-06.
- Narrows 20261026-decision-records-give-grounds-not-a-veto
- Amends 20261012-decision-records-name-who-decided
- Amends 20261026-north-star-lines-and-strategy-records-get-a-fit-check
- Narrows 20261205-ticketing-findings-keeps-a-persons-decision-open-on-a-question-ticket-of-its-own
- Related: 20261023-assignment-bounds-delegated-decisions-and-retained-acceptance,
  20261206-spending-more-money-is-a-persons-decision,
  20261206-a-persons-rejection-is-recorded-and-checked-before-proposing
