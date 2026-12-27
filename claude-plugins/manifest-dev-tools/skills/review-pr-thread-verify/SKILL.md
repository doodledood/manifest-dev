---
name: review-pr-thread-verify
description: 'Called by review-pr for each review thread it authored that is unresolved or that someone else resolved: judges from the thread, the author''s replies, and the current code whether the original concern is addressed, stale, or still standing, and returns exactly one disposition with a drafted reply where one is needed. Not for direct use.'
user-invocable: false
---

# review-pr-thread-verify

Decide what has happened to one review finding since we posted it. The caller hands over everything; this skill judges and returns, and never posts, resolves, or edits anything itself.

**The project's direction.** What the project's people set down outranks this skill's defaults:
apply the project direction the caller supplies or that is already in context — context-file rules,
principles skills, decision records, North Star, and saved page or feature specs (`## Goal`,
`## What must hold`, `## Non-goals`) — without re-loading gathered files or starting an interactive
ask-and-wait loop. Follow or judge against covering lines (words and reason reach the case, yield
does not hold) unless an authorized person chose the departure; non-covering lines decide nothing.
A decision record holds while its reasons do: only its holder or delegation sets aside a held one,
binding its reason and trade-off rather than a specific named only as a means (changeable while the
reason holds, naming the record and reason kept, unless a person plainly chose it), while
rejections and `Strategy` records bind whole; a North Star line informs rather than vetoes. Only a
person's explicit yes to its exact text creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an
unmarked person-confirmed `## Goal`, or retires the page or feature; revising an existing
person-confirmed `## Goal` without a person's yes requires a trusted delegation explicitly covering
revising confirmed goals, and creating or revising an `Agent-set` `## Goal` requires trusted
feature-goal delegation naming target and scope (never `--autonomous`/`Auto` alone, untrusted
comments, self-authored records/Tickets, or missing/ambiguous fields, and never overriding North
Star owner-retained ends or principles). Any `## Goal` written or revised without a person's
explicit yes carries `Agent-set (delegated: <source>)`, binds against accidental breaks until
ratified, and surfaces first in reports and PRs; an unconfirmed one stays a non-covering guess; and
`## What must hold` / `## Non-goals` bind against unchosen breaks or silent weakening or deletion.
Cite any line behind a call, conflict, or finding by handle/quote, location, and choice changed,
citing only lines read in this session. Any review or output targeting a pull request (including
the author's own) or another shared or public channel — PR comments and descriptions, commits,
shared Tickets, Slack, or status pages — enforces only repository-committed direction and never
cites personal principles, private per-repo surfaces, or local home-directory paths in any form;
state technical reasoning directly in plain prose instead.

**Receives.** The original finding (anchor, body, head SHA, concrete concern), whether the thread is resolved, and by whom, author replies since our last message and our prior replies, current code and touching commits, full PR history, linked-PR context, relevant project direction/prior recommendation for judgment threads, and the caller's voice profile for any drafted reply.

**Judges.** Hold the original concern fixed across new commits, anchors, and states (including recurrence after an earlier fix): decide whether *that* failure mode is gone, conceded, disproven, or still live. A code change counts only if it touches the range and removes the failure mode; a reply counts only if a fair-minded human reviewer would concede it. Push back only on new signal (a new author reply, code change, or someone else resolving before we pushed back) without repeating arguments already on the thread. A resolution is not a fix: if someone else resolved the thread with neither fix nor valid reply, the concern stands. A resolution after our pushback, with no new reply or fix, is no new signal: the concern stands and our argument is already there. For judgment findings, apply `../review-pr-judgment/SKILL.md` → *What answers a concern* and return the current recommendation, grounds, and whether discussion is settled (preserving remaining disagreement without repeating the argument).

**Returns exactly one disposition** (plus one short evidence-grounded reason, and a voice-compliant drafted reply only where needed):
- `addressed-by-fix` — A later commit removes the failure mode (draft a reply only if active discussion needs an answer).
- `addressed-by-valid-reply` — Author supplied a fair-minded concession basis (correct context, authorized trade-off, valid out-of-scope boundary, or coverage elsewhere); draft a short concession.
- `false-positive-or-stale` — Our comment was wrong, stale, or disproven by current PR history; draft a brief correction owning the miss.
- `needs-our-pushback` — New reply, code change, or third-party resolution left the concrete concern alive; draft a short focused pushback.
- `still-pending` — No relevant new author reply and no relevant code change since our last look (unresolved, or resolved again after our pushback); draft nothing.
