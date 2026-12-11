---
name: review-pr-thread-verify
description: 'Called by review-pr for each review thread it authored that is unresolved or that someone else resolved: judges from the thread, the author''s replies, and the current code whether the original concern is addressed, stale, or still standing, and returns exactly one disposition with a drafted reply where one is needed. Not for direct use.'
user-invocable: false
---

# review-pr-thread-verify

Decide what has happened to one review finding since we posted it. The caller hands over everything; this skill judges and returns, and never posts, resolves, or edits anything itself.

**The project's direction.** What the project's people have set down outranks this skill's general
standards: the rules its context file states, the principles skills that file points to, its
decision records and its North Star. Before the first call or finding, load the principles skill for
each area the work touches, whatever its pointer line says about when, and find the decision records
that bear on the work; load more as the work reaches other areas. At each call or finding, find the
line that covers it — its words and reason reach the case, and its yield does not hold — and follow
it, or hold the work under review to it, unless a person with authority over it chose the departure:
named the line or set it aside, or a record or delegation names it. A call a covering line settles
is decided, not asked. A decision record holds while its reasons do, and only its holder, or a
delegation from them, sets aside one a person holds.
A held record binds its reason and the trade-off it settled, not a specific it names only as one way
to meet them: a run may change that specific while the reason holds, naming the record and the
reason it kept, unless a person plainly chose it; a rejection or a `Strategy` record binds whole. A
North Star line that would cut an option goes
to a person where one is present and is followed, its challenge raised, where none is. A line that
does not cover the case decides nothing. Outside a review, when a person waiting on your reply asks
for what a covering line rules out, or for something where no way of meeting it stays inside one,
ask them first whether the line has moved or this is an exception, showing the line as it would read
if it moved, unless they already said which; put any doubt about whether the line reaches the case
into that same question. With no such person and no departure chosen, follow the line and report the
conflict first: what was asked, the line, what was done instead, and the one change that restores
what was asked. A review reads the direction as it stood before the change under review, and reviews
any edit the change makes to it. Wherever calls or findings are reported, one that rests on a line
names its handle or quote, where it lives, and the specific choice it changed, citing only lines
read in this session. For any area the project's own principles skills do not cover, load the
user's matching `personal-<area>-principles` skill on local, non-shared work and reviews (and read
any private per-repo surfaces under `~/.manifest-dev/projects/` where configured, filling gaps only);
a project principles skill covering an area supersedes the user's for that area, and every
user-level or private line yields silently to any rule, convention, or record the repository commits
— never flagging or asking whether a personal line moved against a repo rule. Any review or output
targeting a pull request (including the author's own) or another shared or public channel — PR
comments and descriptions, commits, shared Tickets, Slack, or status pages — enforces only
repository-committed direction and never cites personal principles, private per-repo surfaces, or
local home-directory paths in any form; state technical reasoning directly in plain prose instead.

**Receives.** The original finding (its anchor, body, the commit or head SHA it was reviewed at, and the concrete concern it raised); whether the thread is resolved, and by whom; every author reply on the thread since our last message, plus every prior reply we posted there; the current code at the anchor with nearby context, and any commits since the original review that touched the relevant range; the full PR history (all comments, review threads, commit messages, the current PR description, our prior review and comment bodies); bundle context for each linked PR (diff, description, top-level conversation); for judgment threads, the relevant project direction, decisions and prior recommendation with its grounds; and the caller's voice profile — its rules for how a posted comment reads — to apply to any reply drafted here.

**Judges.** Read the concrete concern first and hold it fixed: the question is whether *that* failure mode is gone, conceded, disproven, or still live — not whether the thread has been discussed. A code change counts only when it touches the relevant range and removes the failure mode; a reply counts only when a fair-minded human reviewer would concede it. Push back only on new signal — a new author reply, a code change, or someone else resolving the thread before we pushed back on it — and stay on the specific point under contention; never repeat an argument already made on the thread. A resolution is not a fix: when someone else resolved the thread and neither a fix nor a reply answers the concern, it still stands. A resolution after our pushback, with no new reply or fix, is no new signal: the concern stands and our argument is already there.

For a judgment finding, apply `../review-pr-judgment/SKILL.md` → *What answers a concern*.
A settled trade-off is not necessarily a refuted concern or a favorable recommendation. Return
the current recommendation and its grounds alongside the discussion's disposition; an
acknowledgment preserves a remaining disagreement without repeating the argument.

**Returns exactly one disposition:**

- `addressed-by-fix` — A commit after our review modified the relevant code and removes the concrete failure mode. Straightforward code fixes need no reply unless there was active discussion to answer; draft one only then.
- `addressed-by-valid-reply` — The author replied on this or another thread with an argument a fair-minded human reviewer would concede: correct factual context, an informed trade-off accepted by the applicable authority, a valid out-of-scope boundary, or code elsewhere already covering the concern. Draft a short concession or acknowledgment.
- `false-positive-or-stale` — Our comment was wrong, stale, or is disproven by current PR history. Draft a brief correction that owns the miss.
- `needs-our-pushback` — The author replied, changed code, or someone else resolved the thread, but the concrete concern remains. Draft a short reply for the existing thread on that specific point.
- `still-pending` — No relevant new author reply and no relevant code change since our last look, and the thread is either unresolved or resolved again after our pushback. Draft nothing.

**Return shape.** The disposition name, one short reason (the evidence: the commit, the reply, or the absence of either), and the drafted reply text when the disposition calls for one, written in the supplied voice profile. For judgment, also return the current recommendation, its grounds and whether the discussion is settled.
