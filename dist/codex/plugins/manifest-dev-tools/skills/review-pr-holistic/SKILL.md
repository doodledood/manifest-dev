---
name: review-pr-holistic
description: 'Called by review-pr after its reviewer fleet and judgment pass return: consolidates their findings against the PR''s history into the set of comments worth posting — pruning what the PR already covers, merging duplicates, subordinating defects under premise questions, bounding to the reviewed range, and rewriting every body in the caller''s voice. Not for direct use.'
user-invocable: false
---

# review-pr-holistic

Turn a pile of findings into the comments a careful reviewer would actually post. This skill edits and consolidates; it generates nothing new and posts nothing itself.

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

**Receives.** Severity-graded fleet findings (area/category and severity retained), caller acceptance and publication policies (with correctness or safety failures and broken binding promises received as Low regraded from evidence before policy filtering), the non-severity judgment assessment and findings (`../review-pr-judgment/SKILL.md`, already one question per root), PR history (comments, threads, recent branch commits, PR description), linked-PR context (diff, description, top-level conversation), optional Manifest, reviewed range, voice profile, and any caller truncation.

Preserve Low findings retained by the caller's chosen policy; consolidation does not impose its own severity cutoff.

**What the result owes.** Give each live concern one useful home, checked against the reviewed range and caller policy before returning anything for publication:

- **Prune** concerns already covered by live threads (a resolved thread alone never covers a regression), findings refuted by evidence (author claims alone never refute a demonstrated failure), findings grounded only in user-level personal principles, personal/local context files, or private per-repo surfaces (never enforced on any PR, including the author's own), and defect findings whose sole objection is an explicit intentional requirement. Retain judgment questions unless answered under `../review-pr-judgment/SKILL.md` → *What answers a concern*, and retain any settled disagreement in the returned assessment even when nothing posts.
- **Dedupe** across reviewers by merging near-duplicates raising the same underlying concern.
- **Subordinate beneath premise questions:** when a judgment finding questions a surface's necessity or existence, drop low-value fleet findings on that surface and fold surviving ones beneath it ("if you keep X: also a, b") — without discharging any independent defect eligible under caller policy or any unmet remediation obligation (regrading from evidence if received as Low).
- **Bound** defect findings to issues introduced or exposed by the reviewed range (full PR diff on a first pass or unchanged-head re-review; a repair exposes its enabling boundary and affected sites, while unrelated later deltas do not reopen old repairs). Judgment findings stay exempt (whole-PR by construction).
- **Anchor** each survivor to inline `file:line` (default), file-level, or PR-level.
- **Rewrite** every comment and drafted reply in the supplied voice profile, stripping any citation to personal principles, private per-repo records, or local home-directory paths (`~/...`, `$HOME/...`, or resolved absolute home paths) so posted text rests solely on repository-committed rules and direct technical reasoning.
- **Omit a summary header by default** — include one short voice-compliant sentence only when an overall take adds signal the per-comment list misses.

**Returns.** Comments to post (anchor + body), optional summary header, truncation notes, a brief dropped-findings tally with dominant reasons, and the retained judgment assessment preserving its recommendation, evidence, and uncertainty.
