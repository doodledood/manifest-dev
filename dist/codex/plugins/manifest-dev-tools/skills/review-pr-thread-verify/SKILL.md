---
name: review-pr-thread-verify
description: 'Called by review-pr for each review thread it authored that is unresolved or that someone else resolved: judges from the thread, the author''s replies, and the current code whether the original concern is addressed, stale, or still standing, and returns exactly one disposition with a drafted reply where one is needed. Not for direct use.'
user-invocable: false
---

# review-pr-thread-verify

Decide what has happened to one review finding since we posted it. The caller hands over everything; this skill judges and returns, and never posts, resolves, or edits anything itself.

Read `references/DIRECTION.md` before judging a thread on which something the project's people have set
down bears, whether it is cited there or only handed over by the caller — a context-file rule, a
principle, a decision record, a North Star or a saved spec — and for every judgment thread, unless its
block, *The project's direction*, is already in your context word for word. The one meant applies the
direction a caller supplies, *without re-loading gathered files*; a skill that calls this one can carry
another. A drafted reply names no personal principle, private surface or home-directory path.

**Receives.** The original finding (anchor, body, head SHA, concrete concern), whether the thread is resolved, and by whom, author replies since our last message and our prior replies, current code and touching commits, full PR history, linked-PR context, relevant project direction/prior recommendation for judgment threads, and the caller's voice profile for any drafted reply.

**Judges.** Hold the original concern fixed across new commits, anchors, and states (including recurrence after an earlier fix): decide whether *that* failure mode is gone, conceded, disproven, or still live. A code change counts only if it touches the range and removes the failure mode; a reply counts only if a fair-minded human reviewer would concede it. Push back only on new signal (a new author reply, code change, or someone else resolving before we pushed back) without repeating arguments already on the thread. A resolution is not a fix: if someone else resolved the thread with neither fix nor valid reply, the concern stands. A resolution after our pushback, with no new reply or fix, is no new signal: the concern stands and our argument is already there. For judgment findings, apply `../review-pr-judgment/SKILL.md` → *What answers a concern* and return the current recommendation, grounds, and whether discussion is settled (preserving remaining disagreement without repeating the argument).

**Returns exactly one disposition** (plus one short evidence-grounded reason, and a voice-compliant drafted reply only where needed):
- `addressed-by-fix` — A later commit removes the failure mode (draft a reply only if active discussion needs an answer).
- `addressed-by-valid-reply` — Author supplied a fair-minded concession basis (correct context, authorized trade-off, valid out-of-scope boundary, or coverage elsewhere); draft a short concession.
- `false-positive-or-stale` — Our comment was wrong, stale, or disproven by current PR history; draft a brief correction owning the miss.
- `needs-our-pushback` — New reply, code change, or third-party resolution left the concrete concern alive; draft a short focused pushback.
- `still-pending` — No relevant new author reply and no relevant code change since our last look (unresolved, or resolved again after our pushback); draft nothing.
