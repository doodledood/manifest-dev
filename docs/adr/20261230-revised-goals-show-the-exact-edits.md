# ADR: Revised goals show the exact edits

## Status
Accepted

## Area
Goal setting

## Decided by
The user, for being able to check a revision at a glance. An agent in an unattended run, with no review, for how the edits are shown.

## Context
In the Lantern exercise, a single change to a 3,876-character goal produced a draft with 14 sentences replaced. The two sentences the person wrote survived. To know that, the person would have to compare both versions. The list of obligations and a cold reading help the writer catch losses, but the person sees neither.

## Decision
Apply the update to the last goal the person saw. Keep the copyable goal first and show the edits that turn the preceding text into that exact goal, including any changes made after the cold reading. An edit needs the person's attention because it can change what the next agent does. A first draft or an unchanged goal needs no change list.

Count the proposed edit with the rest still in place. If it takes a wider rewrite to fit, give the person that option alongside the existing choices. This lets them decide whether to trade their wording for space.

## Alternatives Considered
- **Describe the intent of the edit.** A truthful summary of the requested change can still hide an unintended cut.
- **Show just a patch.** The person would have to assemble the goal before pasting it and could give the next agent an incomplete instruction.

## Consequences

### Positive
- A small amendment leaves a small set of words to check. The next agent still needs only one paste.

### Negative
- An extensive rewrite can take nearly as much space to explain as to show. The edits sit outside the character limit.

## Enforced by
partly — the `define-goal` recipe's `lantern` and `nightjar` scenarios compare the edits with successive goals. Whether a person can spot a changed commitment at a glance stays judgment.

## Source
- Session: [Goal revisions](https://github.com/doodledood/manifest-dev/issues/615)
- Related: 20261025-manifest-to-goal-lists-what-the-goal-owes-and-has-it-read-cold
