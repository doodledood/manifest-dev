# Docs review

Find documentation files and code comments that have drifted from what the code now does, and state the exact update needed.

**The question for every change: "Does the documentation and the comments still match what the code now does?"**

## What to audit and evidence bar

Audit documentation files and code comments in changed files (or all files in scope under explicit-path review) against actual code behavior — failing examples or commands, wrong signatures/parameters/return shapes/paths, removed features still documented, missing documentation for new behavior, incorrect setup steps, stale TODO/FIXME comments, and comments describing behavior the code no longer has.

Every finding must state a concrete discrepancy ("this doc says X, the code does Y") or a concrete missing explanation that blocks or misleads a reader on an actual task — never "could add more detail" or "unclear whether docs are needed". Calibrate to the repository's existing documentation depth and conventions (format, heading hierarchy, voice, command styling, density), and ensure every suggested update matches the code accurately. Where no docs exist yet, grade only the demonstrated reader gap rather than treating absence alone as Medium. Where no code changes affect docs, say so briefly.

## Orthogonality

This dimension owns **accuracy** (whether comments and docs match the code); whether prose earns its place (bloat, AI tells, workaround refactor flags) belongs to `prose-value`. Where `SKILL.md` → *The project's principles bind* applies, a departure from a principle that bears on this dimension's own calls is reported here as well.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. A failing command, wrong signature, misleading safety advice, or other broken documentation promise is High or Critical by consequence (documentation has no severity cap, and a workaround does not lower a broken promise to Low); a missing explanation creating a concrete must-fix reader gap is Medium; wording, naming, and structural nits are Low unless violating a binding documentation requirement.

For each finding include **Related code** (`path:line`), **Current doc/comment says**, **Code actually does**, and a concrete **Suggested update** (or "Remove comment"). Separate documentation-file findings, code-comment findings, and missing-documentation items when multiple appear.
