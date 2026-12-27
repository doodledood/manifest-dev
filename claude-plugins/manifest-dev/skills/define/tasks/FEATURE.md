# FEATURE Task Guidance

New functionality: features, APIs, and enhancements. Composes onto `CODING.md`.

## Standing coverage vs. task-specific gates

`/do`'s built-in standing ledger automatically runs **Behavioral exercise** (running the new path
end-to-end, returning BLOCKED rather than passing on inspection if unbootable) and **Journeys
driven as the person** (having an evaluator drive the built feature as the person it is for through
journeys the evaluator derives itself — first arrival from outside, coming back, what goes wrong,
and feature-specific modes/settings/empty/many states — with concrete evidence per journey) for
every new or reworked feature with a runnable surface a person uses (skipped for libraries,
internal API changes, or internal work nobody meets directly). Do **not** stamp boilerplate
behavioral-exercise, journeys, or generic feature `Defaults` into the Manifest.

Encode in the Manifest what is specific to this feature:

| Aspect | Threshold |
|--------|-----------|
| Bounded growth | Whatever the feature makes grow per item or over time (stored data, state, calls, connections) has a bound or a cleanup path, or its read and write cost is shown tolerable at the largest scale the project states or the Manifest assumes |

- **Behavioral requirements and error experience:** encode the specific use cases, interactions,
  actionable failure behavior, affected consumer contracts, and rollout/compatibility bounds
  required for this feature.
- **Saved feature specs:** where the user-facing feature — screen or screenless, such as a command
  or email — has a saved feature spec (`## Goal`, `## What must hold`, `## Non-goals` in its
  recipe, product spec, design doc or `docs/goals/`), bind its touched lines directly on the
  feature's own gates and encode any authorized spec persistence or in-place `## What must hold` /
  `## Non-goals` updates per `../references/SAVED_GOAL.md` rather than adding a separate review
  pass.
- **Custom journeys:** add explicit journey criteria only when the requester or a source requires
  a specific journey, persona, or threshold beyond `/do`'s standing evaluator-derived journeys.
