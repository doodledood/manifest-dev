# ADR: The person owns the outcome, and the agent owns the way

## Status
Accepted; amended by 20261223-before-a-fix-a-run-writes-down-the-design-in-which-the-fault-cannot-happen: from the second fault of a kind on, the design that prevents it is the fix, and not only every place its cause sits; amended by 20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48: once the outcome is settled, the person picks a new or reworked design from two or three prototypes; what sits inside one stays the agent's; amended by 20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes: adds a companion shared block (`*What a page or feature is for outlives the work*`) across `figure-out`, `define` and `design` so settled user-facing page and feature goals persist in one lasting home and govern later additions, reworks and removals; amended by 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out: retires `write-goal` into `/define --goal` (so `OUTCOME_AND_WAY` lives in `figure-out`, `define`, and `design`) and sharpens outcome-space elicitation and stay-quiet restraint on clear requests; amended by 20261228-a-way-binds-only-where-the-person-keeps-it: one test tells a way from an outcome also when it reads like a feeling or a result; what only the skill brought in binds nobody; a way that much rests on is named once and marked when kept; and a question about a cause is dug into before anything is asked; narrowed by 20261229-the-agent-works-out-what-a-thing-is-for-and-digs-for-what-would-turn-it-down: the list of what a person owns gives way to what they want and what would make them turn the result down, and what a thing is for is the agent's to work out

## Area
define / figure-out

## Decided by
The user, for these rulings:

- Questions "should focus less on the how", and the agent "just need to be steered towards a good
  rather than fed stuff".
- This is the root of the faults that earlier changes patched one at a time, so one rule replaces the
  patches, and it covers design, architecture, investigations and bugs too.
- A concrete thing a person names may fight what they want. It counts only as far as they would
  reject the result over it.
- The skills draw out what a person has not said, and what they know only when they see it. A
  prototype is built from the goals those questions brought out, or it is polished toward the wrong
  thing.
- A line somebody would reject the work over can rest on a wrong belief, theirs or the agent's, and
  that belief is checked.
- A fault is fixed for its class.

An agent under the user's delegation for this change, with no review, for the rest: the wording, the
list of what a person owns, where each skill carries the rule, and what stays unchanged.

## Context
Two changes on one day, and the first version of this one the day after, each met the same kind of
fault and added a paragraph for the case at hand.
https://github.com/doodledood/manifest-dev/pull/565 stopped `write-goal` and `define` from locking in
a feature that a person had only floated. https://github.com/doodledood/manifest-dev/pull/566 stopped
them from building a list of faults without settling the quality behind it. A first version of this
change stopped them from asking a person to choose a look, and needed three more exceptions within a
day: for means that cost money, for a look that a project rule keeps for somebody, and for which
feature reaches an aim.

Each paragraph drew the same line again, between what is the person's to say and what is the agent's
to settle, for one kind of case. Nothing stated the line itself. `figure-out` drew it with the test of
two careful people: a choice went to the person when two careful people could differ over it and it
mattered to them. That test finds what is debatable. It does not say whose the choice is, and most
choices of look, structure and method are debatable.

People feel the cost on both sides. In one redesign session a person was asked which of four mock-ups
showed what visitors should leave with, and leaned hesitantly on one. They said the agent is the
better designer. In another, asked to choose between layouts, a person answered that they are not a
designer and that the questions should be about outcomes. An audit has the same gap: when nothing asks
what a page is for, it can make the page easier to use and worse at its job.

## Decision
One text, word for word the same in `figure-out`, `define`, `design` and `write-goal`:

- **The person owns the outcome**: what should come of the work and what would make them reject it.
  The text lists what that covers. Spending, taking something away from people and acts that cannot
  be undone need their yes. So does each choice that they or a rule keep for a person.
- **Each point is stated so that finished work could be seen to fail it.** That holds for structures
  too: a second payment provider is added without touching checkout.
- **A want needs no defence, and a belief beneath it is a claim to check**, whoever holds it. The line
  stands until the person changes it.
- **Anything concrete is a guess at what gets there, whoever names it.** The agent settles what the
  person did not ask for, and names the debatable choices, so that a word changes any. What the person
  asked for stays until they let it go. Where it works against what they want, the agent says so once.
- **Faults are rejections already made.** Each is fixed at its cause, wherever else that cause sits.
- **The agent draws out the unsaid part in order**: first what the person knows and has not said, as
  guesses to correct and real situations; then what they know only when they see it, with something
  rough made from those answers; then what nobody can know yet, which is called a bet. Once the goal
  is settled, or the person was asked and cannot say it, it starts at the rough thing, with what is
  still open in it as named guesses.
- **With nothing open, it raises nothing and goes on.**

The interview of `define`, `write-goal` and `figure-out`'s interview alone keeps its own short text:
when to start, going in rounds, the last question, and when it is over. Each skill adds only what
differs there. `figure-out` asks early, before the long investigation. An investigation's outcome is
what somebody can decide with the answer, how sure is sure enough and what must not be touched. While harm is going on, stopping it is the outcome.
`define` and `write-goal` leave the way open for the agent that does the work. `do` and the review
skills hold no interview.

The test of two careful people keeps its other job: it decides what a report opens with. It no longer
decides what is asked.

The rule replaces, and this change deletes:

- in `figure-out`: sending a choice of look or flow to the person as options, finding the problem
  behind a solution, pressing the need of a costly requirement, and the choice between fixing one
  instance and fixing the class;
- in `define` and `write-goal`: the list of what an outcome needs, the paragraph on faults found, and
  the paragraph on requested features, designs, methods and testing routines;
- in `design`: showing two or three variants for the requester to choose from.

## Alternatives Considered
- **Keep the paragraphs and add the next one**: smallest change — Not chosen: each new case had needed
  a sentence of its own, and the sentences had begun to pull against each other.
- **State the rule once, in a file the skills point to**: least text — Not chosen: a shipped skill
  stands alone, and the project already keeps a rule that several skills apply word for word the same
  in each (20261012-unattended-runs-flag-the-users-calls-by-disagreement-not-confidence).
- **Let the test of two careful people decide what is asked, with looks left out**: keeps one test —
  Not chosen: it is an exception for one kind of choice, and structure, method and scope need it next.
- **Treat what the person asked for as only a suggestion**: more freedom for the agent — Not chosen: it
  brings back a requested feature that is dropped without a word.

## Consequences

### Positive
- Questions go to what only the person can answer, whatever the work is.
- A new kind of case is read against one line instead of waiting for a paragraph.
- One text, the same in four skills, holds what `define` and `write-goal` kept as separate case
  paragraphs. Their own interview text is about as long as before.

### Negative
- The rule does not hold every time. In most runs of one case, `write-goal` still asked the person one
  thing about the method or the tone. The two wordings written to stop that each cost another behavior.
  The counts are in the `figure-out` recipe.
- `figure-out` and `design` are longer, because they had no such rule. Every session that loads them
  pays for it.
- A person with firm taste who does not say so meets the agent's pick before their own.
- An agent can still take a concrete wish for a guess. It stays as asked until the person lets go, so
  this costs a question, not the wish.

## Enforced by
partly — `tests/test_shared_blocks.py` holds the rule (`OUTCOME_AND_WAY`) the same in `figure-out`, `define`, and `design`, `OUTCOME_INTERVIEW`
in `figure-out/SKILL.md` and `define/SKILL.md`, and the sentence on what the careful-people test decides. The scenarios of
*Evaluation design (the outcome from the person, the way from the agent)* in
`verification/recipes/figure-out.md` exercise the rule in the three skills (including `/define --goal`), with the interview
scenarios of the `define-goal` and `define` recipes, and eval cases `99`, `110`, `111`, `112` and
`115`. Whether a question is about the outcome or the way stays judgment.

## Source
- Session: an unattended run on https://github.com/doodledood/manifest-dev/issues/568
- Related: 20261223-the-interview-alone-is-reached-through-figure-out
- Related: 20261223-an-audit-settles-the-aim-first-and-holds-its-fixes-to-it
- Related: 20261223-the-starter-design-line-decides-look-and-flow-in-the-open-surfaces-v47 brings the
  line that setup offers to projects in step
- Supersedes 20261102-experience-choices-go-to-the-user-as-options-or-variants: neither `figure-out`
  nor `design` sends a choice of look or flow to the person, unless they or a rule keep it for one. Its
  reason stands: the choice is neither silent nor asked in the abstract
- Related: amends 20261222-write-goal-and-define-interview-until-the-outcome-is-precise and
  20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds: their lists and case
  paragraphs give way to the rule, and what they had a person asked about looks, flow and examples to
  copy is the agent's. The rounds, the last question, and that silence releases nothing stand
- Related: amends 20261116-figure-out-presses-on-need-by-what-rests-on-it: the press on a costly
  requirement is part of the rule, and so holds in all four skills
- Related: amends 20260714-figure-out-roots-crux-tree-above-solution-shaped-topics: what a named
  solution is for is part of the outcome the rule draws out, so it has no line of its own
- Related: narrows 20260714-figure-out-classifies-constraints-before-they-prune: a preference is not a
  constraint in disguise. A want needs no defence, and a belief beneath it is checked
- Related: narrows 20261012-unattended-runs-flag-the-users-calls-by-disagreement-not-confidence: its
  test decides what a report opens with, and not what a person is asked
- Related: amends 20260924-figure-out-settles-the-artifacts-person-and-opens-visual-directions-with-variants
  and 20260924-design-starts-from-the-person-and-their-moment: variants test different guesses, and the
  person says what is wrong with each instead of choosing one
