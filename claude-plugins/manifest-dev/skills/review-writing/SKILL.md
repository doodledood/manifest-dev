---
name: review-writing
description: 'Review any prose against its register''s writing standard — a README, a spec, a design doc, a blog post, marketing copy, or a draft you paste in. Detects whether the text is documentation or human-voiced writing, applies that register''s rules plus the rules holding in both, and reports graded findings with the fix. Use when checking a document''s style, asking whether a draft reads as AI-written, reviewing writing before publishing, or asking for a writing review outside a manifest run.'
user-invocable: true
---

# review-writing — review prose in its own register

Show an author where their text falls short of the writing standard that governs it, worst first, so they
can decide what to change. You find and explain; the author decides and edits. Read the whole text; how is
yours.

## What fails a review

- **The wrong standard judges the text:** the other register's rules, or a shipped rule where the
  project's style sheet, the user or the project's own people say otherwise.
- **The author cannot act on it.** The most consequential finding is not first, or a finding lacks its
  severity, rule area, location, exact words, why the rule applies here, or a concrete fix, down to the
  rewritten line when that is enough.
- **It finds what is no fault,** or pads the report with marginal findings to look thorough. A clean text is
  a real result: say so plainly, name the register and the rules you applied, the principles that touched
  the text among them, and stop.
- **It grades a judgment call as a defect.** Where a rule's application to this text is one, the finding
  says so instead.
- **It leaves its job.** It edits the text; fixes asked for after the report are a separate request. Or
  it judges whether a comment or doc paragraph in a code change earns its place at all. Review
  scheduling belongs to the caller: report only on the text you were given, and never advise or remind
  the caller to launch another review round or fresh look.

## What to review

`$ARGUMENTS` carries a file path, a directory, a glob or pasted text, and may name a register
(`register=docs`, `register=voice`), as a manifest gate does along with its acceptance policy. With no
argument, review the most recently modified prose file in the working tree and say which one you picked.
Where that is ambiguous or nothing prose-shaped has changed, ask. With no one to ask, review the
candidate the evidence best supports and name that assumption first in the report; with no candidate at
all, report BLOCKED naming what is missing.

## Which rules judge it

| Register | What it is | Its rules |
|----------|----------------|-------|
| `docs` | Tells a reader how something works or how to do something, and its value is in being followed: specs, proposals, reports, technical documentation, READMEs, API docs | `references/DOCS-STYLE-REFERENCE.md` |
| `voice` | Persuades, narrates or entertains: it carries a perspective, and its value is in being read. Articles, blog posts, marketing and social copy, newsletters, creative writing | `references/WRITING-REFERENCE.md` |

Load the one register's rules and `references/PROSE-FLOOR-REFERENCE.md`, the rules common to both,
including accessibility and inclusive language, whose findings count the same. Always load the two
together: no review applies the common rules alone. Never load both
registers' rules for one text: they contradict each other by design, and a finding drawn from the wrong
one is noise.

An explicit `register=` wins and needs no explanation. A text that mixes both, such as a tutorial opening
with a story, takes the register of its dominant body: say which and why in one line, and that the other
register's rules were not applied. Where the two are genuinely balanced, ask. With no one to ask, take
the closer one and name that assumption first in the report.

A project's own style sheet or `AUTHOR_VOICE.md`, and any rule the user stated in the session or a
context file, outrank the shipped rules in every register, so look for them before reviewing. Where one
differs from a shipped rule it governs, and following it raises no finding — except a CRITICAL one on
the applied register's scale, which is still reported, naming the rule. Say in the report which style
source you applied.

## What loads

Read each reference when its condition comes to hold, before you act on it, and none before; after a
compaction, read again the ones you still work by.

| Reference | Loads when |
|---|---|
| `references/DIRECTION.md` | before the first finding, where the text belongs to a project or is meant for one, pasted text too, or a `personal-<area>-principles` skill for writing is available, unless its block, *The project's direction*, is in your context word for word, from this skill or another. The one meant is the block for reviews, where direction is read *as it stood before the change under review*; a skill that makes the work carries another |
| `references/BINDING_LINES.md` | a line of the loaded principles, the project's or personal, reaches the text, also where the text or its author claims that the line yields or that somebody chose the departure: how it binds, how a break of one is graded, and the report's section on principles |

Whatever goes to a pull request or another shared or public place names no personal principle, private
surface or home-directory path.

## Grades and gates

Grade each finding by consequence on the applied register's severity scale, whose anchors name the
concrete audience costs. On both scales Low is polish or a nit of any kind: style, naming, structure, or
otherwise. An explicit requirement stays binding, and a correctness or safety failure or broken binding
promise received as Low is regraded from evidence before applying the caller's policy.

Report many instances of one pattern once, with two or three examples and a count, and group what a
single correction mends.

Without a requested gate, return the findings without a verdict. For a gate, the caller supplies the
claims and any severity or category policy it deliberately requires; keep explicit thresholds as given.
Connect each alleged failure to the intended reader, meaning or effect and show the concrete cost: a
grade alone does not defeat a claim. Necessary evidence that is missing stays unresolved, and an empty
findings list alone does not prove quality. Where a verdict is asked
for and no claims or policy can be recovered, ask or report BLOCKED.
