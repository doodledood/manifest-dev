# ADR: Audits infer purpose and ask about rejection

## Status
Accepted

## Area
Design skills

## Decided by
The user, for which questions the three audits ask and when. An agent in an unattended run, with no review, for the wording and checks.

## Context
A booking step can slow people down and still help them show up. The project may record what
happened without saying what the page is for. Its owner can say whether fewer people in the
room would rule out a change without knowing which booking experience will fill the room.

## Decision
The UX, customer friction and customer anxiety audits work out any unstated purpose from the
project and the evidence. They show the inference, its grounds and its weakest point while the
person can still correct it. The brief keeps those separate from what the person actually says.

The single question round before the audit is for what only the person can settle, including
what they would reject and which aim gives way in a concrete conflict. With the answers on
record or nobody there to answer, the audit proceeds. Every proposed fix still has to serve
the aim.

## Alternatives Considered
- Asking the owner to pick or confirm a purpose would still make them judge how to get what
  they want.
- Waiting for the report to show an inference would make a correction cost the whole audit.

## Consequences
The owner can catch a wrong inference early. Even a well-supported inference can be wrong,
and silence gives it no extra authority.

## Enforced by
partly — `tests/test_shared_blocks.py` keeps the opening and the test of a fix identical across
the three skills. Their `ad-page` scenarios check the first exchange and the resulting audit.
Whether the agent recognized a real conflict stays a judgment.

## Source
- Session: https://github.com/doodledood/manifest-dev/issues/610
- Related: narrows 20261223-an-audit-settles-the-aim-first-and-holds-its-fixes-to-it
