# ADR: Prefer a proven domain model once existing parts fall short

## Status
Superseded by 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the five proposals in
https://github.com/doodledood/manifest-dev/issues/523, without personal review.

## Context
An agent can rule out reusing a local mechanism and still invent a workflow for a
familiar problem. For example, a warning that should never block publication can
acquire a pardon, a person to grant it and a record to track it.

## Decision
Accept proposal 1 as a separate architecture starter in v38. Use the distinction
that solves the problem without importing a whole platform.

> **Prefer proven domain models.** When the work needs a new model, adopt the parts of an established one that fit the rules of the domain — familiar distinctions, such as required and advisory checks, can replace whole custom workflows. Yields when no model fits or its cost outweighs the benefit, naming the alternatives considered and where they fall short.

## Alternatives Considered
- **Expand Widen or compose before adding concepts.** That line asks whether a new
  concept is needed at all. Its yield is exactly when choosing a model becomes useful.
- **Copy a familiar system whole.** That introduces unused states and owners. Even
  a familiar model has to fit the real rules.

## Consequences

### Positive
An established distinction can replace several custom states and transitions.

### Negative
Recognizing a suitable model takes judgment. A familiar name can hide a poor fit.

## Enforced by
partly — `tests/test_starter_principles.py` checks the line's form and
`tests/test_setup_project_versions.py` ties it to the update. The `setup-project cue-sheet`
drive checks whether the plan separates blocking and advisory checks without a pardon.

## Revisit when
An adopting project reports a model chosen for familiarity that breaks its own
rules or displaces a simpler local mechanism.

## Source
- https://github.com/doodledood/manifest-dev/issues/523
- Related: 20261211-widen-or-compose-names-the-sprawl-later-agents-copy
- Related: 20261211-rejected-a-principles-review-pass-a-pre-code-concept-check-a-strain-callout-and-a-required-ci-check
