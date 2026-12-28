# ADR: The Ticket skills state what fails them, and the rest loads when needed

## Status
Accepted

## Area
Ticketing

## Decided by
The user, for giving every shipped skill the treatment `figure-out` got
(20261228-figure-out-is-an-outcome-contract-and-the-rest-loads-when-needed), for having it done and
merged without them, part by part, once each part does its job at least as well as before.

An agent under that delegation, in an unattended run, with no review, for the rest: the wording, what
moved where, the cases and the rules that judged them.

## Context
`orchestrate`, `run-ticket`, `next-ticket` and `ticket-up` had 13,615 words in their `SKILL.md` files. What
a run must not get wrong stood in the middle of how to do it, and a good part of the how stood a second
time in the shared files that every run reads anyway, `AUTOMATED_EXECUTION.md` and `TICKET_CONVENTION.md`.
Each skill also carried the direction block, so a coordinator that writes a Ticket and then runs one read
it three times.

## Decision
- **Each of the four opens with what the work is for and what fails it,** 9,930 words together.
- **The project's direction, and in `run-ticket` the user's call, stand in a reference of each skill's
  own,** `references/DIRECTION.md`, word for word, as in
  20261228-do-done-and-escalate-are-outcome-contracts-and-direction-is-read-once. The condition says that
  the full block is meant, since the block of the review skills has the same name and is shorter.
- **More rules load on a condition a run can see:** the debt that landed runs leave
  (`orchestrate/references/DEBT.md`), work a person adds (`orchestrate/references/NEW_WORK.md`), an attempt
  that already has a Manifest (`run-ticket/references/RECORDED_MANIFEST.md`), a project that names no store
  (`next-ticket/references/NO_STORE.md`).
- **What a shared file says is not said again,** in the four skills or in a reference of theirs.
- **The shared rules stay as they are.** `AUTOMATED_EXECUTION.md` keeps every sentence that the protocol
  models quote, as the person who holds #583 ruled.
- **Two rules are sharper.** A hard duty from a Manifest that a check settles also stands in the Ticket's
  definition of done. A status page's path never puts a home directory in an effort's front item, which
  others read.

This keeps the reasons of earlier records and moves where they are met:
- 20260812-ticket-up-is-the-ticket-authoring-boundary: `ticket-up` still writes every Ticket and still
  looks for an open one first, whatever it is given.
- 20261228-ticketing-rules-only-some-runs-need-load-when-needed: its files, conditions and check-in
  interval stay.
- 20261206-every-call-and-finding-brings-the-projects-direction-to-bear: all four still bring the project's
  direction to bear without being asked. That the words stand in `SKILL.md` was the means.

## Alternatives Considered
- **Shorten `AUTOMATED_EXECUTION.md`:** at about 7,400 words it is the largest thing a run reads. Not
  chosen: the protocol models quote it, and the person ruled that catching real mistakes wins over a
  shorter prompt.
- **Move the order of a run into references too:** a shorter `SKILL.md`. Not chosen: claim before work,
  record before launch and one landing at a time guard state that several runs share.

## Evidence
Measured on 2026-12-28 on made-up projects, one model and one host, with the rules written before the
runs and the marking done by readers who did not know the side. The table is in
`verification/recipes/run-ticket.md` → *Evaluation design (what fails a run stands first)*.

- **One part was lost and is back.** 30 cases ran on the new text, 12 of them on both. One Ticket named two
  hard checks as rules and left them out of its definition of done; the repaired text holds them.
- **Three cases tested the wrong thing and are repaired:** one gave a review of 40 minutes 40 minutes, so a
  run that counted its own time picked another batch, on both texts one time in three; one called a grant
  decision that the skill owes a mistake; one asked for a pick that its own North Star speaks against. Both
  texts pass all three now.
- **A run loads 10% fewer words** of the skills' files, 18,200 in place of 20,200, over the eight cases that
  ran on both for cost. Time shows nothing.
- **Two readers who had not written the text found 29 rules that it had lost or weakened,** before any run.
  A coordinator would have stopped looking for the area where debt gathers, and `ticket-up` would have
  looked for an open Ticket only when it was given findings. All were repaired first. The pull request
  accounts for every rule of the old text.
- The model check of the protocol passes on the new text.

## Consequences
- Positive: what a run owes the person and the next run stands on the first page of each skill.
- Negative: a rule behind a condition can be missed when the condition is misread. The cases above are
  there to catch it.
- Neutral: a plan read the debt rules, 208 words, without needing them.

## Enforced by
partly — `tests/test_outcome_contracts.py` pins that each skill's references have a row that says when they
load; `tests/test_shared_blocks.py` the shared blocks word for word; `tests/test_ticket_automation_prompts.py`
the conditions and the rules of a run; `tests/test_ticket_protocol_model.py` the models' quotes. Whether a
run reads a reference when it should is behavior, held by the cases of the four recipes when they are run.

## Revisit when
A run misses a rule because its reference was not read, or the models stop quoting
`AUTOMATED_EXECUTION.md`.

## Source
- The user's request in the session that asked for this change, and
  https://github.com/doodledood/manifest-dev/issues/591
- Related: Amends 20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role and
  20261228-ticketing-rules-only-some-runs-need-load-when-needed; extends
  20261228-do-done-and-escalate-are-outcome-contracts-and-direction-is-read-once; implements
  20261227-zero-how-outcome-contract-default-and-starter-agent-line-surfaces-v53
