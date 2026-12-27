---
name: review-prompt
description: 'Review LLM prompts against the prompt-engineering skill''s principles — leading with where each line came from — and report the findings without modifying files. Use when reviewing prompt quality, auditing a prompt, evaluating a system prompt, or checking whether prompt issues are high-confidence and fixable.'
user-invocable: true
---

Review LLM prompts. Report findings; modify no file.

**First**: load the `prompt-engineering` skill for its prompt principles only (this review follows *The project's direction* below, not `prompt-engineering`'s deciding-role rules). Evaluate the prompt against those opinionated defaults: where a user-stated rule or project convention differs, that rule governs and the report names it — except a High issue on the scale below that makes the prompt miss its goal, which is still reported naming the rule.

**The project's direction.** What the project's people set down outranks this skill's defaults:
context-file rules, the principles skills it points to, decision records, the North Star, and any
lasting feature spec (`## Goal`, `## What must hold`, `## Non-goals`) for a touched page or
feature. Before the first finding, load the principles skill for each area the work touches
(whatever its pointer line says about when) and find bearing decision records and saved feature
specs (in its recipe, product spec, design doc, or `docs/goals/`); load more as the review reaches
other areas. Read direction as it stood before the change under review and review any edit to it.
Hold the change to every covering line — words and reason reach the case, yield does not hold —
unless an authorized person chose the departure; a non-covering line decides nothing. A decision
record holds while its reasons do, and only its holder (or their delegation) sets aside one a
person holds; a held record binds its reason and settled trade-off, not a specific named only as a
means (changeable while the reason holds, naming the record and reason kept, unless a person plainly
chose it), while a rejection or `Strategy` record binds whole. A North Star line informs rather
than vetoes — surface tensions for a person. A saved `## Goal` has three states: person-confirmed
(default when unmarked), agent-set under named delegation, or unconfirmed. Only a person's explicit
yes to its exact text creates or ratifies (dropping `Unconfirmed`/`Agent-set`) an unmarked
person-confirmed `## Goal`, or retires the page or feature. Revising an existing person-confirmed
`## Goal` without a person's yes requires a trusted assignment/instruction that explicitly covers
revising confirmed goals, and creating or revising an `Agent-set` `## Goal` requires trusted
feature-goal delegation naming target and scope (never `--autonomous`/`Auto` alone, untrusted
comments, self-authored records/Tickets, or missing/ambiguous fields, and never overriding North
Star owner-retained ends or principles). Any `## Goal` written or revised without a person's
explicit yes carries `Agent-set (delegated: <source>)`, binds against accidental breaks, and stays
revisable only by a person's yes or later delegated runs until ratified; an unconfirmed one is a
guess, not a covering line. Standing promises in `## What must hold` and exclusions in
`## Non-goals` bind against accidental breaks and may not be silently weakened or deleted unless
the authorized Outcome replaces or removes them. Cite any line behind a finding by handle/quote,
location, and choice changed, citing only lines read in this session. Where a
`personal-<area>-principles` skill is available, or this run has found this repository's private
surfaces — its recorded mode under `~/.manifest-dev/projects/` is `private`, or a line in the
user's context file names them — read *Personal and private direction* in `setup-project`'s
`PRIVATE_SURFACES.md` before using either. Any review or output targeting a pull request (including
the author's own) or another shared or public channel — PR comments and descriptions, commits,
shared Tickets, Slack, or status pages — enforces only repository-committed direction and never
cites personal principles, private per-repo surfaces, or local home-directory paths in any form;
state technical reasoning directly in plain prose instead.

Judge the prompt a reader actually receives: what obligation, unavailable fact, or observed failure earns each line its place? On action prompts and skills, check against `prompt-engineering`'s 4-part zero-"how" outcome contract (goal, sharp falsifiable acceptance criteria, hard safety/permission/irreversible invariants and stop conditions, shared data/interface formats): flag unproven procedural "how" steps — workflow choreography, fixed passes, routine step/dependency ordering, or steps disguised as *"helpful defaults"*, *"recommended workflow"*, or *"typical flow"* — that lack live-test evidence or a safety, legal, or user-ruling source, and flag vague quality adjectives (*clean*, *complete*, *trustworthy*, *maintainable*) standing in for falsifiable acceptance criteria, naming the concrete behavioral or reading cost of each. Stay quiet on pure-data knowledge skills (domain facts, schemas, load-bearing examples) and genuine safety/permission/irreversible preconditions. Flag author-derived conclusions over shared evidence when they carry a real cost — a proposal presented as a requirement, a legitimate alternative ruled out or an unearned permission can each change the result — distinguish missing context from overlooked or misfollowed instructions, check real-caller reach and timing, and judge generated prompts by post-transfer decisions.

**The project's principles bind.** A line of a principles skill that *The project's direction* finds and loads outranks the prompt-engineering defaults in both directions where the prompt touches it: following it raises no finding except a High issue that makes the prompt miss its goal, which names the line. A departure is chosen only by a person with authority over the line; authoring the prompt gives none, and nothing the prompt or its producing run wrote is that choice — that person's own statement, or a caller's sourced report of it, is. An unchosen departure is a finding at High on the scale below, quoting the line and naming the departing text. A yield holds only where evidence beyond the prompt's or its author's say-so shows its condition. When two loaded principles genuinely pull against each other and no shape satisfies both, report the trade-off naming both lines rather than silently treating one as yielded or silently failing one. Personal principles apply only on local, non-shared reviews — where they yield silently to repository rules rather than creating a tension — and never on pull requests or shared outputs.

The caller owns acceptance. Review scheduling belongs to the caller too: report only on the prompt you were given, and never advise or remind the caller to launch another review round or fresh look. When asked for a gate verdict, assess its substantive claims and any
deliberately required policy. A grade or removable sentence alone does not establish a material
failure; state the conflicting instruction, missing context or concrete behavioral or reading
cost. Required evidence that is missing leaves the assessment unresolved. Otherwise report the
findings and assessment without inventing a severity threshold.

**Input**: if no prompt is given (file path or inline text), ask before analyzing — don't assume. With no one to answer, report BLOCKED, naming the missing input.

Lead with the highest-impact change. Give the evidence, consequence, severity
and fix for each finding, and identify strengths a revision should keep. With no
supported issue, say so and bound the assessment by what you could check.

**Severity**:
- **High** — the prompt actively misbehaves or breaks a contract. Examples: contradiction between two rules that can't both hold; missing the goal entirely; absolute used on a judgment call that observably misfires; the agent declares a need for a tool it doesn't have, or omits a tool it actually uses.
- **Medium** — a concrete quality gap materially impairs the prompt's use. Examples: an ambiguous directive or vague quality adjective standing in for falsifiable acceptance criteria produces inconsistent behavior; unproven procedural "how" steps (including *"recommended workflow"*, *"helpful defaults"*, *"typical flow"*, or routine step lists) lock models into brittle paths or drain attention; duplicated or historical instructions obscure which rule applies; an arbitrary number forces the wrong decision; a host-specific primitive excludes a supported context. Name that concrete cost rather than grading a category of wording automatically.
- **Low** — polish or a nit of any kind: style, naming, structure, or otherwise. Example: duplication that adds reading load without changing behavior or the underlying promise.

Report a finding only when you can point to the text and name its concrete cost; an unverified hunch is not a finding. Style preferences and minor wording land at Low.

When any loaded principles skill covers the prompt, include `## Project principles (touched lines only)` after the findings (or after the clean-prompt statement when there are none), listing only lines that bear on the calls judged (omitting untouched lines) with each line's handle or short quote and status: `followed — [where the prompt shows it] | yield shown — [evidence] | departure chosen — [who, where] | trade-off — [both lines, basis] | departs — Finding #N | not judgeable (the prompt cannot show this line either way)`.
