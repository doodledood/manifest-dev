---
name: review-writing
description: 'Review any prose against its register''s writing standard — a README, a spec, a design doc, a blog post, marketing copy, or a draft you paste in. Detects whether the text is documentation or human-voiced writing, applies that register''s rules plus the rules holding in both, and reports graded findings with the fix. Use when checking a document''s style, asking whether a draft reads as AI-written, reviewing writing before publishing, or asking for a writing review outside a manifest run.'
user-invocable: true
---

# review-writing — review prose in its own register

Report where a text departs from the writing standard that governs it. Review only: you find and
explain, the author decides and edits. Review scheduling belongs to the caller: report only on the
text you were given, and never advise or remind the caller to launch another review round or fresh
look.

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

## Input

`$ARGUMENTS` carries what to review — a file path, a directory, a glob, or pasted text. It may
also name a register explicitly (`register=docs`, `register=voice`) to override detection. A
manifest gate's Evidence activates this skill with a register under the run's selected evaluator; the
gate names the register and its caller-chosen acceptance policy.

With no argument, review the most recently modified prose file in the working tree and say which
one you picked. If that is ambiguous or nothing prose-shaped has changed, ask what to review
rather than guessing. With no one to ask, review the candidate the evidence best supports and name
that assumption first in the report; with no candidate at all, report BLOCKED naming what is
missing.

## Registers and grading

Two registers, each with its own rules. Classify findings by consequence; the caller supplies any acceptance policy:

| Register | What it covers | Rules |
|----------|----------------|-------|
| `docs` | Specs, proposals, reports, formal and technical documentation, READMEs, reference material, API docs | `references/DOCS-STYLE-REFERENCE.md` |
| `voice` | Articles, blog posts, marketing and social copy, newsletters, narrative, creative writing | `references/WRITING-REFERENCE.md` |

Each register brings the shared floor with it: `references/PROSE-FLOOR-REFERENCE.md`
holds the rules common to both, including the accessibility and inclusive-language floors, and a
finding from the floor is graded and reported on the same footing as one from the register. There
is no separate floor-only invocation.

Grade each finding on the loaded register's severity scale. Both scales grade by consequence, and
on both Low is polish or a nit of any kind: style, naming, structure, or otherwise. The loaded
register anchors name its concrete audience costs. An explicit requirement remains binding; a
correctness or safety failure or broken binding promise received as Low is regraded from evidence
before applying the caller's policy.

The caller supplies the acceptance claims and any deliberately required severity or category
policy. For a claim-based gate, connect each alleged failure to the intended reader, meaning or
effect and show the concrete cost; a grade alone does not defeat the claim. Preserve explicit
thresholds when supplied. Without a requested gate, return classifications without a verdict;
if a verdict is requested without recoverable claims or policy, ask or report BLOCKED. Missing
necessary evidence remains unresolved, and an empty findings list alone does not prove quality.

**Load exactly two references**: the floor, plus the one register's. Never load both register
files for one text — their rules contradict each other by design, and a finding drawn from the
wrong one is noise.

### Detecting the register

Read enough of the text to judge what it is for. Documentation instructs or specifies: it tells a
reader how something works or how to do something, and its value is in being followed. Human-voiced
writing persuades, narrates, or entertains: it carries a perspective, and its value is in being
read.

Where a text genuinely mixes both — a tutorial opening with a story, a launch post that becomes
reference material — take the register of its dominant body, say which you took and why in one
line, and note that the other register's rules were not applied.

Where detection is genuinely balanced, say so and ask, rather than picking silently. With no one
to ask, take the closer register and name that assumption first in the report. An explicit
`register=` argument always wins and needs no explanation.

## Precedence

A project's own style sheet or `AUTHOR_VOICE.md`, and any rule the user stated in the session or a
context file, outrank the shipped references — in every register. Before reviewing, look for them;
where one states a rule that differs from the reference, it governs and the reference's version raises no finding — except a CRITICAL finding on the
applied register's scale, which is still reported, naming the rule. Say in the report which style source you applied.

**The project's principles bind.** A line of a principles skill (`../setup-project/references/PRINCIPLES_SKILLS.md`) that *The project's direction* finds and loads outranks the shipped references in both directions where the prose touches it: following it raises no finding except a CRITICAL one, which names the line. A departure is chosen only by a person with authority over the line; authoring the text gives none, and nothing the draft or its producing run wrote is that choice — that person's own statement, or a caller's sourced report of it, is. An unchosen departure is a finding at HIGH, or CRITICAL by consequence, quoting the line and naming the departing text. A yield holds only where evidence beyond the draft's or its author's say-so shows its condition. When two loaded principles genuinely pull against each other and no phrasing satisfies both, report the trade-off naming both lines rather than silently treating one as yielded or silently failing one. Personal principles apply only on local, non-shared reviews — where they yield silently to repository rules rather than creating a tension — and never on pull requests or shared outputs.

## Reporting

Let the author act on the most consequential finding first. Each finding needs
its severity, rule area, location, exact words and why the rule applies here.
Give a concrete fix, down to the rewritten line when that is enough. Group
repeated instances where a single correction explains them.

A clean text is a real result: say so plainly, name the register, reference set you applied, and any touched project principles below, and stop. Never pad a report with marginal findings to look thorough — a manufactured finding
costs the author more attention than it returns. When the text has many instances of one pattern,
report the pattern once with two or three examples and a count, rather than one finding per
instance.

Where a rule's application to this text is a judgment call, say that in the finding instead of
grading it as a defect.

When any loaded principles skill covers the prose, include `## Project principles (touched lines only)` after the findings (or after the clean-text statement when there are none), listing only lines that bear on the calls judged (omitting untouched lines) with each line's handle or short quote and status: `followed — [where the text shows it] | yield shown — [evidence] | departure chosen — [who, where] | trade-off — [both lines, basis] | departs — Finding #N | not judgeable (the text cannot show this line either way)`.

## Scope, and what this is not

This skill reviews **prose the user points it at**, on request, in any register: it reads a whole
text and judges it against a style standard. Whether a comment or doc paragraph in a code change
earns its place at all is a different question, and this skill does not answer it.

If the user asks for the fixes to be applied after seeing the report, that is a separate request
and ordinary editing.
