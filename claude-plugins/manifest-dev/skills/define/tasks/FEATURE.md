# FEATURE Task Guidance

New functionality: features, APIs, and enhancements. Composes onto `CODING.md`.

## Quality Gates

Encode compact feature rejection bars directly in the Manifest (omitting runnable-surface checks
on libraries, internal APIs, or internal work nobody meets directly):

| Aspect | Threshold |
|--------|-----------|
| Behavioral exercise | For a new or reworked feature with a runnable user-facing surface (page, app, CLI command, interactive flow), run the path end-to-end and assert its real outcome (preferring a durable integration test that boots and drives the path, or a live exercise when none fits; return BLOCKED rather than passing on code inspection if unbootable) |
| Journeys driven as the person | For that runnable user-facing surface, an evaluator drives the built feature as the person it is for through journeys the evaluator derives itself — first arrival from outside, coming back, what goes wrong, and feature-specific modes, settings, empty and many states — recording concrete evidence per journey rather than running only named cases or a fixed checklist |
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
- **Custom journeys:** include any specific journey, persona, or threshold a requester or source
  requires alongside evaluator-derived journeys.
