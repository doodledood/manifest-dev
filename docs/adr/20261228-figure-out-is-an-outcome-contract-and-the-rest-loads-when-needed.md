# ADR: figure-out is an outcome contract, and the rest loads when it is needed

## Status
Accepted; amended by 20261228-do-done-and-escalate-are-outcome-contracts-and-direction-has-one-home: `references/DIRECTION.md` moved to `ticket-up/references/DIRECTION.md`, where other skills read it too

## Area
figure-out

## Decided by
The user, for checking whether `figure-out` is outcome-based as the prompt rules ask, for finding out
whether that is why it is bloated, for having it slimmed if so, and for merging once it does the job at
least as well. They want to be sure that the skill still does what it is for.

An agent under that delegation, in an unattended run, with no review, for the rest: the wording, what
moved where, each condition for loading, the cases and the rules that judged them.

## Context
`figure-out/SKILL.md` had 1,465 words on 2026-09-14 and 7,159 on 2026-12-28. Two things made it grow:

- **Rules after incidents.** Each fault left a rule on how to go about it. Few faults were taken back
  to a bar that the read had failed.
- **Other concerns' rules.** The interview, prototypes, drafts, saved specs, the project's direction
  and the user's calls each stood in the text that every session loads. A person who asked why
  something broke got about 15,000 words of the skill's files read first. The largest parts were about
  a project's documents and about making something.

20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53 asks for a prompt that
gives the goal, what fails it, the hard limits and the shared formats.
20260703-progressive-disclosure-triggers-live-in-loading-layer asks for the condition in the loading
text and the rest behind it. `figure-out` followed neither.

## Decision
- **`SKILL.md` says what the skill is for and what fails it.** The goal is a read the person can act on,
  with what is true ahead of pleasing them. Seven bars say when a read or a turn fails. After them come
  how a session opens, how to talk to a person, the limits, the look before the read, and what loads
  when. It has 2,730 words.
- **Rules that only some sessions need load when their condition holds.** `references/OUTCOME.md` holds
  those for something to make, change or choose; `references/READ.md` what a read shows when it implies
  a change, the fix for a cause among them; `references/DIRECTION.md` those for what a project or the
  person has set down, and for a run with nobody there. The blocks they share with other skills moved
  word for word. `WITH_DOCS.md` and `AUTHORITY.md` load by a condition too. `autonomous.md` keeps only
  what differs with nobody there.
- **The line that keeps private things out of what others can read stays in `SKILL.md`,** since a
  session can write in public before any reference is loaded.
- **What people ruled stays.** One look by a fresh reader where a mistake is costly or a project
  principle bears, and what it says of each assumption; the history of the repository on work in it; the
  question tool; plain English; prototypes; drafts nobody verifies; the before and after; the user's
  calls; the interview with its closing question. The pull request that made this change accounts for
  every rule of the old text, line by line.

This moves parts of earlier records and keeps their reasons:
- 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out put the shared
  interview into `figure-out`. It is still there, in a reference.
- 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals and
  20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role had every carrier hold the
  direction block in its `SKILL.md`. `figure-out` holds it in a reference of its own.
- 20261227-simplify-figure-out-to-root-outcomes-unified-cold-check-and-lazy-docs loaded `WITH_DOCS.md`
  in every project session, and the text read `AUTHORITY.md` in every session.
- 20260611-figure-out-spine-owns-epistemics-mode-refs-thin kept every rule of an investigation in
  `SKILL.md`. Those for what is true are still there; those for making something are not.

## Alternatives Considered
- **Leave it**: no risk of losing a rule. Not chosen: every session pays for all of it, and every later
  rule has one more place to clash with.
- **Shorten the sentences and keep the shape**: safest edit. Not chosen: it was done on 2026-12-27,
  from 6,893 words to 6,773, and a day later the text stood at 7,159. The shape is what makes it grow.
- **Move only the shared blocks out**: most of the words saved, with the rest untouched. Not chosen: what
  stayed would still be a list of ways to work instead of what makes a read good.
- **Drop the skill**: on the two hardest investigations, runs without any skill came within two points
  of it. Not chosen: those cases ask only for a cause. What a person gets from it in the other cases,
  such as a principle brought to bear or a costly part questioned, is not there without it.

## Evidence
Measured on 2026-12-28 on made-up projects, one model and one host, with every rule written before the
runs it judges. The tables and the misses are in `verification/recipes/figure-out.md` → *Evaluation
design (an outcome contract)*.

- **Nothing is lost that the old text passes.** 46 cases ran on the new text, and the old text ran the
  ones that missed. In eight, the old text misses the same part. Two were lost on the way, and the text was
  worded again for both.
- **Finding causes.** On two hard investigations, marked blind, the new text gets 24.5 of 26 parts, the
  old one 23.5, and runs without any skill 23.
- **What a person gets.** Blind readers ranked a reply of the new text first in six of eleven cases and
  one of the old text in five. That is level.
- **What it costs.** A question about a cause reads 4,228 words of the skill's files, before 15,100. A
  request to make something in a project with direction reads 9,200 to 14,800, before 12,900 to 17,800.
  An unattended design saves little.
- **Drafts of this change dropped rulings.** An account of every old rule, blind rankings, a reader who
  had not written the text and the paired runs each found some. Shortening a skill by outcome is not
  safe on the author's own reading.

## Consequences
- Positive: a question about a cause in a project with nothing written down loads about a third of what
  it did, and about half where there is direction to follow. The bars a read must meet stand on one page.
- Positive: a new rule has two places to go, a bar the read can fail or a reference with a condition.
  A test holds the second.
- Negative: a rule behind a condition can be missed when the condition is misread. The cases for
  records, principles, setups and drafts are there to catch it.
- Negative: a session that makes something in a project with direction still loads most of the files.
- Neutral: `define`, `design` and other skills carry the same shared blocks in full. This record says
  nothing about them.

## Enforced by
partly — `tests/test_figure_out_contract.py` keeps the shared blocks out of `SKILL.md`, holds a
condition for every reference it loads and pins what the skill is for;
`tests/test_shared_blocks.py` pins the moved blocks word for word;
`tests/test_principles_skills.py::test_figure_out_has_a_read_checked_once_and_waives_no_principle` pins
the look before the read. Whether a run reads a reference when it should is behavior, held by the
scenarios of `verification/recipes/figure-out.md` when they are run.

## Revisit when
A run misses a rule because its reference was not read, or `SKILL.md` passes 3,000 words.

## Source
- The user's request in the session that asked for this change
- Related: Amends 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out,
  20261225-role-scoped-direction-blocks-and-disclosed-saved-goals,
  20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role,
  20261227-simplify-figure-out-to-root-outcomes-unified-cold-check-and-lazy-docs and
  20260611-figure-out-spine-owns-epistemics-mode-refs-thin; implements
  20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53 and
  20260703-progressive-disclosure-triggers-live-in-loading-layer
