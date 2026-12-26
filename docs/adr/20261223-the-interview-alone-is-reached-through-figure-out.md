# ADR: The interview can be had alone, and it is reached through figure-out

## Status
Accepted; amended by 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out: `OUTCOME_INTERVIEW` moves from `figure-out/references/INTERVIEW.md` into `figure-out/SKILL.md` beside `define/SKILL.md`, while `INTERVIEW.md` keeps the interview-only overrides and `write-goal` is retired into `/define --goal`

## Area
figure-out

## Decided by
The user, for wanting the questions without a goal at the end. An agent under the user's delegation
for this change, with no review, for where the interview lives and what it ends on.

## Context
`write-goal` and `define` interview a person until the outcome is precise
(20261222-write-goal-and-define-interview-until-the-outcome-is-precise), and each then ends in its
own product, a goal or a Manifest. A person who wanted only the questions had to take one of those
with them. Asked only to interview, figure-out did it its own way: in one run on the skills before
this change (`claude-opus-5-6`, a made-up cinema page) it asked which tone the page should have, and
ended in a report on its findings.

## Decision
- When being interviewed is the whole request, figure-out runs the interview `write-goal` and
  `define` share and stops there. Its description names that use.
- The text lives in a reference, `figure-out/references/INTERVIEW.md`, whose row in `SKILL.md` loads
  it for that request, so other sessions do not carry it.
- The interview ends on a few plain lines that say what the person wants. A draft, a plan or a goal
  can start from them, and `define` and `write-goal` ask again for nothing they settle.

## Alternatives Considered
- **A skill of its own for the interview**: easy to find by name — Not chosen: a new ability is
  reached through the core skills or as an optional extra
  (20261013-new-capabilities-live-inside-the-four-workflow-entry-points), and figure-out already
  starts from a person who cannot yet state what they want.
- **Put the interview alone in `write-goal`**, which already runs one — Not chosen: that skill ends
  in a goal, and it ships in a plugin many projects do not install.
- **Have figure-out point at the text in another skill**: no third copy — Not chosen: a shipped skill
  stands alone, and the pointer breaks where the other skill is not installed.

## Consequences

### Positive
- A person can settle what they want before choosing what to make from it.

### Negative
- A third file carries the shared interview text.
- Someone who looks for an interview skill by name does not find one.

## Enforced by
partly — `tests/test_shared_blocks.py` holds the interview text (`OUTCOME_INTERVIEW`) the same in `figure-out/SKILL.md` and `define/SKILL.md` while `figure-out/references/INTERVIEW.md` defers to `figure-out/SKILL.md`. The
`interview-only` and `from-play-back` scenarios in the `figure-out`, `define` and `define-goal`
recipes exercise the rest, and whether a request is for the interview alone stays judgment.

## Source
- Session: an unattended run on https://github.com/doodledood/manifest-dev/issues/568
- Related: 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way
- Related: 20261013-new-capabilities-live-inside-the-four-workflow-entry-points
