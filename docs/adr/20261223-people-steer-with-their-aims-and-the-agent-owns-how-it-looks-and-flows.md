# ADR: People steer with their aims, and the agent owns how the result looks and flows

## Status
Accepted

## Area
define / figure-out

## Decided by
The user, for the direction, in their words: questions "should focus less on the how", the agent
"just need to be steered towards a good rather than fed stuff". An agent under the user's delegation
for this change, with no review, for the three points it read from those words, and for the rest:

- The person steers: they give their aims, which aim wins, their limits, what they would reject,
  their approvals and the facts only they know. The agent decides the rest, how the result looks and
  flows included, and says which choices are its own.
- Taste is settled by a draft the person reacts to, not by asking them to describe or pick a look.
- Aims come early: before the long investigation, not after it.
- The rest: which lines change, the cases in which a choice of look still goes to the person, and
  that asking whether they already have an example is a question of fact.

## Context
Two earlier decisions sent choices about look and flow to the person.
20261102-experience-choices-go-to-the-user-as-options-or-variants had figure-out put them as concrete
options, because such a choice had cost a correction each time it was "decided silently inside a
proposal, or asked in the abstract". 20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds
gave `write-goal` and `define` a list of what an outcome needs, with a point on what the person
would hold the result beside, and had them ask in finished results the person can picture.

In one redesign session, `write-goal` asked ten questions about aims and limits, and all ten were
settled at once. Three more were about the how: which of four mock-ups showed what people should leave
with, what real thing to hold the result beside, and whether to add a feature later. The person was
unsure on two and leaned hesitantly on one, and said that the agent is the better designer. The
working assumption since then is that the agent knows more about look and flow than most people it
works for, so a person who is asked to design ends up feeding it guesses. In the same session
figure-out gathered evidence for 13 minutes and asked nothing, until the person stopped it.

A second session with the same person, on another project, repeated the first part. Asked to choose
between layouts, they answered "not sure" and "focus on OUTCOMES and GOALS im not a designer". They
could answer questions about a real situation, about two good aims that compete, and about what went
wrong for somebody who stopped using the thing. Asked what felt off in a draft, they named things
they would reject that no question had reached.

Runs on a made-up cinema page repeated it on the skills before this change, one run each
(`claude-opus-5-6`). `write-goal` asked what the person would hold the page beside, and how it should
help bring a friend. `define` asked what real thing the page should feel as good as. figure-out,
asked only to interview, asked which tone the page should have. The person was played from a sheet
that answers every such question with "you'd know that better than me", so these runs show what gets
asked, not how people answer.

## Decision
- **What a question may be about.** The person is asked about aims, which aim wins, limits, what
  would make them reject the result, approvals and facts only they hold. They are never made to
  choose or describe a look, a layout, a flow, a tone of design or an example to copy, also when the
  choice is put as finished results. The same holds for the means by which the result reaches an
  aim, such as which feature gets people there: an earlier wording left that out, and a run on it
  asked which means the person preferred. A means that costs money, changes what people pay, takes
  away something they have or cannot be undone stays the person's to decide.
- **Ask about the aim beneath.** Where the person would reject the finished work over such a choice,
  the question is about the aim it serves, put as a real situation: which of two good things gives
  way, or, picturing somebody who gave up on it, what went wrong.
- **The agent decides those in the open.** It settles them from the aims, names each as its own, and
  one word from the person changes it. The reason of the 2026-11-02 record stands: the choice is
  neither silent nor asked in the abstract. What changes is who makes it.
- **A draft settles taste.** Where only the person's taste can decide, the agent offers a rough
  draft, with variants that differ on that choice, and asks what feels off or is missing in it, and
  which one they choose only where the choice is theirs. Each thing they name is an aim or a limit
  to keep.
- **The person can still have it.** The choice is theirs when they ask to choose, when they named the
  look themselves, when a project rule gives it to them, or when the agent's pick would cross
  something they asked for or ruled. A look they asked for stays until they release it. A choice that
  a project rule gives to somebody else stays with that person.
- **An example they have is a fact.** The interview asks whether they already have a recording, a
  photo or an example to hold the result beside. With none, the agent picks one.
- **Aims before the investigation.** Asked to make, change or improve something, figure-out looks
  briefly at what exists and what is written about its aims, and asks about those still open before
  the long investigation and before reporting findings of its own.

Unchanged: the interview starts without being asked for, goes in rounds and ends on the question of
what would still be wrong. A clear request gets no question. Spending, publishing, an act that
cannot be undone and two of the person's rulings that cannot both be kept still go to the person.
Unattended runs ask nothing, and decide and flag as before.

## Alternatives Considered
- **Keep the options and add "or leave it to me"**: smallest change — Not chosen: the person still
  has to read and weigh a design question before handing it back.
- **Decide the look and say nothing**: fewest words — Not chosen: a person who would have picked
  otherwise finds out from the finished work, which is the fault the 2026-11-02 record answered.

## Consequences

### Positive
- Questions go to what only the person can answer.
- What the person sees first about look and flow is a choice they can change with a word, or a draft.

### Negative
- A person with firm taste who does not say so meets the agent's pick before their own.
- Agents tend to miss which calls are the person's, so a look can still be settled that they would
  have wanted to choose. Naming it as the agent's own is what limits the cost.

## Enforced by
partly — `tests/test_shared_blocks.py` holds the interview text the same in all three places, and
`tests/test_figure_out_coverage.py` keeps rows for the changed lines. The `rough-improvement`,
`interview-only`, `from-play-back`, `theirs-to-decide`, `look-they-asked-for`,
`interview-choose-the-look` and `look-a-rule-gives-away` scenarios in the `figure-out`, `define` and
`write-goal` recipes, and eval case `99`, exercise it. Whether a given question is about an aim or
about the look stays judgment.

## Source
- Session: an unattended run on https://github.com/doodledood/manifest-dev/issues/568, which carries
  the user's words and an agent's reading of them
- Related: 20261223-the-interview-alone-is-reached-through-figure-out
- Related: 20261223-the-starter-design-line-decides-look-and-flow-in-the-open-surfaces-v47 brings
  the line setup offers to projects in step
- Related: narrows 20261102-experience-choices-go-to-the-user-as-options-or-variants: figure-out
  decides these choices and names them, or offers a draft, in place of sending each to the user as
  options; its draft variants and the design skill's stand
- Related: narrows 20260924-figure-out-settles-the-artifacts-person-and-opens-visual-directions-with-variants:
  a choice about where things live or how the person moves through it is figure-out's to make and
  name; its variants stand
- Related: amends 20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds: the list
  of what an outcome needs leaves look, flow and the choice of example to the agent
- Related: amends 20261222-write-goal-and-define-interview-until-the-outcome-is-precise: the
  play-back names look and flow as the agent's to choose
