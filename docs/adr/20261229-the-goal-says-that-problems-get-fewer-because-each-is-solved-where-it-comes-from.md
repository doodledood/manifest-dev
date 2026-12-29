# ADR: The goal says that problems get fewer because each is solved where it comes from

## Status
Accepted

## Area
North Star

## Decided by
The user, who approved the sentence word for word.

## Context
The workflow already asks in many places that a fault is fixed at its cause: a starter principle, a
paragraph that setup offers, the bug guidance of `figure-out`, the harvest of `do`. The North Star did
not say what that is for. Its goal said that the code gets easier to change correctly, which a project
can reach while the same kind of problem still comes back under a new name.

The user stated the outcome behind the principle: a project should not make more problems for itself
over time but fewer, and solving a problem where it comes from is how.

## Decision
The goal in `NORTH_STAR.md` gains one sentence: "Problems get fewer as the work continues, because each
is solved where it comes from."

No other position changes. *How we know* has no measure for it, and gets no `empty` entry until the user
answers the one offered. The bet on convergence still says that every correction becomes a check. Both are
put to the user as offers and not written here.

## Alternatives Considered
- **Leave it to the starter principle and the skills** — Not chosen: they say how a problem is handled,
  and a session that weighs scope or priority reads the goal.
- **A principle in the North Star instead of a line in the goal** — Not chosen: solving at the source
  is the way. The outcome is that problems get fewer, and an outcome belongs in the goal.

## Consequences

### Positive
- A session can weigh a patch that leaves the kind of problem in place against the goal itself.

### Negative
- The goal promises something that nothing measures yet.

## Enforced by
none — a position the owner ruled; the North Star informs and never binds.

## Source
- Session: figure-out investigation and build on 2026-12-29
- Related: 20261013-the-promise-includes-a-codebase-that-gets-easier-to-change holds the sentence before it
- Related: 20261102-the-convergence-bet-counts-debt-paid-on-the-change-that-meets-it holds the bet named
  above
- Related: 20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from is the rule that serves it
