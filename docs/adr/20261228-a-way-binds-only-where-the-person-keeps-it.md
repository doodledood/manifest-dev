# ADR: A way binds only where the person keeps it, also when it reads like an outcome

## Status
Accepted; amended by 20261229-the-agent-works-out-what-a-thing-is-for-and-digs-for-what-would-turn-it-down: whether a question is the person's is told by its height, too low or too high, and what fails a goal is a set of tests

## Area
define / figure-out

## Decided by
The user, for these rulings:

- A way worded as an outcome or a feeling (a "soft how") is only an idea, like a named solution.
- A way the person accepted gets done. The skills still try to move people off ways and toward
  freedom for the agent, given precise goals, and once the person pushes back, after hearing that the
  way ties the agent down, they listen.
- Prototypes stay, as a way to draw out a reaction.
- The result is wrong when it asks what the person cannot judge, lets goals turn vague, argues over
  small and clear requests, or leaves old ways stuck.
- Unattended investigations must not get worse at finding a cause.
- People start with `/figure-out` whatever they bring. It decides the next step.
- This ships although its held-out case is lost, and "keep" settles a costly requirement: they were
  shown both, with what each costs, before it was merged.

An agent under the user's delegation for this change, with no review, for the rest: the test that
tells the two apart, the wording, where each skill carries it, and the cases.

## Context
A person reworked a goal over several sessions and kept finding the same thing in it: lines that
read like results and still said how to get there. Each had come from the skills themselves, as an
option in a question about feelings that the person had picked. The goal then held them as hard
requirements, and every later version carried them on.

The shared text had three gaps that let this happen:
- It listed topics that belong to an outcome, among them what people feel, and kinds of concrete
  things that are guesses, such as a button's place. A way worded as a feeling matched the first
  list, so it passed.
- It banned question topics by name (page content, layout, styling, a model to copy). A question
  about how something should feel, with ways as its options, was on no list.
- What a person asked for stayed until they let it go, whoever had brought it in, and nothing told
  them that a line was a way. So nobody ever let one go.

Five earlier changes had each answered one kind of case with a topic, a list or a question
(20261222-write-goal-and-define-interview-until-the-outcome-is-precise,
20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds,
20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way,
20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48,
20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out).

## Decision
- **One test tells a way from an outcome.** The outcome is right when everything the person would
  love passes it and everything they would turn down fails it. A line that turns away very different
  finished work they would be glad of is a way, whatever it reads like. The opposite gap, work they
  would turn down that still passes, is closed by sharpening the outcome.
- **A way binds only where the person keeps it.** What only the skill brought in binds nobody, and
  picking it from offered options makes it theirs only once they know it for a way. What they plainly
  asked for gets done until they let it go.
- **It is named once.** Ways that much rests on with no reason, lines that could be a wish or a way,
  and ways in an earlier goal that the work would bind again go to the person together, once, with
  what each seems to be for, its cost, and the advice to leave it open. What they keep is marked as
  theirs, so no later run asks. What they let go leaves the saved text too.
- **Nothing is raised where asking already gets there**: where doing what they ask, as they ask it,
  gives them what should come of it at little more cost than that needs. Most small and clear
  requests are like that.
- **A question is theirs only when they can answer it** from what they want, know or have lived. This
  takes the place of the lists of banned topics.
- **`figure-out` opens by what the request is after.** A question about what is so, or why, is dug
  into and answered first. Something to make or change opens with the goal.
- **The review of a goal or a Manifest looks for it.** A way worded as a result that no source shows
  the person asking for or keeping is a requirement nobody set.

This changes two parts of earlier records:
- 20261116-figure-out-presses-on-need-by-what-rests-on-it gave a costly requirement a second question
  after a bare "keep", and holds the owner's rejection of *Never re-press after "keep"*. The ruling
  above, that the skills listen once the person pushes back, reverses that rejection: the person hears
  the cost once, and "keep" settles it. The user first gave the ruling without that record in front of
  them, and then agreed to the reversal when it was put to them. Putting the second question back is one sentence in the shared text and
  the graders of case `111`.
- 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way let everything a person asked for
  stand until they let it go, and had `figure-out` settle first what an answer is for, also for a
  question about a cause.

## Alternatives Considered
- **Ban soft hows by a list of phrases**: easy to check. Not chosen: it is the kind of list that let
  this through, and the next wording is on no list.
- **Treat every way as an idea unless the person says that it must stay**: most freedom for the agent.
  Not chosen: the user ruled that what a person accepted gets done, and it brings back a requested
  feature that is dropped without a word.
- **Ask about every way**: nothing slips through. Not chosen: it argues over small, clear requests.
- **Move investigations out of `figure-out`**, into a Manifest that `do` carries out: keeps one skill
  for goals alone. It was tried on four requests against `figure-out --autonomous` and was as good
  (*Evidence*). Not chosen: it took longer and nothing was wrong with what it would replace. It stays
  the first thing to try again if investigations get worse or the skill grows past one job.

## Evidence
Paired runs of 2026-12-27 and 28, one model, mostly one run a side, new cases marked by readers who
did not know the side. The full tables are in `verification/recipes/figure-out.md` → *Evaluation
design (a way worded as an outcome)*.

- **The fault is caught.** In three of the four cases with a way worded as a result, and in the one
  held out, today's text never named it as a way with the advice to leave it open. The new text did
  in every run. A line that a person had long stopped caring about left the saved goal once it was
  named.
- **The held-out case is lost.** On the text that ships, all three runs miss one part, the same one:
  they show rough versions of a week plan and ask which one the person wants, where the rule wants no
  question about the how. Their other parts pass. Today's text fails that part too, and two more. By
  the rule written before the runs, the change does not ship with this case lost unless the maintainer
  says so, and they did.
- **Small and clear requests stay quiet.** The clear, small and settled requests met no question
  about a way.
- **"Keep" is taken as an answer.** Today's text asked for the reason once more. On the new text the
  requirement stays whole, and questions ask only where it must work.
- **A costly requirement is still pressed too softly** in one case (`110`), as before.
- **One gain of today's text had to be won back.** The third wording held a design back until its
  questions were answered, in two runs of three. The fourth gives it beside them in three of three, as
  today's text does.
- **Investigations did not get worse.** On four requests the new text found all that today's text
  found.
- **Settling the outcome first and letting `define` and `do` dig** scored 26 of 27 points, against 25
  for `figure-out --autonomous` and 24 with no skill, in about half as much time again. One point is
  noise at one run each. The table is in the same section of the recipe, under *Where an
  investigation belongs*.

## Consequences
- Positive: a goal keeps its precision and leaves the way open, and an old way does not outlive the
  reason it was written for.
- Positive: a person hears once what a way costs, and their answer holds for later runs.
- Negative: a rough request can meet one more point to settle in the first round.
- Negative: whether a line is a way stays a judgment, so a run can still miss one.

## Enforced by
partly — `tests/test_shared_blocks.py` pins the shared text word for word in the skills that carry
it; the scenarios `way-in-disguise`, `way-in-disguise-ward` and `why-question` of
`verification/recipes/figure-out.md`, `saved-way-comes-back` and `saved-way-untouched` of
`verification/recipes/define-goal.md`, `way-in-disguise-unattended` of `verification/recipes/define.md`,
and the case `111-keep-on-a-costly-requirement` hold the behavior when they are run. The same
`define` recipe's `reading-room` and paired `pilot-search` cases check a new proposal, an inherited
test and a method the person explicitly keeps. Which line is a way stays judgment.

## Source
- The user's rulings in the session that asked for this change, and the session where the fault showed
- Related: Amends 20261116-figure-out-presses-on-need-by-what-rests-on-it,
  20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way and
  20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out; see also
  20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48
