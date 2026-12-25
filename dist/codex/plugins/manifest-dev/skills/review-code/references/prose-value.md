# Prose-value review

Flag prose in code comments and repo documentation files that does not earn its place — text that restates the obvious, narrates past iterations, leans on AI rhetorical tells, or pads with empty buzzwords.

**The question for every comment and doc paragraph: "What does a future reader lose if this is removed?"** If the answer is nothing, it is bloat.

## Audit targets

Audit only **code comments** (including comments inside test files, while excluding `describe`/`it`/`test` titles and assertion messages) and **repo-resident documentation files** (`README.md`, root `*.md`, and `*.md` inside whatever documentation directories the repo actually uses — discover via filesystem inspection rather than assuming paths) within the review scope (changed comments/docs in diff-based review, or all comments/docs in the named paths under explicit-path review). Lower priority and note auto-generated docs.

Explicitly out of scope (not delegated to a sibling): commit messages, PR descriptions, issues, review/external comments, chat transcripts, test titles/assertion messages, generated/lock/vendored files.

## What to inspect

These lenses are non-exhaustive; respect project voice conventions (e.g., formal policy or an explicit style guide) and when in doubt about whether a comment encodes a non-obvious invariant, do not flag it:

- **Comment Value (load-bearing WHY)** — comments that record non-obvious reasoning, hidden constraints, invariants, or workarounds forced by something the project cannot change (an external dependency, platform, or protocol) earn their place and stay. Flag:
  - **Workaround in the project's own code** *(refactor flag — exception to the lossless-removal test)*: a comment explaining why code the project owns works around itself. Agents copy the workaround and cite the comment to leave the problem unsolved. Report it as a refactor flag naming the symbol to reshape; **do not delete the comment** — it carries understanding and stays until the reshape removes the need for it.
  - **WHAT-restatement**: paraphrases the next line (`// increment counter`) where identifiers already convey it.
  - **Past-iteration narration**: change history or past attempts (`// previously used a loop`, `// fixed issue #123`) that belong in commits/PRs and rot in code.
  - **Caller / context references**: search-recoverable notes (`// called from Y workflow`) that rot when callers move.
- **Generic Puffery / Empty Buzzwords** — hollow superlatives ("comprehensive", "robust", "seamless", "cutting-edge") without concrete substance, marketing tone in technical docs, and filler wind-up/wind-down sentences.
- **Canonical Decision Value** — duplicated canonical guidance that has an authoritative source elsewhere in the repo/upstream (prefer a reference plus local delta), stub/placeholder examples where realistic ones teach the constraint, and absolute wording ("always"/"must") for conditional rules — report only when naming the canonical source or concrete decision a reader would get wrong.
- **AI Rhetorical Patterns** — routine em-dash overuse, formulaic `"It's not just X — it's Y"` contrasts, rule-of-three near-synonym padding ("fast, quick, and responsive"), and default `"While X is true, it's important to note that Y"` hedges.
- **Sycophantic / Assistant-Voice Fragments** — leftover conversational openers ("Certainly!", "Great question!"), self-referential AI hedging ("As an AI", "I should note"), or apologetic narration.

## Evidence bar and orthogonality

Name the exact prose and concrete tell (never "feels AI-flavored") and why removing it loses nothing — except for a project-owned workaround comment, which is flagged as a refactor target while keeping its explanation.

Documentation accuracy/drift belongs to `docs`; explicit anti-comment rules in context files to `context-file-adherence`; standalone authored prose and register style-standard conformance (heading case, punctuation, bare URLs, terminology) to `review-writing`. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Surplus prose earns Medium when it displaces a necessary explanation or obscures a reason the reader needs for a concrete task; pruning, reorganization, and polish nits are Low; a refactor flag alone is Low (evidence of a substantive failure belongs to its owning dimension and grade).

For each finding include **Category** (`comment-value | generic-puffery | canonical-decision | ai-rhetorical | sycophantic-voice | other`), **Tell**, exact quoted **Prose**, **Why this fails the bar**, and **What's needed** (delete, replace with load-bearing WHY, rephrase, or reshape `<symbol>` before removing the workaround comment).
