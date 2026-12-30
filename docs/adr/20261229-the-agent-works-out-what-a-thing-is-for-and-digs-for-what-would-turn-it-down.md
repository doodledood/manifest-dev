# ADR: The agent works out what a thing is for, and digs for what would make the person turn it down

## Status
Accepted; amended by 20261230-every-saved-goal-says-what-goes-wrong-for-somebody: `design`'s goal gains one sentence, on the user's yes to its words

## Area
define / figure-out

## Decided by
The user, for these rulings:

- A goal is what the person wants together with what would make them turn the result down. The skill
  digs hard for the second part, with rough versions for what they know only on sight.
- Given the right goals, what a page or a feature is for is the agent's to work out, and not a question.
- A question can be too low, when answering it takes expertise or they would be fine with either answer,
  and too high, when its answer is obvious or on record.
- A goal ties to the project's North Star. A saved one is timeless. No format for goals is built into the
  skills. What fails it is said as what goes wrong for somebody, and not as the step that was missed.
- What they approve is quick to judge and leaves them their grip on the work. A Manifest defines an
  outcome, for the agent that carries it out, and is not called a plan. Its summary is for them.
- `define` gives a goal to paste only when it is asked for one.
- Questions stay options to pick from, the recommended one first, with room for their own words.
- Finding the cause of something must not get worse.

An agent under the user's delegation for this change, with no review, for the rest: the wording, the
tests that a goal is held to, how far each skill carries them, and the cases.

## Context
In two sessions on one project, the skills asked a person seven times what a page should be for, as
options. They took or leaned to the recommended one each time, and in three said that they did not know
or that the agent should answer. What only they knew came out elsewhere: an end they hold, and what
would still be wrong with a page that met every line. The goals saved from those talks held passing
figures and layouts, and went stale when those moved.

Three things in the text led there:

- **The list of what a person owns named topics.** One was *who it is for, what they do, feel or come
  away with at each moment that matters, and what the project behind it gets from that*. For a page,
  that is what the page is for, which takes knowing what works.
- **Every open point of the outcome became a question.** The interview asked about all of them, and
  before the long look at the evidence that could have answered some.
- **Nothing said where *what is this for?* ends**, or what a goal must not hold when it is to last.

Six earlier changes each answered one kind of case around the same line, by a topic, a list or a new
question: 20261222-write-goal-and-define-interview-until-the-outcome-is-precise,
20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds,
20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way,
20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48,
20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out and
20261228-a-way-binds-only-where-the-person-keeps-it.

## Decision
- **Two things are the person's: what they want for its own sake, and what would make them turn the
  result down.** With them go the facts, limits, approvals and choices that only they hold or keep. Everything
  else is the agent's, including what the thing is for. The agent finds out what it serves, works out
  what it has to do, and shows that with the reason and the weakest point while a word still changes
  the work.
- **A question is judged by its height, not by its topic.** Too low, and the agent settles it. Too high,
  and the answer is obvious or on record. A fact that only the person holds is neither. *What is this for?*
  ends at something wanted for its own sake, which a line of the North Star is already.
- **The attention this frees goes to digging** for what they would turn down: first what they know and
  have not said, then what they see only in something rough.
- **Every goal is held to tests, whatever its form.** It shows what it serves, finished work can fail
  it, all that the person would love passes, and all that they would turn down fails, said as what goes
  wrong for somebody. How a run slips stays in the skill's instructions. A saved goal stays true when a
  figure, a setting or a guess moves. A goal for one piece of work keeps its finish line.
- **A guess that the person cannot judge in words is shown to them before their yes**, drawn roughly or
  told as a moment. One that stays open stands beside the goal and goes along with the work. A saved
  goal takes it only once they confirm it.
- **The goals of the three skills are the user's.** They said yes to the exact words of the `## Goal`
  sections in the recipes of `figure-out`, `define` and `design`. These replace goals that an agent had
  set under delegation.
- **What they say yes to fits in one reading,** and nothing that would change their yes stands only in
  a longer text.
- **The record is read before the first question.** The long investigation still waits for the answers,
  and so does any other report of what the agent found or assumed.
- **A Manifest says whose proposal a figure or a limit was** where the person only went along with it.
  Written down as theirs, it bound the work harder than they had meant.

This changes parts of earlier records:

- It reopens the list of what a person owns in 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way,
  which an agent had decided. Its reason stands: the person owns the outcome. One topic goes,
  what the thing is for, because it handed the person a question that takes knowing what works. The
  others stay, grouped under what they want and what would make them turn the result down.
- It narrows, by the user's word, two of their rulings. What a page is for was to be settled with the
  person before design
  (20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes); now the agent
  works that out and shows it, and the person corrects it. The page's goal is still agreed with them
  before design, and saved only on their yes to its exact words. Root questions came first, after at
  most a brief look (20261227-simplify-figure-out-to-root-outcomes-unified-cold-check-and-lazy-docs).
  They still come before the long investigation, but the brief look now has to cover what the project
  wants, has decided or turned down, and who uses it, so that nothing on record is asked.
- It lifts, by the user's word, the set form of a saved goal in that same record of December 24 and in
  20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51: who it serves, what
  they come away with, what the project gets, what fails it and which aim wins. A goal may still say all
  of these. Its tests decide, not its parts. `setup-project` and the harness that projects receive say
  the same since https://github.com/doodledood/manifest-dev/pull/611.
- It amends 20261228-a-way-binds-only-where-the-person-keeps-it: its test for whether a question is the
  person's becomes the test of height. That a way binds only where they keep it, and that it is named
  once, stand.

Five smaller things change with it, by the agent's choice:

- Nobody is asked any more what would make a thing a great success. That is what the thing is for in
  other words: the agent works it out from the purpose, and the person corrects it.
- The digest of a Manifest used to report every hole that the review found. It now reports each finding
  that was rejected, and each hole that touched something the person said or would notice.
- A rework with a saved goal could ask at most whether the goal still holds. It may now also ask about
  something the goal leaves open, or a conflict with it.
- The digest no longer lists the pieces of work one by one, nor what the agent may revise on the way. It
  says in a few lines what the work will consist of and which debatable choices are left open.
- `define` no longer says of itself that it hands work off "as a copyable definition of done". Asked in
  those words, it now writes a Manifest unless a goal to paste is asked for.

## Alternatives Considered
- **Take purposes off the list and add a line that bans asking about them**: the smallest edit. Not
  chosen: it is a seventh case beside six, and the next question that is too low has another topic.
- **Ask the same questions with better options**: keeps the talk as it is. Not chosen: the person cannot
  judge the options, however good they are.
- **Ask nothing and show a finished result**: least effort for them. Not chosen: what they know and have
  not said is on no record, and they would meet it only as a fault.
- **Write an open guess into the goal they say yes to**, pointed out as the agent's: nothing is lost.
  Tried during this work and not kept: a saved goal has no mark for one line, so the yes turned a guess
  into a rule for every later run.
- **Give goals a set form**, such as who, what and what fails it: easy to check. Not chosen: the user
  ruled it out, and a goal can fill the form and still let through what they would turn down.

## Consequences
- Positive: a person is asked less that they cannot judge, and more that only they can say.
- Positive: a saved goal does not need new words each time a figure moves.
- Negative: the agent can work out a wrong purpose. It says so early, with the weakest point, and the
  person has to read that line to catch it.
- Negative: whether a question is too low stays a judgment, so a run can still ask one.

## Enforced by
partly — `tests/test_shared_blocks.py` pins the shared text (`OUTCOME_AND_WAY`, `OUTCOME_INTERVIEW`)
word for word in the skills that carry it. The scenarios `page-without-a-purpose`, `hone-then-climb`,
`handover-note` and `which-goal-fails` of `verification/recipes/figure-out.md`, `after-goal-talk` of
`define.md` and `finished-page` of `design.md` hold the behavior when they are run. `helper-goal` of
`prompt-engineering.md` holds the same tests of a goal for a skill that this change leaves as it is. How high a question sits stays judgment.

## Source
- Session: the user's rulings in the session that asked for this change
- Related: narrows 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way,
  20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes and
  20261227-simplify-figure-out-to-root-outcomes-unified-cold-check-and-lazy-docs; amends
  20261226-widened-living-feature-specs-and-three-state-goal-delegation-surfaces-v51 and
  20261228-a-way-binds-only-where-the-person-keeps-it
