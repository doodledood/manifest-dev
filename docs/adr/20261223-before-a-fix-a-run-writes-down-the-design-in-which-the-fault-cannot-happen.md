# ADR: Before a fix, a run writes down the design in which the fault cannot happen

## Status
Accepted; amended by 20261229-every-bug-a-skill-meets-is-solved-where-it-comes-from: the step stands in the entry prompt of `figure-out`, `define` and `do`, which every run reads, and no longer in their bug guidance; a trim of the task files had taken it out of `define` on 2026-12-27 without a ruling of the user, and `do`, which this record left as it was, now carries it

## Area
define / figure-out

## Decided by
The user, with the results below in front of them, for these rulings:

- The step before the fix goes into the bug guidance of `figure-out` and `define`, although no gain is
  shown for it there.
- A class of faults is best made impossible. A check is one way, and a better architecture is usually
  the better one.
- From the second fault of a kind on, that design is built and the earlier fixes come out.

An agent under the user's delegation for this change, with no review, for the rest: the wording and the
case that stays small.

## Context
`20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way` already says that a fault is fixed at
its cause, wherever else that cause sits. That is an aim. A person whose goal, project rules and
principles all said the same still had to tell the agent, fix after fix, to solve the kind and not the
case, and once more that the fix was not deep enough.

One such moment was replayed. A simulator sets how bright its picture is shown, and fix after fix had
added one more rule to that, each for one kind of scene. The next report was a scene that came out
black. The agent before the change planned a limit for that scene, and it took two more messages from
the person until the rules gave way to one law.

Each run in this table was a full build in its own copy of the project, on `claude-opus-5-6`, from the
same handover. Nothing could be rendered. After each round a fresh reader graded the code changes without
knowing which run was which. The real redesign was mixed in each time, and from the second round of builds
on a known patch too. Each came out as what it is. "Design" means that one law or one owner took the place
of the special rules.

| What the agent was told | The design was changed |
|---|---|
| Only the aim, in six wordings of the goal | 0 of 12 |
| The step inside the goal, in three wordings | 1 of 6 |
| The step in the project's always-read file, one wording, in a section of its own near the top | 3 of 4 |

The runs that were told only the aim could state it back. They planned a fix first and widened it
afterwards. Nothing made them read the earlier fixes before the plan stood. The third wording in the goal
was word for word the one in the always-read file. The design changed in neither of its two runs, though
both reached further than the two builds before them. Those agents listed the earlier fixes and kept
nearly all: one wrote that a rule "still does something". So the place seems to matter as much as the
words. This is one fault in one project with few runs, and differences of this size can be chance.

A round of plans, with nothing built, had come before the builds with the step, and pointed the other way
for the goal. With only the aim, 2 of 2 planned one more limit. With the step in the goal, 2 of 3 planned
the redesign and the third a part of it. By the rule set before that round, it counted only if the
person's own message led to a full redesign twice, and it did not. So it was a lead, and the builds are
what the decision rests on.

The line in `figure-out` was then tried at the same moment: two investigations with the text before the
change and two with the new one, each ending in a plan and no build. A fresh reader graded the plans
without knowing which was which, with two earlier plans mixed in: one graded a redesign, one a patch. All
four planned one more limit, and none named an earlier fix to the brightness, although every
run had read the file that holds the line. So the line changed nothing there.

## Decision
Before a fix is planned, the run writes down what in the design allows the fault, every earlier fix that
same weakness needed, and the design in which the fault cannot happen.

- **A first fault** is fixed in every place its cause sits, as before.
- **From the second of a kind on**, that design is the fix, and the earlier fixes come out. One that has
  to stay shows that this is not yet that design. The design is tested against each report that those
  fixes answered.
- **A check** beyond the fix's own test covers only what no design can hold.
- **A single failure whose cause is not shown to come back** gets a small fix or none.

`figure-out` carries it in the class line of `tasks/BUG.md`, and `define` as a Default in its own
`tasks/BUG.md`, within what is the agent's to decide. The paragraph in `define/SKILL.md` on looking for
earlier fixes before a guard stays: it says whom to ask when the choice belongs to the owner. `do` is
unchanged, because it works from the Manifest.

`write-goal` is unchanged: the user turned the step down for the goals it writes
(20261224-rejected-the-step-before-a-fix-in-the-goals-write-goal-writes).

Neither line has an exception for a design too large for the change at hand. Where a project holds the
starter line **Solve problems at their source.**, the small fix lands first and the change at the cause
follows as its own.

## Alternatives Considered
- **The step in a project's always-read file** — Chosen beside this one, as a change of its own that
  offers it through `setup-project`: it did best in the replay. That file belongs to the project, so a
  person says yes first.
- **No line in the two skills, and only that offer** — Not chosen: no scenario named under *Enforced by*
  got worse with the lines, and they reach bug work in projects that never took the offer.
- **A stronger wording of the aim** — Not chosen: six were tried in the replay, and none changed the
  design.
- **Taking out only the earlier fixes that the design makes needless** — Not chosen: in the replay both
  builds with those words kept every earlier fix.
- **A review after the fix that asks whether it reached the kind** — Not chosen: by then the narrow fix
  is planned, built and tested, and every run would pay for the extra pass.
- **A script that finds repeated faults** — Not chosen: it permits the mistake and reports it, and it is
  one more thing to keep true.
- **The step before any code is written, not only before a fix** — Not chosen: the user turned down a
  check of that kind (20261211-rejected-a-principles-review-pass-a-pre-code-concept-check-a-strain-callout-and-a-required-ci-check).
  A fault is the moment at which earlier fixes exist to be read.

## Consequences

### Positive
Hoped for, and not measured in these two skills:

- The person has to say it less often at each fix.
- A repeated fault leaves less code behind instead of one more rule.

### Negative
- A fix for a repeated fault grows, and so does its review.
- Every bug task now reads history before it plans, also when it finds nothing there.

## Enforced by
partly — the scenarios of *Evaluation design (a fault that is not the first of its kind)* in
`verification/recipes/figure-out.md` exercise the step in both skills, with cases that must stay small
beside the ones that must not, and eval cases `37` and `39` hold the line between a check and a one-off.
Where the old text ran the same scenario it passed too. One run each shows that nothing got worse there,
which is little evidence of safety and none that the step helps.
Whether an agent finds the right design stays judgment.

## Revisit when
Beyond the two replayed plans in the *Context*, a run that carried the step answered a repeated fault with
one more rule, or a one-off with a redesign, in two or more reports; read in `doodledood/manifest-dev`
GitHub Issues.

## Source
- Session: interactive sessions on 2026-12-23 and 2026-12-24
- Related: 20261224-rejected-the-step-before-a-fix-in-the-goals-write-goal-writes holds the place the user
  turned down
- Related: amends 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way: from the second fault
  of a kind on, the design that prevents it is the fix, and not only every place its cause sits
- Related: 20260926-defect-remediation-requires-justified-prevention holds a finished fix to the same
  preference. This one acts before the plan
- Related: 20261205-design-and-working-practice-starters-solve-a-problem-where-it-comes-from says what
  happens when the change at the cause is large or the fix is urgent. That stays
- Related: 20261013-corrections-become-scoped-locks-and-their-hits-become-reported-debt looks for a type
  or structure before a check too. A check that a person asks for, or that a correction calls for, is
  still named
- Related: 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence asks for a shown gain.
  This record narrows it for the two lines: they load for bug work only, no gain is shown for them, and
  they rest on the user's ruling
- Related: 20261211-rejected-standalone-starter-lines-for-test-modes-and-stacked-guards widened the
  starter line **Attack the premise** to a run of guards. That line stays as it is
- Related: 20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds settles what a
  person's faults say about the outcome. This one starts once the fix is the agent's
