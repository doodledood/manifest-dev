# ADR: The North Star counts the bugs that come back

## Status
Accepted

## Area
North Star

## Decided by
The user, for the measure: the share of bug fixes that repeat an earlier kind of bug, going down over time.
An agent under the user's delegation for this change, with no review, for its wording, how a repeat is told
and what is counted.

## Context
The goal in `NORTH_STAR.md` now says that problems get fewer as the work continues
(`20261229-the-goal-says-that-problems-get-fewer-because-each-is-solved-where-it-comes-from`), and nothing
counted that. The rule behind it asks each run to solve a bug where it comes from. What that is worth does
not show in the run that makes the fix. It shows later, in fewer bugs and a more stable system, so trials of
single runs cannot say whether the rule works.

## Decision
*How we know* gains **Bugs that come back**: among the bugs fixed after they shipped, the share that a better
fix of an earlier shipped bug would have prevented. It should go down.

- **One change of design that stops both is the test of a kind.** Whoever marks a repeat names it, and it has
  to be one the project could have made at the earlier fix, since a bold enough redesign prevents almost
  anything. The same file or the same symptom is not enough.
- **Only what shipped counts,** on both sides. A repair of work inside its own pull request is no bug here. An
  earlier fix counts whatever commit carried it, a feature's among them.
- **Each bug is marked by itself,** also where one commit fixes several. Places fixed together count once. A
  place that a fix left and a later one repairs is a repeat, since fixing every place was within reach. A bug
  that nobody can place is counted apart.
- **Each period looks back equally far.** A longer history holds more bugs to repeat, and the share would rise
  by itself.
- **A gap in a prompt is a bug** where a run went wrong for lack of the line.
- **The number of bugs is read beside the share.** Fewer one-offs alone push the share up while things get
  better.

Its state is `empty` until somebody counts two periods of one project. No reading and no target stands in the
North Star.

## Alternatives Considered
- **No measure** — Not chosen: whether the rule works would stay an impression.
- **The number of bug fixes** — Not chosen as the measure: it moves with how much is built and how closely
  people look. It is read beside the share.
- **The same weakness in the design as the test of a kind** — Not chosen, although two readers agreed on it more
  often (see *Evidence*). How wide a weakness is drawn decides the mark, and the readers said so themselves. A
  named change of design can be checked against both bugs.
- **Whether a run builds the design** — Not chosen: it is what the trials of the rule read, and it says nothing
  about what that saves later.

## Consequences

### Positive
- The rule can be kept, changed or dropped on what it is for.

### Negative
- Somebody has to read each fix and its history. Two readers will not always agree, so a small change in the
  share means nothing.
- It says nothing until enough time has passed for a bug to come back.

## Evidence
Tried on 2026-12-29 on the 20 latest commits of this repository whose title says `fix`, by two readers who did
not see each other's marks.

- **On a first draft,** which asked for the same weakness in the design, both gave all 20 the same mark: 7 no
  bug, and of the other 13, 8 a repeat. They named the same earlier fix for 4 of the 8.
- **On the next wording,** which asked for one change of design and for bugs that shipped, they gave the same
  mark to 11 of the 13. One counted 8 repeats and the other 6, of which 4 with the same earlier fix.
- **Both asked for the same limit** on how bold that change may be. It is in the decision above and has not been
  tried.

Both readers are the same model with the same brief, so people may agree less. The sample is a try of the
wording and no first reading: it takes commits and not a period, and one bug from each.

## Enforced by
none — a position the owner ruled; the North Star informs and never binds.

## Source
- Session: figure-out investigation and build on 2026-12-29
- Related: 20261229-the-goal-says-that-problems-get-fewer-because-each-is-solved-where-it-comes-from holds the
  sentence it measures
- Related: 20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from is the rule whose worth it shows
