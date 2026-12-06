# ADR: Spending more money is a person's decision

## Status
Accepted

## Area
Ticketing

## Decided by
The user, for the rule and its scope. An agent in an unattended run, with no review, for its
wording and where it lives.

## Context
`ticket-up/references/AUTHORITY.md` said that preparing a campaign does not authorize spending,
and the ADR conventions said that reopening a record grants no authority to spend. Nothing said
which way a run decides when the right fix costs money and nobody is present. A run that finds a
paid upgrade solves the problem can settle on it as its answer, reasoning that the budget has room
or that a saving elsewhere offsets it, and the owner meets the new bill afterwards. The opposite
also happens: a run holds a plain cost cut for approval because it touches money.

## Decision
Spending more money waits for a person: a new or bigger paid service, plan, seat, instance or
quota, a purchase, a paid outside call or campaign, or an added recurring cost — what the project
or its owner is billed beyond the run's own model usage. It waits for the person who pays,
otherwise the project's owner, and their approval is recorded with the work. A delegation that
names the spend is their decision made in advance. Room in a budget, or a saving that offsets part
of the cost, is not that approval: a change that cuts one charge and adds or raises another waits
for the charge it adds. A change whose added billing cannot be established counts as spending
more. A run with no person present accepts no decision record that adopts a spending increase.

A run's own model usage stays under the assignment and the project's ask-first rules; this record
does not change them.

Spending less is not a person's decision by that fact alone, and a run may decide and automate a
cost cut. A cut still waits for a person when it would reopen a record a person holds, cannot be
undone, or changes what people can do or are charged.

The rule lives in `ticket-up/references/AUTHORITY.md`, with the no-authority line of the ADR
conventions, the context-file section setup-project emits, and the working-practice starter
principle line it offers.

## Alternatives Considered
- **Count the run's own model usage as spend.** Rejected: ask-first rules already govern it, and
  holding every paid model call for approval would stop unattended work.
- **Hold cost cuts for approval too, since they touch money.** Rejected: a reversible cut changes
  nothing a person relies on, and waiting on it wastes that person's time; the cuts that do matter
  are caught by the rules on held records, irreversible acts and what people are charged.
- **Let a run spend within a budget's headroom.** Rejected: headroom is not a decision to spend it,
  and a recurring cost outlives the run that chose it.

## Consequences

### Positive
- No unattended run adds to what the owner is billed without the owner's word.
- Reversible savings land without waiting for anyone.

### Negative
- A fix that needs a paid upgrade waits for its owner, even when the case for it is clear.
- Whether a cost is billed beyond the run's own model usage is judgment at the edges.

## Enforced by
partly — `tests/test_held_decisions.py` fails when `ticket-up/references/AUTHORITY.md`, either
ADR conventions copy, figure-out's autonomous mode, the context-file bullet setup-project emits,
this repository's context file, or the working-practice starter line and this repository's copy of
it drops the spend rule from the paragraph or item that states it. Eval case
`124-cost-cut-decided-paid-upgrade-raised`, driven through `verification/recipes/figure-out.md`,
checks a run decides a reversible cut and leaves a paid upgrade to the person. Whether a cost counts
as spending more stays judgment

## Revisit when
An owner reports a bill an unattended run added without their word, or more than one cost cut a run
decided alone that they had to undo; read in this repository's issues and in the owner's review
comments on pull requests that carry a spend raise or a cost cut.

## Source
- Session: a figure-out session on when a run may reopen a decision record, 2026-12-06.
- Amends 20261026-decision-records-give-grounds-not-a-veto
- Related: 20261023-assignment-bounds-delegated-decisions-and-retained-acceptance,
  20260820-cost-is-a-binding-constraint-second-to-quality,
  20261206-unattended-runs-never-reopen-a-decision-a-person-holds
