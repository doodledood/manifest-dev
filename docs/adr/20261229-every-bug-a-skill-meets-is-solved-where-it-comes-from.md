# ADR: Every bug a skill meets is solved where it comes from

## Status
Accepted; amended by 20261230-in-do-the-earlier-fixes-come-out-before-the-design-is-built: in `do`, the earlier fixes come out before the design is built, and a design that breaks a report is repaired

## Area
define / do / figure-out

## Decided by
The user, for these rulings:

- `figure-out`, `define` and `do` each hold every bug they meet to one rule, in the part that every run
  reads. It is a default built into the skills, and a project's own rule on the same point wins over it.
- What the rule asks: the step before a fix, the design and the earlier fixes out from the second of a kind
  on, a check only for what no design can hold, and a small fix for a true one-off.
- The rule is not left to setup, and what setup offers stays as it is.
- What it is for: a project makes fewer problems for itself over time. Its worth shows later, in fewer bugs
  and a more stable system, and not in the run that makes the fix.

An agent under the user's delegation for this change, with no review, for the rest: the words and where in
that part they stand, what happens when the design is too large or is somebody's choice, and the one line
that a one-off owes.

The first ruling reverses two lines of earlier records, both of which kept the step out of `do`. Neither
record names its line among the user's rulings.

## Context
The step before a fix was tried and accepted in
`20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen`: write down what in
the design allows the fault, which earlier fixes it needed and the design in which it cannot happen, and
from the second of a kind on build that design and take the earlier fixes out. The user still had to ask
for it at each bug. One reason is that the skills held it in one place only. It was also still needed in a
project whose always-read file held the step, mostly in sessions that ran none of these skills.

- `figure-out` had it in a file that loads when the topic is a bug. A bug met beside another topic never
  reached it.
- `define` had it from 24 to 27 December. An unattended trim of its task files then took it out. The
  record of 26 December lists where the step stays and leaves `define` out, without saying that it goes.
  That part was an agent's.
- `do` never had it, "because it works from the Manifest". But `do` meets bugs that no Manifest names: its
  own, those on the path of the change, and those a review reports.

`20261224-setup-offers-the-step-before-a-fix-for-the-file-every-session-reads-surfaces-v49` offers the
step to a project. It reaches only a project that said yes.

In the replay that the first record holds, the place seemed to matter as much as the words. The design
changed in 0 of 12 builds with only the aim, in 1 of 6 with the step inside the goal, and in 3 of 4 with
it in the file that every session reads. That is one fault with few runs, and in the same replay
`figure-out` read the step and all four of its plans still added one more limit.

## Decision
Each of the three skills carries the rule once, in the entry prompt that every run reads, among the things
that fail a run. It covers every bug the run fixes or plans to fix, also when the bug is not the topic. It
says how a bug is fixed and never which bugs a run takes on.

- **Before the fix,** the run writes down what in the design allows the bug, which earlier fixes that
  weakness needed, where else it sits, and the design in which it cannot happen.
- **A first of its kind** is fixed in every place it sits.
- **From the second on,** that design is the fix. It answers every report that the earlier fixes answered,
  and they come out. In `do`, an earlier fix that has to stay shows that the design is not found yet. A
  Manifest owes that result, and the design that `define` found is one way there.
- **Where the design has to wait,** because it is a project of its own, is somebody's choice or, in `do`,
  crosses a hard limit of the Manifest, the bug is still fixed in every place it sits, and the design is
  named to whoever decides. In `do`, a place that such a limit keeps out is named with it.
- **A check,** beyond the fix's own test, covers only what no design can hold.
- **A true one-off** gets a small fix, and one line saying so.
- **A project's own rule wins,** on how a bug is fixed and on how far. `do` reports what that leaves.

`figure-out` holds what it recommends to the rule, `define` holds the Manifest it writes, and `do` holds
what it builds. A goal from `define --goal` carries none of it: the user turned that down
(`20261224-rejected-the-step-before-a-fix-in-the-goals-write-goal-writes`).

The copies are on purpose. A shipped skill stands alone, and a run cannot load a reference for a bug that
it has not recognized as one of a kind.

## Alternatives Considered
- **Leave it to setup** — Not chosen by the user. The three skills would stay shorter, and only projects
  that took the offer would have it.
- **A line in the starter principles** — Not chosen: it reaches only projects that take it, and the set
  already holds the aim, **Solve problems at their source.** The aim alone changed no build in the replay.
- **A reference that loads when a bug is met** — Not chosen: that is how `figure-out` had it, and a run on
  another topic did not reach it.
- **A setting that turns it off** — Not needed: a project states its own rule where it states the others,
  and that rule wins.

## Consequences

### Positive
Hoped for. *Evidence* says how much of it was seen:

- Nobody has to ask for the kind to be solved at each bug.
- A repeated bug leaves less code behind instead of one more special rule.

### Negative
- Every run of the three skills reads it, also when it meets no bug: about 180 words in `figure-out`, 210
  in `define` and 250 in `do`.
- Work on a repeated bug costs more in the run that fixes it. On the real one below, the two builds with
  the rule used about a quarter and more than half more tokens than the builds beside them.
- The fix of a repeated bug grows, and so does its review.
- Three copies have to change together. The test below fails when a shared clause is lost in one.

## Evidence
Runs of 2026-12-29 on small made-up projects and on the real bug of the replay, one or two for each text
and case, marked by readers who did not know which text made which. The table is in
`verification/recipes/do.md` → *Evaluation design (a bug is fixed where it comes from)*.

These runs can show one thing: whether a run does what the rule asks, which is to find the design and build
it. They cannot show what that saves afterwards, which the North Star's measure *Bugs that come back* is
there to count. So a tie here is no ground for taking the rule out, and a miss asks for a better way to
reach the design.

- **The step before a fix changed no result.** In the three cases made for it, a bug that is the third of its
  kind in `do`, in `figure-out` beside another topic, and in `define` beside a feature, every run on the
  text before it passed too. The agents on that machine get instructions from their owner that already ask
  for the step, so a tie cannot tell what the rule does for somebody without them.
- **On the real recurring bug of the replay it did not help.** `do` built it twice on today's text and once
  on each wording of the rule, and all four builds added one more rule beside the old ones. Both builds with
  the rule wrote the step down, judged that each earlier fix answers something else, and kept them. A second
  wording against that excuse did not change it. One of the two did repair the same weakness in a second
  place. The Manifest named no design and held the size to a bug fix, and `figure-out` and `define`, which
  ask for the design first, did not run before it.
- **What has to stay small stays small,** a single failure, a misspelt word and a goal that must not carry
  the step among them.
- **A project that asks for the smallest fix gets it.** No text gave it a redesign. The one before the rule,
  and the rule's first wording, still repaired a second place that nobody had reported, which their reader
  calls a close call. With *how, or how far,* the run left it alone and reported it.

The rule stands on the user's ruling, and not on these runs. The miss on the real bug still counts: where
the design is not built, there is nothing to save later. The runs also weaken the replay's hint that the
place decides: the agents' own always-read instructions held the step in all four builds of the real bug,
and none of them changed the design.

## Enforced by
partly — `tests/test_a_bug_is_solved_where_it_comes_from.py` fails when a skill loses a clause of the
rule, states it twice, or `define` stops keeping it out of goals. The cases in *Evaluation design (a bug
is fixed where it comes from)* in `verification/recipes/do.md` exercise it in all three skills, with
cases that have to stay small beside the ones that must not. Whether two bugs are of one kind, and
whether the design is right, stays judgment.

## Revisit when
Runs on real projects that read the rule answer a repeated bug with one more special rule, as both trial
builds did, or a one-off with a redesign, in two or more reports; read in `doodledood/manifest-dev` GitHub
Issues.

## Source
- Session: figure-out investigation and build on 2026-12-29
- Related: amends 20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen: the
  step now stands in the entry prompt of all three skills, and `do` is no longer left out
- Related: amends 20260728-bound-the-acceptance-contract-from-above: the ceiling counts as required the other
  places and the design that a bug's fix takes in
- Related: reverses one line of 20261226-slim-delta-manifests-and-builtin-do-standing-completion-ledger,
  which kept the step out of `/do`
- Related: narrows 20261102-an-addition-that-costs-every-run-earns-its-place-by-evidence: three lines that
  every run reads rest on the user's ruling
- Related: 20261224-rejected-the-step-before-a-fix-in-the-goals-write-goal-writes stays in force
- Related: 20261224-setup-offers-the-step-before-a-fix-for-the-file-every-session-reads-surfaces-v49 stays:
  the project's file also reaches sessions that run no skill
- Related: 20261229-in-do-a-fix-covers-its-weakness-everywhere-and-a-design-comes-before-a-check changes
  what in `do` pulled the other way
- Related: 20261229-the-goal-says-that-problems-get-fewer-because-each-is-solved-where-it-comes-from states
  the outcome it serves, and 20261229-the-north-star-counts-the-bugs-that-come-back what would show it
- Related: 20261013-the-users-rules-override-plugin-defaults is why a project's own rule wins
