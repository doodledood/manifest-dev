# ADR: Sign-off shows every change to the request before agreement

## Status
Accepted

## Area
define / figure-out

## Decided by
An agent under the owner's explicit delegation to decide the five proposals in
https://github.com/doodledood/manifest-dev/issues/523, without personal review.

## Context
A summary of a smaller release can be accurate and still hide what the requester
gives up. A final report is too late for the person deciding whether to accept it.

## Decision
Accept proposal 4 at the approval question in figure-out and define. When asking
for approval of a changed request or spec, show each cut, move, deferral and reversal
against the request, including its effect. In define this includes the confirmation
part of the digest. In team mode it reaches the stakeholders before wrap-up.
The change adds no approval step and grants no permission to execute.

## Alternatives Considered
- **Expand Reports end at the destination.** Routine reporting has a different job,
  and a project can use these skills without taking the writing starters.
- **Put the changes in the Manifest or the team wrapper.** The Manifest describes
  what holds now. The wrapper routes to the investigation that asks for sign-off.

## Consequences

### Positive
One decision can cover all the changed terms without hiding a single loss.

### Negative
A large revision can need a longer approval message.

## Enforced by
partly — `tests/test_shared_blocks.py` keeps the rule identical in both skills.
The `spec-decision` drives in figure-out, define and figure-out-team and the
`dispatch` drives in figure-out and define check completeness against the original request.
The `dispatch-digest` case tests the same changes at plan approval.

## Revisit when
An approval omits a change or a routine discussion starts asking for sign-off.

## Source
- https://github.com/doodledood/manifest-dev/issues/523
- Related: 20261018-figure-out-and-define-ask-through-the-question-capability-by-default
- Related: 20261213-decision-questions-explain-the-options
