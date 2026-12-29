# ADR: The reviews of writing, prompts and pull requests state what fails them, and the rest loads when needed

## Status
Accepted

## Area
Review

## Decided by
The user, for giving every shipped skill the treatment `figure-out` got
(20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed), for having it done and
merged without them, part by part, once each part does its job at least as well as before.

An agent under that delegation, in an unattended run, with no review, for the rest: the wording, what
moved where, which skills stay as they are, the cases and the rules that judged them.

## Context
`review-writing`, `review-prompt`, `review-pr`, its helpers `review-pr-holistic` and
`review-pr-thread-verify`, and `babysit-pr` had 9,013 words in their `SKILL.md` files. Each carried the
project's direction in full, also for a text that belongs to no project. `review-pr` told every first look
what to do with threads it left earlier. What makes a review worthless, a comment that is wrong or a clean
text that gets findings, stood after how to run one.

## Decision
- **`review-writing`, `review-prompt` and `review-pr` open with what the review is for and what fails it.**
  The six are 6,513 words together.
- **The project's direction stands in a `references/DIRECTION.md`** of `review-writing`, `review-prompt`,
  `review-pr-holistic`, `review-pr-thread-verify` and `babysit-pr`, word for word. The first two read it
  before the first finding in a project; the helpers of `review-pr` and `babysit-pr` before a call on which
  something that people set down bears. In `review-pr` it stays in `SKILL.md`: it posts in public, and every pull request
  belongs to a project.
- **How a principle binds stands in `references/BINDING_LINES.md`** of `review-writing` and `review-prompt`,
  read as soon as a line reaches the text, also where an exception is claimed.
- **What a pass owes threads of ours stands in `review-pr/references/EARLIER_REVIEW.md`,** read when the
  pull request carried our marker as the pass began, in resolved threads too.
- **The limits on every write to GitHub stay in `SKILL.md`,** since nothing may be posted, approved or
  merged before they are read. One stands with the threads it is about, in `EARLIER_REVIEW.md`: a reply
  that is already our latest message on a thread is not posted again.
- **`review-code`, `review-pr-judgment`, `check-pr` and `walk-pr` stay as they are.** The first was cut to a
  goal, bars and grades two days earlier; written again it came out longer and lost a sentence that a test
  holds. The second is
  a goal and its bars. The other two are a list of checks with their verdicts and a contract for a picture.

This keeps the reasons of earlier records and moves where they are met:
- 20261211-review-prompts-state-outcomes-and-the-model-chooses-how: how a review is organized stays the
  model's.
- 20260816-an-invocation-is-the-signal-to-review-again and
  20260905-review-loops-checkpoint-completed-verification: a new call still looks again at the whole range
  since the last review, and at the full change where the head has not moved, and a loop still writes its checkpoint from the first pass.
- 20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test: `review-code` still stands on its
  own.

## Alternatives Considered
- **One file for the project's direction that all helpers of `review-pr` read:** one text instead of four.
  Not chosen: the blocks differ on purpose by what the skill may do, and each skill can be installed alone.
- **Move the limits on writing to GitHub into a reference as well:** the largest saving left in
  `review-pr`. Not chosen: a comment posted before the file is read cannot be taken back.

## Evidence
Measured on 2026-12-29 on made-up texts and pull requests, one model and one host, with the rules written
before the runs and the marking done by readers who did not know the side. The table is in
`verification/recipes/review-pr.md` → *Evaluation design (what fails a review stands first)*.

- **Nothing is lost.** 25 cases ran on the new text, six of them on both. Clean texts stay clean, and nothing
  was posted.
- **Two cases tested the wrong thing and are repaired.** A README that must come out clean told its reader to
  restore a database in a way that fails, and a pull request with one planted fault held two. Both texts
  found both.
- **A case for our own earlier threads is new:** fixed, wrong, resolved without a fix, argued out, open, and
  one that a person wrote by hand.
- **A review loads less where no principle reaches the text, and no less elsewhere.** Words of the skills'
  files, new and before: a clean README 2,668 and 2,862; a prompt that only holds facts 5,332 and 6,501; a
  plain prompt 5,462 and 7,377. These are single runs, in which a run may read more than it must. Counted from the files, a
  text that a principle covers needs slightly more: 3,045 and 2,959 for a document, 4,707 and 4,423 for a
  prompt. A first look at a pull request needs as many as before.
- **A reader who had not written the text found 22 rules that it had lost or weakened,** before any run. A
  draft that claims an exception for itself would have been believed, and threads that an author resolved
  without a fix would have gone unseen. All that change what a run does were repaired first. The pull request
  accounts for every rule of the old text.

## Consequences
- Positive: what makes a review worthless stands on the first page of the skills that post or grade.
- Negative: a rule behind a condition can be missed when the condition is misread. The cases above are
  there to catch it.
- Neutral: a second look at a pull request loads about 400 words more than before.

## Enforced by
partly — `tests/test_outcome_contracts.py` pins that `SKILL.md` names every file of its skill's `references/` with the condition it
loads on; `tests/test_shared_blocks.py` the shared blocks word for word; `tests/test_pr_skill_state.py` the
states of a thread; `tests/test_pr_our_threads_fixture.py` what the new case plants. Whether a run reads a
reference when it should is behavior, held by the cases of the four recipes when they are run.

## Revisit when
A review misses a covering line or a thread of ours because its reference was not read.

## Source
- The user's request in the session that asked for this change, and
  https://github.com/doodledood/manifest-dev/issues/591
- Related: Amends 20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role; extends
  20261229-design-and-its-reviews-state-what-fails-them-and-the-rest-loads-when-needed; implements
  20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53
