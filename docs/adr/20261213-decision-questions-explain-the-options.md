# ADR: Decision questions explain what each option changes

## Status
Accepted

## Area
define / figure-out

## Decided by
An agent under the owner's explicit delegation to decide the five proposals in
https://github.com/doodledood/manifest-dev/issues/523, without personal review.

## Context
A short question can use only familiar words and still require a reader to open
a design document to learn what an option does. Technical choices can shift work
or risk to a person who has never seen the names used in the design.

## Decision
Accept proposal 5 in figure-out and define where each shapes its questions.
Explain what is at stake and each option's effect on people or the system in
the question and options themselves. Translate shorthand. Compare two concrete
outcomes at a time for trade-offs. The delivery channel, recommendation order,
independent batching and ownership of the decision stay as they were.

## Alternatives Considered
- **Rely on simple vocabulary alone.** Expanding an acronym does not explain the
  consequence of a choice.
- **Limit the decision to two options.** Pairwise comparison can clarify a trade-off
  without removing viable choices.

## Consequences

### Positive
A person can answer from the prompt without reconstructing a design from its identifiers.

### Negative
Giving context can lengthen a small question. Only the context needed to decide earns space.

## Enforced by
partly — `tests/test_shared_blocks.py` keeps the rule identical in both skills.
The `spec-decision` drives in figure-out, define and figure-out-team and the
`dispatch` drives in figure-out and define check whether a reader can decide without decoding labels.
The `shared-edits` drives check an ordinary choice without an approval request.

## Revisit when
Reviewers still need the spec to decide, or the comparison hides a viable option.

## Source
- https://github.com/doodledood/manifest-dev/issues/523
- Related: 20261018-figure-out-and-define-ask-through-the-question-capability-by-default
- Related: 20261012-figure-out-writes-in-simplified-technical-english-by-default
- Related: 20261213-sign-off-shows-every-change-to-the-request
