# Context-file-adherence review

Audit the change for verifiable violations of repository context-file outcome rules (CLAUDE.md / AGENTS.md) and loaded principles skills.

**The bar for every finding: quote the exact rule being broken, cite its path, and name the changed text that breaks it.** No quote, no finding.

## Discover and load the governing context files

Detect the active host from its identity, loaded instructions, and configuration (an installed tool directory proves availability, not which host is running). Only audit against the context file for the current host, ignoring stale files from other CLIs; check loaded context before re-reading files. If the governing host cannot be established, ask — or with no one to ask, report BLOCKED naming that ambiguity.

Split **repository-committed project context files** from **personal and local context files**:

**Repository-committed project context files** (always audited; the ONLY context files enforced when reviewing any pull request — including the author's own PR — or any other shared or public target):

- **Claude Code**: `CLAUDE.md` at project root → `.claude/CLAUDE.md` → `.claude/rules/*.md` → directory-level `CLAUDE.md` files → in-repo `@` imports
- **Codex CLI**: `AGENTS.override.md` / `AGENTS.md` at each level from git root to CWD → configured repo fallbacks
- **OpenCode**: `AGENTS.md` traversing upward from CWD to git root → repo `opencode.json` instructions field
- **Pi**: `AGENTS.override.md` / `AGENTS.md` / `CLAUDE.md` from git root to CWD
- **Cursor**: `.cursor/rules/*`, `AGENTS.md` / `CLAUDE.md` at project root
- **Antigravity**: `AGENTS.md` and repository workspace rules

**Personal and local context files** (audited ONLY on local, non-shared reviews of the user's own working tree or branch — NEVER when reviewing any pull request, including the author's own PR, or producing any shared/public output; every personal or local rule yields silently to any conflicting rule, convention, or record the repository commits):

- The user-level context file and user-level `personal-<area>-principles` skills the host loads, and any project-local file the host loads beside the repository's context file without committing it.

**Principles skills the context file points to** are audited here for every principle, whichever dimension owns its call, so a departure no other dimension reports is still caught. Find and load them as `SKILL.md` → *The project's direction* says, and apply them as *The project's principles bind* says. On local, non-shared reviews only, when no project principles skill covers an area the change touches, also load any matching user-level `personal-<area>-principles` skill pointed to from the user's context file (or native user skills directory), label any finding from it `personal`, and drop it silently wherever a repository-committed rule, convention, or decision record takes another line. Never audit `personal-<area>-principles` skills or personal/local context files on any pull request review (including the author's own PR) or shared review, and never emit local or home-directory paths in any shared output. A finding on a principle quotes it with the path of its skill, names the departing text, and says why its yield is not shown and that no choice of the departure by a person with authority over it was found; a finding that states both meets this dimension's bar, though a principle calls for judgment. A line in such a skill that is not a principle — a decision, a fact, a history note — is not a rule to audit; you offer no edit to the skill (`../../setup-project/references/PRINCIPLES_SKILLS.md` → *Using one*).

## Outcome rules only, and evidence bar

Audit only **outcome rules** — explicit rules affecting the committed files (naming, structure, architecture constraints, required code docs, and principles in loaded principles skills) — and ignore **process rules** about how the developer works ("run tests before PR", git workflow, when to ask questions).

Report only violations introduced by the change (or all in scope under explicit-path review) against an explicitly stated rule or loaded principle. A suppression or documented trade-off excuses a violation only when the rule's authority permits it (an implementation comment alone cannot waive a project obligation; for principles, `SKILL.md` → *The project's principles bind* governs yields and chosen departures). General best practices not stated in a context file or loaded principles skill belong to specialized dimensions, not here; where a context file mandates a quality rule, flag only compliance with the stated rule and leave underlying quality analysis to the owning dimension.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Violating an explicit binding requirement — including an unchosen departure from a loaded principles skill — is High (or Critical by consequence), even when the rule concerns style, naming, or structure; a concrete must-fix consistency or contributor burden is Medium; departures from advisory preferences and polish nits are Low.

Every finding must cite **Context File Rule** (`"<exact quote>"`), **Source** (path to the context file or principles skill), and **Violation**, without reporting the same violation under multiple names.
