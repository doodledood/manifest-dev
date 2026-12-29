# ADR: Rejected: the step before a fix in the goals write-goal writes

## Status
Accepted

## Area
Goal setting

## Decided by
The user, on 2026-12-24, with the replayed builds in front of them. They gave no reason and no condition
to look at it again.

## Context
The step asks for three things in writing before a fault is fixed: what in the design allows it, every
earlier fix that part needed, and the design in which it cannot happen. From the second fault of a kind
on, that design is the fix and the earlier fixes come out.

In a replay of one real fault, 1 of 6 builds whose goal held the step, in three wordings, changed the
design. One of those wordings also stood, word for word, in the project's always-read file: there 3 of 4
builds changed the design, and in the goal 0 of 2. An earlier round of plans, with nothing built, pointed
the other way: 2 of 3 with the step in the goal planned the redesign. These are few runs of one fault, so
chance can explain part of the gap. The whole replay is in
`20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen`.

## Decision
`write-goal` does not put the step into a goal. Faults a person names are still fixed at their cause,
wherever else that cause sits.

## Alternatives Considered
- **A paragraph for work that goes on finding faults, such as a hill-climb or a simulation** — Turned
  down. The cases written for it passed, but they show what a goal says and not what an agent does with
  it.

## Consequences

### Positive
- A goal keeps its 4,000 characters for the outcome.

### Negative
- Work that starts from a goal alone, in a project that does not hold the step, never meets it.

## Enforced by
partly — `tests/test_a_bug_is_solved_where_it_comes_from.py` and `tests/test_define_goal_mode.py` fail when
`define` loses the line that keeps the step out of a goal. The `recurring-fault` scenario of the
`define-goal` recipe reads a written goal for it.

## Revisit when
The agent that wrote this record suggests one condition, since the user named none: a replay of another
real fault in which goals that hold the step change the design more often than goals that do not; read
in `verification/recipes/define-goal.md`.

## Source
- Session: interactive session on 2026-12-24
- Related: 20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen holds the
  step in the bug guidance of `figure-out` and `define`
- Related: 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out preserves
  this rejection for `/define --goal` after retiring `write-goal`
