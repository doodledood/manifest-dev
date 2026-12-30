# ADR: In /do, the earlier fixes come out before the design is built, and a design that breaks is repaired

## Status
Accepted

## Area
do

## Decided by
The user, for these rulings:

- When the redesign of a repeated bug breaks something, `do` repairs the design and goes on. It does not go
  back to one more rule.
- It goes into a pull request although it missed the bar of its trial, on the condition that the cases that
  have to stay small still do. The user merges it or not.

An agent under the user's delegation for this change, with no review, for the rest: that the earlier fixes
come out before the design is built, that the weakness is named by what the design cannot tell, when an
earlier fix may stay, the way to stop, and the words.

## Context
`20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from` has `do` build the design in which a bug
cannot happen from the second of its kind on, and take the earlier fixes out. On a real recurring bug, all
four builds of its trial added one more rule all the same. The two that had the rule wrote its step down, with
a design for the new report alone, and kept every earlier fix because they judged that each answers something
else. No build had tried a design with the earlier fixes out.

So a push to repair a broken design had nothing to act on. No design had been put where it could break.

## Decision
From the second bug of a kind on, `do` works in this order of outcomes:

- **The weakness is what that part of the design cannot tell or does not know,** and never the new report's
  own story. A rule, exception or limit that an earlier report put there to make up for the same gap is an
  earlier fix of it, however different that report looked.
- **All of those are out before the design is built,** and the design is tried on each of their reports as on
  the new one.
- **What breaks then shows what the design still lacks.** The design is repaired or takes another shape. No
  earlier fix goes back in, and no new rule goes beside it.
- **An earlier fix stays only where it would be needed with that gap filled too.** The report lists each as
  gone, or as kept with that reason.
- **That no design holds needs evidence,** the same as for a gate out of reach. The report then names each
  design tried and the report it broke. The earlier fixes go back, and the bug is still fixed in every place
  it sits. The same holds where the design turns out to be too large, over a hard limit or someone else's choice.

A true one-off, a first of its kind, a design that is a project of its own and a project's own rule are
treated as before. `figure-out` and `define` do not change: they build nothing, so they cannot try a design.

## Alternatives Considered
- **Only add "repair the design and go on"** — Not chosen: in the four builds no design was ever tried
  without the earlier fixes, so the line would have met no case.
- **Name the weakness as before, and take out the earlier fixes that belong to it** — Tried first and
  replaced. Both builds described the weakness in the words of the new report, so most old rules seemed to
  belong to something else. One build removed two of them and repaired its design. The other took two out and
  put both back, because it judged that they answer another cause.
- **Leave `do` as it was, because the trial missed its bar** — Not chosen by the user. Both builds on the
  second wording took earlier fixes out and put none back. The three builds on earlier forms of the rule took
  none out.
- **A third wording** — Not tried. The rule written before the trial allowed two.

## Consequences

### Positive
- On the recurring bug, both builds on the second wording removed rules that earlier reports had left behind,
  repaired the design when an old report broke, and put nothing back.
- The report shows which earlier fixes are gone and why any other stays, so a person can question it.

### Negative
- Every `do` run reads about 180 words more, also when it meets no bug.
- The rule is not finished work. Both builds still left six or eight old rules with the same weakness, most
  of them where the new report did not reach.
- A redesign that takes earlier fixes out can bring an old report back. The run has to try each of them, and
  it can only try those that it finds.
- A run that takes out a fix with a cause of its own by mistake is told to repair the design, not to put that
  fix back. No run did this. The words stay strict because the first wording left that way open and one build
  used it wrongly.

## Evidence
**The trial missed its bar, and by the rule written before the runs nothing would ship.** The user set that rule
aside after seeing the results.

The trial, its rule and every run are in `verification/recipes/do.md` → *Evaluation design (a design that
breaks a report is repaired)*. Neither build on the second wording removed all or nearly all of the old rules. As
the blind readers judged, no build on either wording brought an earlier report back.

It is one bug and two builds for each wording. The second wording was written from what the first builds
missed. The user decided on how many old rules were gone beside the builds on earlier forms of the rule. That
was not the comparison written down before.

The eight cases that have to stay small, or that already passed, each ran once on the words of the trial, and
all hold.

After the trial a review added one clause: the earlier fixes stay or go back when no design holds, or when the
design has to wait. No run of the trial reached that end, so the clause is untested.

## Enforced by
partly — `tests/test_a_bug_is_solved_where_it_comes_from.py` fails when `do` loses a part of this. The case
`first-design-breaks-a-report` in `verification/recipes/do.md` exercises it. Whether an earlier fix belongs
to the same weakness, and whether the design is right, stays judgment.

## Revisit when
Reports of `do` runs on real projects keep earlier fixes that a later bug shows to be of the same weakness, or
bring an earlier report back, in two or more cases; read in `doodledood/manifest-dev` GitHub Issues.

## Source
- Session: build and trial on 2026-12-30
- Related: amends 20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from: in `do`, an earlier fix that
  has to stay no longer only shows that the design is not found yet
- Related: 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence: the added words rest on the
  user's ruling, on a partial gain
