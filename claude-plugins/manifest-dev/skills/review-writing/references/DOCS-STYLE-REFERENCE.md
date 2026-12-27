# Documentation Style Reference

Outcome-led standard for the **documentation register** — specs, proposals, reports, formal
documentation, technical design documents, READMEs, and reference material.

**Register scope.** Applies to documentation-register prose only. Human-voiced prose — marketing
copy, social posts, narrative, creative writing, and blog posts — is governed by
`WRITING-REFERENCE.md`, whose probes on voice, rhythm, tone, and emotional effect do not apply
here. Rules common to both registers live in `PROSE-FLOOR-REFERENCE.md` and are not repeated here.

**Precedence.** A project's own style sheet or `AUTHOR_VOICE.md` outranks this reference; the
`review-writing` skill applies that rule and is its one home.

The `review-writing` skill applies this file for `register=docs`.

---

## Severity anchor

Documentation-register findings are graded on what the prose costs a reader.

| Severity | Bar |
|----------|-----|
| **CRITICAL** | The prose defeats its purpose or denies the content to its audience entirely. |
| **HIGH** | Incorrect instructions, wrong flags, commands, or paths, wrong meaning, unsafe advice (such as hiding a prerequisite or destructive warning after the action), or another broken promise, including an explicit requirement about presentation. |
| **MEDIUM** | A clear documentation quality gap a careful reviewer would insist on fixing before shipping, with a concrete reader cost: missing context needed for a task, inconsistent terminology that obscures whether two names mean the same thing, mixed document modes that make needed information hard to find, or ambiguous structure. |
| **LOW** | Polish or a nit of any kind: style, naming, structure, or otherwise. Examples: phrasing polish, heading case, serial commas, or reorganization that preserves meaning and use. |

Grade by consequence, not by rule count: ten MEDIUM inconsistencies do not aggregate into a HIGH.

---

## What documentation owes its reader

- **Accurate and verifiable.** Commands, flags, file paths, symbol names, config keys, counts, and
  described behavior match the actual code and artifacts. Name the real file, symbol, flag, or
  command rather than a vague synonym; distinguish released behavior from proposed or unsettled
  choices, and keep counts or trees accurate (or give the command that regenerates them).
- **Safe and runnable in reading order.** Put conditions, prerequisites, destructive warnings, and
  context *before* the action they govern so a reader can stop or skip before running a command.
  Keep copyable commands cleanly runnable (no syntax placeholders or ellipses mixed into a command
  meant to paste verbatim); use code font for literal commands, paths, and identifiers.
- **One consistent term for one thing.** Never swap synonyms for a defined domain term, file, or
  concept where a reader could wonder whether a second name means a second thing. Expand unfamiliar
  acronyms on first use and explain jargon where plain language will not serve.
- **Clear, direct, scannable prose.** Address the reader directly ("you"), use present tense for
  behavior and active imperative for instructions, keep sentences direct and unambiguous (clear
  pronoun antecedents; no critical facts buried in parentheticals; no dismissing hard tasks as
  "simple", "easy", or "just"), and keep each document in a clear mode (**tutorial**, **how-to**,
  **reference**, or **explanation**) so readers are not hunting for steps inside essays.
- **Timeless product docs.** Avoid drift-prone relative time words ("currently", "soon", "new",
  "latest") in evergreen product instructions and reference docs — describe how the product works
  or anchor to a version or date when history matters. Specifications, proposals, changelogs, and
  release notes may discuss change over time when each claim's status is clear.
- **No house-style nit policing.** Unless the project's own style sheet requires a house convention
  (em-dash spacing, 12-hour vs 24-hour clock, spelling out zero through nine, banning "via",
  "e.g.", or "please", heading capitalization, serial commas, or sentence-length caps), do not flag
  stylistic variants that preserve clarity, accuracy, and consistency within the document.

## Accessibility and inclusive language

Both floors bind every register and are evaluated from `PROSE-FLOOR-REFERENCE.md`, including
descriptive link text that makes sense out of context (never bare "click here" or opaque URLs as
prose links).
