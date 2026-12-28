# ADR: do, done and escalate are outcome contracts, and the project's direction has one home

## Status
Accepted

## Area
define / do

## Decided by
The user, for giving every shipped skill the treatment `figure-out` got
(20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed), for having it done and
merged without them, part by part, once each part does its job at least as well as before.

An agent under that delegation, in an unattended run, with no review, for the rest: the wording, what
moved where, the shared file, the cases and the rules that judged them.

## Context
`do/SKILL.md` had 5,539 words. A run that `auto` drives through `figure-out`, `define`, `do` and `done`
read the same two blocks four times: what a project has set down binds, and what is the user's call.
Each skill carried its own copy, since a shipped skill was meant to stand alone.

That reason has weakened. Every skill of this plugin that carries the blocks already opens by reading a
file of `ticket-up`, `references/AUTHORITY.md`, so none of them runs without its neighbours. What still
holds is that `manifest-dev-tools` is a plugin of its own and cannot count on this one's files.

## Decision
- **`do/SKILL.md` says what a run is for and what fails it,** in 3,509 words: what the Manifest binds,
  what fails a run, how a judgment gate is settled, what a run fixes on the way, the limits on GitHub,
  and how a run ends. `done` goes from 1,029 to 546 words and `escalate` from 986 to 525.
- **What only some runs need loads on its condition:** `references/AMENDMENTS.md` when the Manifest has
  to change, `references/SAVED_GOAL.md` when a page or feature gets or changes its saved purpose,
  resuming in `references/LOG.md`.
- **The direction block and the user's call have one home,** `ticket-up/references/DIRECTION.md`, beside
  `AUTHORITY.md`. A skill reads it unless its text is in the context already, so a session that passes
  through several skills reads it once. A summary of it does not count.
- **What must hold before any reference could load stays in `SKILL.md`:** the goal block word for word,
  every limit on GitHub, and keeping private things out of what others can read.
- **A judgment gate looks again only at what changed; a deterministic one runs again in full, once its
  evidence no longer applies.** Before, two sentences pulled apart: one said that it re-runs in full,
  the other that work whose support still holds is kept. Runs followed the second, on both texts.

This keeps the reasons of earlier records and moves where they are met:
- 20261206-every-call-and-finding-brings-the-projects-direction-to-bear: every skill that makes calls,
  `done` among them, brings the project's direction to bear without being asked. It still does. That
  each skill holds the text itself was the means.
- 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals and
  20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role: the three states of a
  saved goal, and what may not reach others, are word for word as they were. `done` and `escalate` take
  the block that `do` uses instead of the one for helpers, since they run in the same session.
- 20261227-single-contract-manifests-and-thin-do: the Manifest stays the one contract.

## Alternatives Considered
- **Keep a copy in each skill:** each can be read alone. Not chosen: it was about a fifth of `do` and
  half of `done` and `escalate`, paid again at every step of one session.
- **Shorten the blocks:** less to read everywhere. Not chosen: a tighter form saved 5 to 9%, and each
  sentence holds a ruling.
- **Let `do` carry the text and the others count on it:** no new file. Not chosen: a skill called alone
  would run without it.

## Evidence
Measured on 2026-12-28 on made-up projects, one model and one host, with the rules written before the
runs and the marking done by readers who did not know the side. The table is in
`verification/recipes/do.md` → *Evaluation design (do, done and escalate as outcome contracts)*.

- **Nothing is lost.** 17 cases ran on both texts. The two texts miss the same parts of the same two
  cases, and both misses were faults of the case or of a rule that contradicted itself. One part was
  unsure on the new text and ran twice more a side: it holds there both times.
- **What it saves is modest:** 13,100 words of the skills' files per run in place of 14,300, and 4%
  fewer tokens. Most of what a run reads is the review skill and the references, which this does not touch.
- **Time shows nothing.** The new text took 10% less in total and more in 11 of the 17 cases, at one run
  a side on a busy machine.
- **The first draft had lost or weakened 13 rules** that its author did not see. A reader who had not
  written it found them by holding the old text beside the new one.

## Consequences
- Positive: what a run owes stands on a few pages, and a rule about direction is changed in one place.
- Negative: a rule behind a condition can be missed when the condition is misread. The cases above are
  there to catch it.
- Negative: `ticket-up` is now needed by every skill that reads direction. It already was, for authority.
- Neutral: the skills not named here keep their copies until they get the same treatment.

## Enforced by
partly — `tests/test_shared_blocks.py` pins the blocks in the shared file word for word and that each
skill named here loads it; `tests/test_goal_contract_blocks.py` pins the goal block. Whether a run reads
a reference when it should is behavior, held by the scenarios of `verification/recipes/do.md` when they
are run.

## Revisit when
A run misses a rule because its reference was not read, or `do/SKILL.md` passes 4,000 words.

## Source
- The user's request in the session that asked for this change, and
  https://github.com/doodledood/manifest-dev/issues/591
- Related: Amends 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals,
  20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role and
  20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed; implements
  20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53
