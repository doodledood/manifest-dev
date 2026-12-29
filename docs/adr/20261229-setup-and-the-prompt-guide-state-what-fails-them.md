# ADR: Project setup and the prompt guide state what fails them, and the other skills stay as they are

## Status
Accepted

## Area
Prompt architecture

## Decided by
The user, for giving every shipped skill the treatment `figure-out` got
(20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed), for having it done and
merged without them, part by part, once each part does its job at least as well as before.

An agent under that delegation, in an unattended run, with no review, for the rest: the wording, what
moved where, which skills stay as they are, the cases and the rules that judged them.

## Context
`setup-project` had 4,000 words in its `SKILL.md`, a third of them the steps of a first installation, which a
run for personal principles or for a repository that takes no files read as well. Which run it was stood in
sentences spread over the file. `prompt-engineering` had 2,980: the same rule on procedures stood in it four
times, its own contract came after the block on a project's direction, and what makes a prompt bad was
spread over seven sections.

## Decision
- **`setup-project` opens with what a setup is for and what fails it,** then says in one table which run
  this is. Its steps stand in `references/INSTALL.md`, read for an installation or an update of shared
  files. 2,230 words.
- **`prompt-engineering` opens with its contract of four parts and what fails a prompt.** Each rule stands
  once. The project's direction stands in `references/DIRECTION.md`, word for word, read before the first
  call on a prompt that belongs to a project, also when the prompt is only discussed. 1,911 words.
- **What a prompt run is fed still comes before its wording:** the first line of what fails a prompt points
  to that section, which stays in `SKILL.md`.
- **Eight more skills stay as they are.** `handoff`, `poll-slack`, `create-principles-skill`, `teach-me`,
  `hillclimb`, `auto`, `figure-out-team` and `eli5` have 498 words or fewer and already are a goal with bars,
  limits or a format, or a thin wrapper. `manifest-dev-help` supplies facts, and a goal with bars does not
  fit it.

With this, every shipped skill has either been rewritten or has a stated reason to stay.

## Alternatives Considered
- **Leave the steps of an installation in `SKILL.md`:** one file less to open in the usual run. Not chosen:
  three of the seven kinds of run never take them.
- **Split the references of `setup-project`,** which are most of what a run loads. Not chosen here: they are
  the text a project receives and the method for writing it, not how a run is told to work.

## Evidence
Measured on 2026-12-29 on made-up projects and prompts, one model and one host, with the rules written before
the runs and the marking done by readers who did not know the side. The table is in
`verification/recipes/setup-project.md` → *Evaluation design (what fails a setup and what fails a prompt stand
first)*.

- **Nothing is lost.** 27 cases ran on the new text, 12 of them on both. Three setups miss a part, and today's text
  misses the same part in each.
- **A setup loads about as many words as before:** 28,624 and 31,798 on a first installation, 36,652 and
  34,428 on an audit. The gain is in what stands first, not in the load.
- **Work on a prompt loads 12 to 36% fewer words of the skill's files.**
- **A reader who had not written the text found 20 rules that it had lost or weakened,** before any run. A
  team repository with conventions of its own would no longer have been asked whether it takes shared files,
  and a project without a North Star would not have been offered one. All that change what a run does were
  repaired first, and two new cases hold those two. The pull request accounts for every rule of the old text.

## Consequences
- Positive: which run a setup is, and what makes it worthless, can be read on the first page.
- Negative: a rule behind a condition can be missed when the condition is misread. The cases above are
  there to catch it.
- Neutral: `mechanics.md`, `system-prompts.md` and `review-prompt` still name the contract by its old name, *4-part zero-"how"*;
  its four numbered parts are what they point to.

## Enforced by
partly — `tests/test_outcome_contracts.py` pins that `SKILL.md` names every reference its skill ships, in
`prompt-engineering` each in a row that says when it loads. The conditions of `setup-project` stand in several
places and are not pinned; `tests/test_shared_blocks.py` the shared block word for word; `tests/test_setup_project_versions.py`
what a project receives. Whether a run reads a reference when it should is behavior, held by the cases of the
two recipes when they are run.

## Revisit when
A setup writes a file nobody accepted, or advice on a prompt cuts a line its project decided to keep, because
the reference was not read.

## Source
- The user's request in the session that asked for this change, and
  https://github.com/doodledood/manifest-dev/issues/591
- Related: Amends 20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role; amends
  20261227-step-back-from-bandaids-to-outcomes-and-deprescribe-review-writing; extends
  20261229-the-reviews-state-what-fails-them-and-the-rest-loads-when-needed; implements
  20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53
