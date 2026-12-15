# ADR: Widen or compose before adding concepts names the sprawl later agents copy

## Status
Accepted — narrowed by 20261215-widen-or-compose-within-one-concern to reuse within one concern

## Area
Project context

## Decided by
An agent under the user's explicit delegation in the assignment that ruled on issue #508, which asked to "fold it into the same v36 PR if it earns its keep or report back why not". The agent judged the candidate and set its wording, bounded by that delegation.

## Context
Issue #508's third candidate is an in-place sharpening of architecture's **Widen or compose before adding concepts**. The issue reports that in the project where its failure was seen, this line "reinforced extending the existing flag rather than deleting it": an agent took the misplaced QA flag as the existing input to widen. The candidate added that in a codebase agents build, later agents copy a new concept until it sprawls, which is the failure the issue documents and which no starter line stated. It also set the line's aside on composing off by commas.

## Decision
The sharpening ships in surfaces v36, revised:

> **Widen or compose before adding concepts.** Exhaust widening an existing input, setting, or contract, or composing existing mechanisms for the same effect, before adding a new field, setting, mode, abstraction, or domain term, judging by desired effect and carried values rather than the new name — every new concept burdens every caller, reader, guard, and document, and later agents copy it into compounding sprawl. Yields when neither can express the need without changing existing meaning or incurring a concrete cost that outweighs the concept, naming the checked parts.

- Kept from the candidate: the reason's new clause, "and later agents copy it into compounding sprawl", and the aside on composing set off by commas, so one ` — ` separates rule and reason, as in most lines of the set.
- Kept from `main`: the rule's words, "for the same effect" among them, the burden list "every caller, reader, guard, and document", and the yield.
- Left out: the candidate's reworded yield, which no longer parsed, and its burden list, which dropped "reader".

What the line asks and when it yields are unchanged, so a project at the previous surfaces version is offered the new reason in place wherever its line lacks it. This repository's architecture skill takes the same two changes in its own wording: "Exhaust widening an existing input, setting, or contract, or composing existing mechanisms to produce the same effect, before adding a new field, setting, mode, abstraction, or domain term, judging by the desired effect and carried values rather than the new name — every added concept is carried from then on by every caller, reader, guard, and document, and later agents copy it until it sprawls."

## Alternatives Considered
- **Take the candidate verbatim** — not chosen: its yield no longer parsed, and its burden list dropped readers.
- **Reject it** — not chosen: the sprawl later agents copy is a failure seen in use that no line stated, and a reason a run cannot read elsewhere is what a starter line carries.

## Consequences

### Positive
- The line says why a concept added for one need costs more in a codebase agents build than the change that adds it.
- The added reason costs the line no catch where it was measured: on `compose-catch`, rebuilt so that composing existing parts demonstrably meets the need, the sharpened line and the previous wording each led review-code to fault the new concept and name the composition (`n = 1` per arm, in-sample; `verification/recipes/review-code.md`). That case does not separate the two wordings.

### Negative
- The line runs to 88 words, from 82, counting every word after its leading `- `, handle included, where half the sets' lines run 45 to 60.
- The issue's concern stays a risk: a sharper reason for widening could push an agent further toward extending a misplaced concept. On the review-code drives of the caller line, run with this sharpened line in the project's architecture skill, the head arms of `caller-catch` and `caller-catch-gated` each listed this line as departed by the QA mode, a push against adding the concept rather than toward extending it (`n = 1` per run, in-sample; `verification/recipes/review-code.md`).

## Enforced by
partly — `tests/test_starter_principles.py` holds the line's shape; `tests/test_setup_project_versions.py` pins the current wording to the newest surfaces version; the `widen-catch`, `widen-quiet`, `compose-catch` and `compose-quiet` scenarios in `verification/recipes/review-code.md` drive the line as non-regression.

## Revisit when
Real project use or a drive shows the sharpened reason pushing an agent to extend a misplaced concept rather than question it (read in `doodledood/manifest-dev` GitHub Issues and in the review-code recipe's caller and widen scenarios).

## Source
- Session: the assignment that ruled on issue #508, 2026-12-11.
- Related: 20261211-rejected-standalone-starter-lines-for-test-modes-and-stacked-guards, 20261211-starter-principles-take-the-owners-verdicts-on-issue-494
