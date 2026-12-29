# ADR: Design and its reviews state what fails them, and the rest loads when needed

## Status
Accepted

## Area
Design skills

## Decided by
The user, for giving every shipped skill the treatment `figure-out` got
(20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed), for having it done and
merged without them, part by part, once each part does its job at least as well as before.

An agent under that delegation, in an unattended run, with no review, for the rest: the wording, what
moved where, which skills stay as they are, the cases and the rules that judged them.

## Context
`design`, `review-design` and `audit-ux` had 9,740 words in their `SKILL.md` files. In `design` the rules
for drawing out an outcome, picking among prototypes and following a project's direction were three
fifths of the text, and a change of one label read all of them. What makes a design or a review wrong stood
between them.

## Decision
- **Each of the three opens with what the work is for and what fails it,** 6,651 words together.
- **In `design` the shared rules stand in references of its own,** word for word, each read on a condition a
  run can see: `references/OUTCOME.md` before it asks about the outcome or makes something while a point of
  it is open, `references/PROTOTYPES.md` once a person is there to pick a look that nobody has settled,
  `references/DIRECTION.md` before the first question or decision in a project.
- **In `review-design` the project's direction and how a principle or a saved spec binds stand in
  `references/DIRECTION.md` and `references/BINDING_LINES.md`,** read before the first finding where a
  project has them.
- **`audit-ux` states what fails an audit first, then how each part is accounted for.** The brief still travels whole to `figure-out`.
- **`audit-customer-anxiety`, `audit-customer-friction` and `audit-state-machines` stay as they are.** They
  already are a goal, bars, limits and a report form. About 260 words in each of the first two are two
  shared blocks that the user ruled every audit carries.

This keeps the reasons of earlier records and moves where they are met:
- 20261205-surfaces-are-judged-against-the-intended-experience-first and
  20261223-an-audit-settles-the-aim-first-and-holds-its-fixes-to-it: both reviews still judge against what
  people should come away with, and an audit still asks about the aim before it walks.
- 20261206-every-call-and-finding-brings-the-projects-direction-to-bear: all three still bring the project's
  direction to bear without being asked. That the words stand in `SKILL.md` was the means.
- 20261225-audit-ux-honors-explicit-prototype-requests-while-staying-draft-free-by-default: an audit still
  makes no draft unless somebody asks for one.

## Alternatives Considered
- **Leave the outcome rules in `design/SKILL.md`:** no condition can then be misread. Not chosen: a small
  change is the commonest request, and it reads 1,200 words fewer without them.
- **One file of shared blocks for all skills:** each text once. Not chosen: a skill can be installed without
  the others, as 20261228-do-done-and-escalate-are-outcome-contracts-and-direction-is-read-once says.

## Evidence
Measured on 2026-12-29 on made-up projects, one model and one host, with the rules written before the runs
and the marking done by readers who did not know the side. The table is in `verification/recipes/design.md`
→ *Evaluation design (design, design review and the UX audit as outcome contracts)*.

- **Nothing is lost.** 34 cases ran on the new text, ten of them on both.
- **One repair came out of the runs.** A playful design no longer told the person where its play is loud and
  where it is absent. `references/directions/playful.md` now asks for that to be said, with the limit of each
  trait, which the text before never named in that case either.
- **Three fixtures held faults nobody meant,** and are repaired. The console that must come out clean of a
  review showed why it refused a number, but off the screen in a low window. The review found it.
- **A small change loads 2,330 words of the skill's files in place of 3,552,** a review of a reading page
  7,039 in place of 9,469. A design from nothing loads about the same.
- **A reader who had not written the text found 23 rules that it had lost or weakened,** before any run. A
  request that listed three faults would have been patched in three places, and an audit of one page would
  have reported every journey that passes it by. All were repaired first. The pull request accounts for
  every rule of the old text.
- **A second reader, of the finished change, found what the first had not:** that spending and what cannot be
  undone wait for a yes stood only in a reference that a settled request does not load. A limit like that
  stands in `SKILL.md` in front of every condition.

## Consequences
- Positive: what a design or a review must not get wrong stands on the first page of each skill.
- Negative: a rule behind a condition can be missed when the condition is misread. The cases above are
  there to catch it.
- Neutral: a new design loads three references, so it saves nothing.

## Enforced by
partly — `tests/test_outcome_contracts.py` pins that each skill's references have a row that says when they
load, and the limit on spending in `design/SKILL.md`; `tests/test_shared_blocks.py` the shared blocks word for word; `tests/test_intended_experience.py`,
`tests/test_audits_find_causes.py` and `tests/test_audit_ux.py` what the reviews judge against. Whether a
run reads a reference when it should is behavior, held by the cases of the three recipes when they are run.

## Revisit when
A run misses a question, a prototype or a principle because its reference was not read.

## Source
- The user's request in the session that asked for this change, and
  https://github.com/doodledood/manifest-dev/issues/591
- Related: Amends 20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role,
  20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48,
  20261225-existing-surface-prototypes-include-today-and-toggleable-subtle-change-markers and
  20261225-role-scoped-direction-blocks-and-disclosed-saved-goals; extends
  20261228-do-done-and-escalate-are-outcome-contracts-and-direction-is-read-once; implements
  20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53
