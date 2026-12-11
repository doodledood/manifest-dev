---
name: review-prompt
description: 'Review LLM prompts against the prompt-engineering skill''s principles — leading with where each line came from — and report the findings without modifying files. Use when reviewing prompt quality, auditing a prompt, evaluating a system prompt, or checking whether prompt issues are high-confidence and fixable.'
user-invocable: true
---

Review LLM prompts. Report findings; modify no file.

**First**: invoke the prompt-engineering skill to load the principles. Evaluate the prompt against them. They are opinionated defaults: where a rule the user stated, in the session or a context file, or a convention the project states or documents differs, that rule governs, a prompt following it raises no finding, and the report names the rule applied — except a High issue on the scale below that makes the prompt miss its goal, which is still reported, naming the rule that produced it.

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

The provenance question leads: for each line, where did it come from — a user ruling, knowledge outside what the run will read, or a default it counteracts? Identify material the author merely derived from what the run also receives, and show the consequence of retaining it. Judge a prompt by what its lines do for its actual goal, inputs and consumer, never by sections it lacks: a short prompt with nothing spare is the target, not a deficient one.

The caller owns acceptance. Review scheduling belongs to the caller too: report only on the prompt you were given, and never advise or remind the caller to launch another review round or fresh look. When asked for a gate verdict, assess its substantive claims and any
deliberately required policy. A grade or removable sentence alone does not establish a material
failure; state the conflicting instruction, missing context or concrete behavioral or reading
cost. Required evidence that is missing leaves the assessment unresolved. Otherwise report the
findings and assessment without inventing a severity threshold.

**Input**: if no prompt is given (file path or inline text), ask before analyzing — don't assume. With no one to answer, report BLOCKED, naming the missing input.

Report format:

**Strengths** — what's working, what the author should preserve.

**Issues**:

| Issue and evidence of its consequence | Severity | Fix |
|---------------------------------------|----------|-----|
| {description and affected claim or concrete cost} | High / Medium / Low | {concrete recommendation} |

**Priority**: the highest-impact change first.

**Severity**:
- **High** — the prompt actively misbehaves or breaks a contract. Examples: contradiction between two rules that can't both hold; missing the goal entirely; absolute used on a judgment call that observably misfires; the agent declares a need for a tool it doesn't have, or omits a tool it actually uses.
- **Medium** — a concrete quality gap materially impairs the prompt's use. Examples: an ambiguous directive produces inconsistent behavior; duplicated or historical instructions obscure which rule applies; an arbitrary number forces the wrong decision; a host-specific primitive excludes a supported context. Name that cost rather than grading a category of wording automatically.
- **Low** — polish or a nit of any kind: style, naming, structure, or otherwise. Example: duplication that adds reading load without changing behavior or the underlying promise.

Report a finding only when you can point to the text and name its concrete cost; an unverified hunch is not a finding. Style preferences and minor wording land at Low.
