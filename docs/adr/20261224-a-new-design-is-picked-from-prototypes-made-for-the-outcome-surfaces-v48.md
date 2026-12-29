# ADR: A new design is picked from prototypes made for the outcome (surfaces v48)

## Status
Accepted; amended by 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals: splits the prototype-building paragraph (`PROTOTYPE_PICK`) out of `write-goal` so `figure-out`, `define`, and `design` share it while `write-goal` carries downstream-agent prototype delegation; amended by 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out: retires `write-goal` into `/define --goal`, moves `PROTOTYPE_PICK` into `define/references/MANIFEST.md` (with `figure-out/SKILL.md` and `design/SKILL.md`), and keeps downstream prototype delegation in `define/references/GOAL.md` with caller-agnostic respect in `figure-out/SKILL.md`; amended by 20261228-define-states-what-fails-a-contract-and-the-rest-loads-when-needed: in `define` the prototype pick stands in `references/PROTOTYPES.md`, read once a design is open; amended by 20261229-design-and-its-reviews-state-what-fails-them-and-the-rest-loads-when-needed: in `design` the shared outcome interview stands in `references/OUTCOME.md` and the pick among prototypes in `references/PROTOTYPES.md`, word for word, each read before the first draft or question it governs

## Area
define / figure-out

## Decided by
The user, for the rule: first get to the bottom of what the work should achieve, "for us and for" the
people who use it; then "I should be presented with two, three optimal prototypes based on the
outcomes", by default. There are "many ways to get to the same goal", and which of the equally good
ones to have is a choice they keep, "based on my taste". Where a button goes is not something to ask
them.

An agent under the user's delegation for this change, with no review, for the rest: the wording, what
counts as a new design, what a run does with nobody there to pick, how a written goal carries the
step, and the release that takes the line to projects.

## Context
20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way answered a complaint about questions
on details: which layout, which mock-up, where a control goes. It took the choice of look and flow
from the person too, unless they asked to keep it. The agent settled it and named it as its own. Runs
often still made two or three versions, but as the agent's guesses: the person was asked what is wrong
with each, and never which one they want. The starter line for projects followed in
20261223-the-starter-design-line-decides-look-and-flow-in-the-open-surfaces-v47, with one draft.

The complaint was narrower than that. The questions came before anybody had settled what the page was
for, so the options were guesses and the person had nothing to judge them by. Once the outcome is
settled, options are a different thing: several designs reach it about equally well, no evidence
tells them apart, and what is left is taste, which is the person's.

## Decision
The text that `figure-out`, `define`, `design` and `write-goal` share gains one paragraph, **They pick
a new design from prototypes.**

- The outcome comes first, as before. It now names what the project behind the work gets from it, next
  to what the people it serves get.
- How something new or reworked looks and flows, such as a page, an app or a deck, then comes to the
  person by default as two or three prototypes, with no offer to accept first. Each is taken as far as
  it can go toward the whole outcome by a different idea, and one that another beats on every aim is
  not shown.
- The agent recommends one and says what each gains and gives up. The person picks, and owes no reason.
- What sits inside a prototype, such as where a button goes, stays the agent's, and is never a question.
- There are none for a part added to or changed within a design that stands, for a one-off page made
  to explain something to them, or where the person left the look to the agent or has settled it.
- With nobody there to pick, no prototype is made: the run goes on with the one it would recommend and
  says so first, unless the person or a rule keeps the pick. A hill-climb shows none either, unless the
  requester asks to choose, since its measure picks between versions
  (20261106-a-climb-runs-without-a-person-choosing-by-default).

`define` makes the prototypes before the Manifest, and its gates hold the design to the one picked. A
goal from `write-goal` has the working agent show them. The interview on its own plays the look back
as the person's to pick. The prototype round after a UX audit offers two or three as well, for a
change that reworks a whole layout, flow or look. `ticket-up` draws the same line: findings leave a
design decision open for a person only where the change reworks a layout, a flow or the look as a whole.

The starter design line is **Show rendered options for look and flow.** again, with this wording, and
ships as surfaces v48. This repository takes both lines, design and product, into its own principles.

## Alternatives Considered
- **Keep the agent's choice, and let a person who wants to pick say so**: fewer drafts to make — Not
  chosen: the person has to know that they can ask, and a pick by taste is lost without a word.
- **Bring back the earlier text**, which sent any choice of placement or flow to the person as options
  — Not chosen: that is where the questions about details came from.
- **Show variants before the outcome is settled**, to draw it out — Not chosen as the default: they get
  polished toward the wrong thing. It stays for a person who was asked and cannot say it.
- **Hold an unattended run until somebody picks** — Not chosen: work stops for a choice between good
  answers. A project that wants the wait says so in a rule, and the run follows it.

## Consequences

### Positive
- The person decides what is theirs, by looking, among answers that already serve the goal.
- Questions about details stay out, because the prototypes settle them.

### Negative
- A new design costs two or three drafts each time, also where one would have done.
- A goal for a new design has a stop in it: the working agent waits for the pick when somebody is there.
- Whether an idea is really as good as the others is the agent's judgment. A weak third prototype is
  possible.

## Enforced by
partly — `tests/test_shared_blocks.py` holds the paragraph (`PROTOTYPE_PICK`) the same in
`figure-out/SKILL.md`, `define/references/MANIFEST.md`, and `design/SKILL.md` (while `define/references/GOAL.md` keeps downstream-agent prototype
delegation), `tests/test_drafts_are_unverified.py` holds that the picked one is the direction, and
`tests/test_principles_skills.py::test_v48_look_and_flow_starter_line_and_upgrade_are_pinned` holds the
starter line and its upgrade guide. The scenarios of *Evaluation design (a new design is picked from
prototypes)* in `verification/recipes/figure-out.md` exercise it. Whether the prototypes are equally
good stays judgment.

## Source
- Session: the user's correction of https://github.com/doodledood/manifest-dev/pull/569
- Amends 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way: the person picks a new design
  from prototypes. The rest of that rule stands
- Supersedes 20261223-the-starter-design-line-decides-look-and-flow-in-the-open-surfaces-v47
- Amends 20261223-an-audit-settles-the-aim-first-and-holds-its-fixes-to-it: its prototype round shows
  two or three to pick from
- Amends 20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core:
  a core change comes back as prototypes the person picks from
- Amends 20260924-figure-out-settles-the-artifacts-person-and-opens-visual-directions-with-variants:
  with the outcome settled, variants are the prototypes the person picks from
- Amends 20260924-design-starts-from-the-person-and-their-moment: the person picks a new design from
  prototypes
- Amends 20261205-ticketing-findings-keeps-a-persons-decision-open-on-a-question-ticket-of-its-own: only
  a rework of a whole layout, flow or look is left open for a person
- Amends 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42: the default side of
  one design line
- Related: 20261102-experience-choices-go-to-the-user-as-options-or-variants stays superseded. Its
  choice of looks by looking is back for a whole design, and not for a single placement
- Related: 20261031-autonomous-figure-out-shows-a-draft-to-an-owner-it-can-reach
- Related: 20261106-a-climb-runs-without-a-person-choosing-by-default holds as written
