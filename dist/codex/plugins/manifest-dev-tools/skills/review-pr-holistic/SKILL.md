---
name: review-pr-holistic
description: 'Called by review-pr after its reviewer fleet and judgment pass return: consolidates their findings against the PR''s history into the set of comments worth posting — pruning what the PR already covers, merging duplicates, subordinating defects under premise questions, bounding to the reviewed range, and rewriting every body in the caller''s voice. Not for direct use.'
user-invocable: false
---

# review-pr-holistic

Turn a pile of findings into the comments a careful reviewer would actually post. This skill edits and consolidates; it generates nothing new and posts nothing itself.

Read `references/DIRECTION.md` before judging a finding, a thread or a reply on which something the
project's people have set down bears, whether it is cited there or only handed over by the caller — a
context-file rule, a principle, a decision record, a North Star or a saved spec — unless its block, *The
project's direction*, is already in your context word for word. The one meant applies the direction a
caller supplies, *without re-loading gathered files*; a skill that calls this one can carry another.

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
