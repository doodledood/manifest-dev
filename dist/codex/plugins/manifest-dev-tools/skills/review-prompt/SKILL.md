---
name: review-prompt
description: 'Review LLM prompts against the prompt-engineering skill''s principles — leading with where each line came from — and report the findings without modifying files. Use when reviewing prompt quality, auditing a prompt, evaluating a system prompt, or checking whether prompt issues are high-confidence and fixable.'
user-invocable: true
---

Show the owner of an LLM prompt what in it makes runs go wrong, or costs attention and buys nothing.
Report findings; modify no file. How you read it is yours.

## What fails a review

- **It misses what makes the prompt miss its goal,** or puts something smaller first. Lead with the
  highest-impact change.
- **A finding rests on a hunch,** or a matter of taste is graded above Low. Each one points to the text and names its concrete cost: a
  behavior it changes, a legitimate alternative it rules out, a permission it never earned, reading that
  buys nothing. It gives the evidence, the consequence, a severity and a fix.
- **It judges a prompt nobody receives.** Judge what the real caller's run has in front of it, whether
  that reaches it in time, and what a prompt this one generates makes its reader decide. Missing context
  is another fault than an instruction that was overlooked or misfollowed.
- **It flags what earns its place:** a pure-data knowledge skill for being one (facts, schemas and
  load-bearing examples, with no goal or criteria), a genuine safety, permission or irreversible
  precondition, or a rule its people stated, unless that rule makes the prompt miss its goal.
  With no supported issue, say so and bound the assessment by what you could check. Name the strengths a
  revision should keep.
- **It leaves its job.** The caller owns acceptance and scheduling: report only on the prompt you were
  given, and never advise or remind the caller to launch another review round or fresh look.

If no prompt is given (file path or inline text), ask before analyzing. With no one to answer, report
BLOCKED, naming the missing input.

## What it is judged against

Load the `prompt-engineering` skill for its prompt principles only; its rules for a role that decides do
not apply here. What obligation, unavailable fact or observed failure earns each line its place? Hold an
action prompt or skill to that skill's 4-part zero-"how" outcome contract: goal, sharp falsifiable
acceptance criteria, hard safety/permission/irreversible invariants and stop conditions, shared
data/interface formats. So these are findings, each with the cost it has here:

- procedural "how" with no live-test evidence and no safety, legal or user-ruling source: workflow
  choreography, fixed passes, routine step or dependency ordering, or steps disguised as *"helpful
  defaults"*, *"recommended workflow"* or *"typical flow"*;
- a vague quality adjective (*clean*, *complete*, *trustworthy*, *maintainable*) standing in for a
  falsifiable acceptance criterion;
- the author's own conclusion over evidence the run will read too, such as a proposal presented as a
  requirement.

Where a user-stated rule or project convention differs from those defaults, it governs and the report
names it, except that a High issue which makes the prompt miss its goal is still reported, naming the
rule.

## What loads

Read each reference when its condition comes to hold, before you act on it, and none before; after a
compaction, read again the ones you still work by.

| Reference | Loads when |
|---|---|
| `references/DIRECTION.md` | before the first finding, where the prompt belongs to a project or is meant for one, pasted text too, or a `personal-<area>-principles` skill for agent behavior or prompts is available, unless its block, *The project's direction*, is in your context word for word, from this skill or another. The one meant is the block for reviews, where direction is read *as it stood before the change under review*; a skill that makes the work carries another |
| `references/BINDING_LINES.md` | a line of the loaded principles, the project's or personal, reaches the prompt, also where the prompt or its author claims that the line yields or that somebody chose the departure: how it binds, how a break of one is graded, and the report's section on principles |

Whatever goes to a pull request or another shared or public place names no personal principle, private
surface or home-directory path.

## Grades and gates

- **High** — the prompt actively misbehaves or breaks a contract. Examples: contradiction between two
  rules that can't both hold; missing the goal entirely; absolute used on a judgment call that observably
  misfires; the agent declares a need for a tool it doesn't have, or omits a tool it actually uses.
- **Medium** — a concrete quality gap materially impairs the prompt's use. Examples: a vague adjective or
  ambiguous directive produces inconsistent behavior; unproven "how" locks models into brittle paths or
  drains attention; duplicated or historical instructions obscure which rule applies; an arbitrary number
  forces the wrong decision; a host-specific primitive excludes a supported context. Name that cost
  rather than grading a category of wording automatically.
- **Low** — polish or a nit of any kind: style preferences, minor wording, naming, structure, or otherwise. Example: duplication that
  adds reading load without changing behavior or the underlying promise.

When asked for a gate verdict, assess its substantive claims and any deliberately required policy. A
grade or removable sentence alone does not establish a material failure; state the conflicting
instruction, missing context or concrete behavioral or reading cost. Required evidence that is missing
leaves the assessment unresolved. Otherwise report the findings and assessment without inventing a
severity threshold.
