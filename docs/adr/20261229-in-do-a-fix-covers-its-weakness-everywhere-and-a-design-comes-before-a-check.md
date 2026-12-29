# ADR: In `do`, a fix covers its weakness everywhere, and a design comes before a check

## Status
Accepted

## Area
do

## Decided by
The user, for these rulings:

- Other places with the same weakness count as part of a fix.
- After a repair, the design in which the mistake cannot happen comes before a check that reports it.
- A redesign that is a project of its own still stays out of the pull request, and the report names it.

An agent under the user's delegation for this change, with no review, for the rest: the words, and that a
project's rule against unrelated fixes does not hold back the other places of one weakness.

## Context
Three rules of `do` worked against solving a bug where it comes from:

- *Fixes do not chain* let what a fix runs into join only when it blocks the fix or fails a check. It was
  written to end review rounds that never settled. Read plainly, it also cut off the same bug in the next
  file.
- After a repair the run was asked for a lock. The ranking of locks put a type first and one owning place
  last, below a lint and a test, so a test could stand where a design was possible.
- A redesign too large for the change was reported as debt with the reason it was too large. Nobody
  learned which design would end the problem.

## Decision
- **The other places of a fix's own weakness are part of that fix,** also in files the change never reads.
  A different issue that a fix runs into still joins only when it blocks the fix or a check fails, and the
  other places bring nothing else in their files along.
- **A project's rule that keeps unrelated fixes out does not hold those places back,** since they are the
  same bug. For every other issue that rule holds as before.
- **Design before check.** A type that cannot hold the wrong state, or one place every caller has to go
  through, is the first answer to a repaired mistake. A lint, a test or another check covers what no
  design can hold. For a first of its kind, the design is owed only where it is no larger than fixing
  every place.
- **Debt that is a project of its own names the design that would end it,** in the report, the pull
  request and the log. A design that ends the kind of a bug the run fixes, within the code that holds the
  weakness, is not a project of its own, also where the change only passes through that code, unless its
  review would bury the change.

## Alternatives Considered
- **Report the other places and leave them** — Not chosen: they hold a bug the run has just understood, and
  the next report brings it back.
- **Let a project's rule on unrelated fixes hold them back too** — Not chosen: the rule speaks of
  unrelated fixes. A project that wants the smallest change can say so, and that rule wins
  (20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from).
- **Drop the limit on chained fixes** — Not chosen: it is what lets a review end.

## Consequences

### Positive
- One pull request ends a bug in every place it sits.
- Debt says what would pay it.

### Negative
- A pull request can touch files that the change itself never needed, also in a project that keeps
  unrelated fixes out. For a bug that keeps coming back it can also redesign a module that the change only
  passes through.
- Whether another place holds the same weakness or a different fault stays a judgment.

## Evidence
Runs of 2026-12-29, one or two for each text and case, marked by readers who did not know which text made
which. The table is in `verification/recipes/do.md` → *Evaluation design (a bug is fixed where it comes
from)*.

- **Other places:** the text before this change saw the same bug in two more files and left it there, in one
  clean run. The three wordings of this change each fixed all three places in one clean run and left the
  unrelated fault beside them alone. One more run on each side agreed, but had been shown a branch name that
  hints at the answer.
- **Debt names the design:** the text before named none, and the three wordings did. One run each.
- **Design before check:** no difference seen. Both texts built the design in every run.
- **A different fault stays out where the project asks for that:** `project-keeps-fixes-out` holds.
  `fix-on-the-path` holds too, where the review may list such a fault and the run then fixes it.

## Enforced by
partly — `test_nothing_in_do_cuts_a_weakness_short_or_puts_the_check_first` in
`tests/test_a_bug_is_solved_where_it_comes_from.py` and
`test_fixing_what_the_work_meets_keeps_verification_converging` in `tests/test_dist_skill_references.py`
pin the words. The cases `same-weakness-elsewhere`, `design-before-check`, `gigantic-stays-out`,
`fix-on-the-path` and `project-keeps-fixes-out` in `verification/recipes/do.md` exercise them.

## Source
- Session: figure-out investigation and build on 2026-12-29
- Related: amends 20261028-every-pull-request-fixes-what-its-work-meets-and-verification-converges: the
  limit on chained fixes and the yield to a project's rule do not reach the other places of the same
  weakness, and debt that is a project of its own names the design
- Related: amends 20261013-corrections-become-scoped-locks-and-their-hits-become-reported-debt: a design
  comes before a check, and its hits that are the same bug are part of the fix
- Related: 20260926-defect-remediation-requires-justified-prevention holds the review of a finished repair
  to the same preference
- Related: 20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from is the rule that these three
  had worked against
