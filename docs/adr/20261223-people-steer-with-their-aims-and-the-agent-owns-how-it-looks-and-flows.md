# ADR: People steer with their aims, and the agent owns how the result looks and flows

## Status
Accepted

## Area
define / figure-out

## Decided by
The user, for the direction, in their words: questions "should focus less on the how", the agent
"just need to be steered towards a good rather than fed stuff", and the questions are wanted
without a goal at the end. An agent under the user's delegation for this change, with no review,
for the four points it read from those words, and for the rest:

- The person steers: they give their aims, which aim wins, their limits, what they would reject,
  their approvals and the facts only they know. The agent decides the rest, how the result looks and
  flows included, and says which choices are its own.
- Taste is settled by a draft the person reacts to, not by asking them to describe or pick a look.
- Aims come early: before the long investigation, not after it.
- The interview can be had alone, with no goal or Manifest at the end of it.
- The rest: which lines change, where the interview on its own lives, the cases in which a choice of
  look still goes to the person, and that asking whether they already have an example is a question
  of fact.

## Context
Two earlier decisions sent choices about look and flow to the person.
20261102-experience-choices-go-to-the-user-as-options-or-variants had figure-out put them as concrete
options, because such a choice had cost a correction each time it was "decided silently inside a
proposal, or asked in the abstract". 20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds
gave `write-goal` and `define` a list of what an outcome needs, with a point on what the person
would hold the result beside, and had them ask in finished results the person can picture.

In one redesign session, `write-goal` asked ten questions about aims and limits, and all ten were
settled at once. Three were about the how: which of four mock-ups showed what people should leave
with, what real thing to hold the result beside, and whether to add a feature later. The person was
unsure on two and leaned hesitantly on one, and said that the agent is the better designer. The
working assumption since then is that the agent knows more about look and flow than most people it
works for, so a person who is asked to design ends up feeding it guesses. In the same session
figure-out gathered evidence for 13 minutes before it asked about any aim, and the questions could be
had only with a goal attached.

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
  choice is put as finished results.
- **The agent decides those in the open.** It settles them from the aims, names each as its own, and
  one word from the person changes it. The reason of the 2026-11-02 record stands: the choice is
  neither silent nor asked in the abstract. What changes is who makes it.
- **A draft settles taste.** Where only the person's taste can decide, the agent offers a rough
  draft, with variants that differ on that choice.
- **The person can still have it.** The choice is theirs when they ask to choose, when they named the
  look themselves, when a project rule gives it to them, or when the agent's pick would cross
  something they asked for or ruled. A look they asked for stays until they release it.
- **An example they have is a fact.** The interview asks whether they already have a recording, a
  photo or an example to hold the result beside. With none, the agent picks one.
- **Aims before the investigation.** Asked to make, change or improve something, figure-out looks
  briefly at what exists and what is written about its aims, and asks about those still open before
  the long investigation and before reporting findings of its own.
- **The interview alone is figure-out's.** Its description and a reference that loads only then
  (`references/INTERVIEW.md`) carry the interview text `write-goal` and `define` share. It ends on a
  few plain lines that a draft, a plan or a goal starts from.

Unchanged: the interview starts without being asked for, goes in rounds and ends on the question of
what would still be wrong. A clear request gets no question. Spending, publishing, an act that
cannot be undone and two of the person's rulings that cannot both be kept still go to the person.
Unattended runs ask nothing, and decide and flag as before.

## Alternatives Considered
- **Keep the options and add "or leave it to me"**: smallest change — Not chosen: the person still
  has to read and weigh a design question before handing it back.
- **Decide the look and say nothing**: fewest words — Not chosen: a person who would have picked
  otherwise finds out from the finished work, which is the fault the 2026-11-02 record answered.
- **A skill of its own for the interview**: easy to find by name — Not chosen: a new ability is
  reached through the core skills or as an optional extra
  (20261013-new-capabilities-live-inside-the-four-workflow-entry-points), and figure-out already
  starts from a person who cannot yet state what they want.
- **Put the interview alone in `write-goal`**, which already runs one — Not chosen: that skill ends
  in a goal, and it ships in a plugin many projects do not install.

## Consequences

### Positive
- Questions go to what only the person can answer, and an answer of "you'd know better" stops being
  the usual one.
- What the person sees first about look and flow is a choice they can change with a word, or a draft.

### Negative
- A person with firm taste who does not say so meets the agent's pick before their own.
- Agents tend to miss which calls are the person's, so a look can still be settled that they would
  have wanted to choose. Naming it as the agent's own is what limits the cost.
- A third file carries the shared interview text.

## Not decided here
- The design principle *Show rendered options for look and flow*, in this project and as the default
  in the starter set `setup-project` offers, still has the owner choose the overall look and flow
  from renders. It is a project rule that gives the choice to a person, so a project that holds it
  keeps that.

## Enforced by
partly — `tests/test_shared_blocks.py` holds the interview text the same in all three places, and
`tests/test_figure_out_coverage.py` keeps rows for the changed lines. The `rough-improvement`,
`interview-only`, `from-play-back`, `theirs-to-decide` and `look-they-asked-for` scenarios in the
`figure-out`, `define` and `write-goal` recipes, and eval case `99`, exercise it. Whether a given
question is about an aim or about the look stays judgment.

## Source
- Session: an unattended run on https://github.com/doodledood/manifest-dev/issues/568, which carries
  the rulings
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
