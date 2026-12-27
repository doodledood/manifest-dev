---
name: review-pr-holistic
description: 'Called by review-pr after its reviewer fleet and judgment pass return: consolidates their findings against the PR''s history into the set of comments worth posting — pruning what the PR already covers, merging duplicates, subordinating defects under premise questions, bounding to the reviewed range, and rewriting every body in the caller''s voice. Not for direct use.'
user-invocable: false
---

# review-pr-holistic

Turn a pile of findings into the comments a careful reviewer would actually post. This skill edits and consolidates; it generates nothing new and posts nothing itself.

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
