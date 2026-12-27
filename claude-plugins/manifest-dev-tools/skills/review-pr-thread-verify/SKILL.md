---
name: review-pr-thread-verify
description: 'Called by review-pr for each review thread it authored that is unresolved or that someone else resolved: judges from the thread, the author''s replies, and the current code whether the original concern is addressed, stale, or still standing, and returns exactly one disposition with a drafted reply where one is needed. Not for direct use.'
user-invocable: false
---

# review-pr-thread-verify

Decide what has happened to one review finding since we posted it. The caller hands over everything; this skill judges and returns, and never posts, resolves, or edits anything itself.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: apply the project direction the caller supplies (or that is already in context) —
context-file rules, principles skills, decision records, North Star, and saved page or feature
specs (`## Goal`, `## What must hold`, `## Non-goals`) — without re-loading files the caller
already gathered or starting an interactive ask-and-wait loop. A line covers a call or finding only
when its words and reason reach the case and its yield does not hold, unless a person with
authority over it chose the departure; a line that does not cover the case decides nothing. A
decision record holds while its reasons do, and only its holder, or a delegation from them, sets
aside one a person holds. A held record binds its reason and the trade-off it settled, not a
specific it names only as one way to meet them: a run may change that specific while the reason
holds, naming the record and the reason it kept, unless a person plainly chose it; a rejection or a
`Strategy` record binds whole. A North Star line informs rather than binds — surface a tension for
a person rather than treating it as a hard veto. Only a person's explicit yes to the exact text creates or ratifies an unmarked
person-confirmed `## Goal` (including dropping an `Unconfirmed` or `Agent-set` mark). A
person-confirmed `## Goal` changes only on a person's yes to its exact text (or retiring the page
or feature) or an explicit trusted delegation covering confirmed goals (any `## Goal` created or
revised without a person's explicit yes must carry `Agent-set (delegated: <source>)`); an
agent-set `## Goal` under named delegation binds against accidental
breaks until ratified and is surfaced first in reports and pull requests; an unconfirmed one stays
a non-covering guess; and `## What must hold` / `## Non-goals` bind against unchosen breaks or
silent weakening. Wherever calls, conflicts, or findings are reported, one that rests on a line names
its handle or quote, where it lives, and the specific choice it changed, citing only lines read in
this session. Any review or output targeting a pull request (including the author's own) or another
shared or public channel — PR comments and descriptions, commits, shared Tickets, Slack, or status
pages — enforces only repository-committed direction and never cites personal principles, private
per-repo surfaces, or local home-directory paths in any form; state technical reasoning directly in
plain prose instead.

**Receives.** The original finding (anchor, body, head SHA, concrete concern), whether the thread is resolved, and by whom, author replies since our last message and our prior replies, current code and touching commits, full PR history, linked-PR context, relevant project direction/prior recommendation for judgment threads, and the caller's voice profile for any drafted reply.

**Judges.** Hold the original concern fixed across new commits, anchors, and states (including recurrence after an earlier fix): decide whether *that* failure mode is gone, conceded, disproven, or still live. A code change counts only if it touches the range and removes the failure mode; a reply counts only if a fair-minded human reviewer would concede it. Push back only on new signal (a new author reply, code change, or someone else resolving before we pushed back) without repeating arguments already on the thread. A resolution is not a fix: if someone else resolved the thread with neither fix nor valid reply, the concern stands. A resolution after our pushback, with no new reply or fix, is no new signal: the concern stands and our argument is already there. For judgment findings, apply `../review-pr-judgment/SKILL.md` → *What answers a concern* and return the current recommendation, grounds, and whether discussion is settled (preserving remaining disagreement without repeating the argument).

**Returns exactly one disposition** (plus one short evidence-grounded reason, and a voice-compliant drafted reply only where needed):
- `addressed-by-fix` — A later commit removes the failure mode (draft a reply only if active discussion needs an answer).
- `addressed-by-valid-reply` — Author supplied a fair-minded concession basis (correct context, authorized trade-off, valid out-of-scope boundary, or coverage elsewhere); draft a short concession.
- `false-positive-or-stale` — Our comment was wrong, stale, or disproven by current PR history; draft a brief correction owning the miss.
- `needs-our-pushback` — New reply, code change, or third-party resolution left the concrete concern alive; draft a short focused pushback.
- `still-pending` — No relevant new author reply and no relevant code change since our last look (unresolved, or resolved again after our pushback); draft nothing.
