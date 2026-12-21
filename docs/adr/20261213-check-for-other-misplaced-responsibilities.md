# ADR: Check the same boundary before calling a misplaced responsibility a one-off

## Status
Accepted — amended by 20261221-starter-principles-dependency-minimization-polling-gate-and-workarounds-surfaces-v46: widens **Solve problems at their source.** in `working-practice.md` from `"Fix recurring problems"` to `"Fix recurring problems or workarounds"` in surfaces v46

## Area
Project context

## Decided by
An agent under the owner's explicit delegation to decide the five proposals in
https://github.com/doodledood/manifest-dev/issues/523, without personal review.

## Context
Moving one policy out of a shared service can leave other policies from the same
caller in place. No test need fail. A search for other uses of the moved name can
miss every one of them.

## Decision
Revise proposal 2 in **Solve problems at their source** in v38. Check for the same
ownership error before calling the case isolated. Keep the five kinds of work and
the small-first path for urgent or large fixes.

> **Solve problems at their source.** Fix recurring problems at the decision, rule or shared part that produces them in code, design, prompts, documents or process. When moving or removing a misplaced responsibility, look across the project for others crossing the same boundary, even under different names — a local patch leaves the cause in place, and callers or stored data can lock in the same mistake elsewhere. Yields for a confirmed one-off, or when an urgent fix or large change lands the small fix first and tickets the root fix right after.

## Alternatives Considered
- **Extend Fix root causes across every caller.** That code line starts with a defect.
  A misplaced rule can work correctly and can live in a prompt or process.
- **Expand Attack the premise.** A move can happen before a second guard or failure.

## Consequences

### Positive
The project can catch the next misplaced policy before a stored format makes moving it costly.

### Negative
A search by responsibility can take longer than looking for references to one name.

## Enforced by
partly — `tests/test_starter_principles.py` checks the line's form and
`tests/test_setup_project_versions.py` ties it to the update. The `setup-project cue-sheet`
drive checks whether moving preview logic also uncovers jury routing while shared checks stay.

## Revisit when
Project reviews find unrelated work swept into a move, or another owner-specific rule still left behind.

## Source
- https://github.com/doodledood/manifest-dev/issues/523
- Amends 20261205-design-and-working-practice-starters-solve-a-problem-where-it-comes-from
- Related: 20261211-rejected-standalone-starter-lines-for-test-modes-and-stacked-guards
- Related: 20261211-guards-stacked-on-a-held-decision-make-the-case-to-raise-it
