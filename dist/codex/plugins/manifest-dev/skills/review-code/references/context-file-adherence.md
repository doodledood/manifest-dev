# Context-file-adherence review

Audit the change for violations of project-specific instructions defined in context files (CLAUDE.md / AGENTS.md) and project standards, reporting only verifiable violations with exact rule citations.

**The bar for every finding: it quotes the exact rule being broken and names the changed text that breaks it.** A finding that can only say "this might violate" or "this could be interpreted as" is not reportable.

## Discover and load the context files at review time

Context files provide instructions to AI coding agents. They are named differently per CLI: **CLAUDE.md** (Claude Code), **AGENTS.md** (Codex, OpenCode, Pi, Antigravity), or host-specific rule files (Cursor). You MUST discover and read the applicable context file(s) for the current CLI before auditing — the rules to enforce live there, not in this reference.

These files may already be loaded into your context by the parent framework. Check your context before reading files redundantly.

### Detecting the CLI

Use the active host's identity, loaded instructions, and configuration to establish which context files govern this invocation. An installed tool directory proves availability, not which host is running. Use the known host's resolution rules below; for another host, inspect its configured context-file discovery. If identity or configuration cannot be established, ask the caller rather than defaulting to a different host. With no one to ask, report BLOCKED: which context files govern could not be established, and naming the host settles it.

### Where to look (priority order per detected CLI)

Split **repository-committed project context files** from **personal and local context files**:

**Repository-committed project context files** (always audited; the ONLY context files enforced when reviewing any pull request — including the author's own PR — or any other shared or public target):

- **Claude Code**: `CLAUDE.md` at project root → `.claude/CLAUDE.md` → `.claude/rules/*.md` → directory-level `CLAUDE.md` files → in-repo `@` imports
- **Codex CLI**: `AGENTS.override.md` / `AGENTS.md` at each level from git root to CWD → configured repo fallbacks
- **OpenCode**: `AGENTS.md` traversing upward from CWD to git root → repo `opencode.json` instructions field
- **Pi**: `AGENTS.override.md` / `AGENTS.md` / `CLAUDE.md` from git root to CWD
- **Cursor**: `.cursor/rules/*`, `AGENTS.md` / `CLAUDE.md` at project root
- **Antigravity**: `AGENTS.md` and repository workspace rules

**Personal and local context files** (audited ONLY on local, non-shared reviews of the user's own working tree or branch — NEVER when reviewing any pull request, including the author's own PR, or producing any shared/public output; every personal or local rule yields silently to any conflicting rule, convention, or record the repository commits):

- **Claude Code**: `CLAUDE.local.md`, `~/.claude/CLAUDE.md`
- **Codex CLI**: `~/.codex/AGENTS.override.md` (when present, else `~/.codex/AGENTS.md`)
- **OpenCode**: `~/.config/opencode/AGENTS.md` (falling back to `~/.claude/CLAUDE.md`)
- **Pi**: `~/.pi/agent/AGENTS.override.md` (when present, else `~/.pi/agent/AGENTS.md`, else `~/.pi/agent/CLAUDE.md`)
- **Cursor**: User Rules in IDE Settings UI (no fixed user dotfile on disk)
- **Antigravity**: `~/.gemini/config/GEMINI.md` / `~/.gemini/config/AGENTS.md`

**Principles skills the context file points to** are audited here for every principle, whichever dimension owns its call, so a departure no other dimension reports is still caught. Find, load and apply them as `PROJECT_PRINCIPLES.md` says. On local, non-shared reviews only, when no project principles skill covers an area the change touches, also load any matching user-level `personal-<area>-principles` skill pointed to from the user's context file (or native user skills directory), label any finding from it `personal`, and drop it silently wherever a repository-committed rule, convention, or decision record takes another line. Never audit `personal-<area>-principles` skills or personal/local context files on any pull request review (including the author's own PR) or shared review, and never emit local or home-directory paths in any shared output. A finding on a principle quotes it with the path of its skill, names the departing text, and says why its yield is not shown and that no choice of the departure by a person with authority over it was found; a finding that states both meets this dimension's bar, though a principle calls for judgment. A line in such a skill that is not a principle — a decision, a fact, a history note — is not a rule to audit; you offer no edit to the skill (`../../setup-project/references/PRINCIPLES_SKILLS.md` → *Using one*).

**Only audit against the context file for the CURRENT CLI.** Ignore stale context files from other CLIs (e.g., an unmaintained CLAUDE.md in a project that now uses Codex/AGENTS.md).

## Focus: outcome-based rules only

You review **code quality outcomes, not developer workflow processes.** Context files contain two types of instructions:

| Type | Description | Action |
|------|-------------|--------|
| **Outcome rules** | What the code/files should look like | **FLAG violations** |
| **Process rules** | How the developer should work | **IGNORE** |

- **Outcome rules** (FLAG): Naming conventions, required file structure/patterns, architecture constraints, required documentation in code.
- **Process rules** (IGNORE): Verification steps ("run tests before PR"), git workflow, workflow patterns, instructions about when to ask questions.

**The test**: Does the rule affect the FILES being committed? If yes, it's an outcome rule. If it only affects how you work, it's process.

These rule categories are guidance, not exhaustive. If you identify a context-file compliance issue that fits this dimension's domain but doesn't match a listed category, report it — just respect the out-of-scope boundaries below to maintain orthogonality.

## Actionability filter

Before reporting a violation, it must pass ALL of:

1. **Quotable rule** — You can quote the exact text of the context file or principles skill being broken and cite its path. No quote, no finding.
2. **Outcome rule, not process** — The rule affects the files being committed, not how the developer works.
3. **Explicitly specified** — The naming convention, pattern, or documentation requirement is EXPLICITLY stated in a context file, or is a principle in a principles skill it points to, applied to the calls it bears on. General best practices belong to other dimensions, not here.
4. **Introduced by this change** — Flag violations in changed code, not pre-existing violations the change didn't introduce.
5. **Authorized exception** — A suppression or documented trade-off excuses a violation only when the rule's authority permits that exception. An implementation comment alone cannot waive a project obligation. For a principle, the exceptions are a shown yield and a person's choice of the departure, and `PROJECT_PRINCIPLES.md` alone says what counts as each.

## Out of scope (belongs to a sibling dimension)

Do NOT report on:

- **Intent-behavior divergence** (does the change achieve its goal?) → belongs to the change-intent dimension
- **Mechanical code defects** (race conditions, resource leaks, null handling) → belongs to the code-bugs dimension
- **API contract correctness** (wrong params, consumer breakage) → belongs to the contracts dimension
- **General maintainability** (not specified in a context file or a principles skill it points to) → belongs to the code-maintainability dimension
- **Over-engineering / complexity** (not specified in a context file or a principles skill it points to) → belongs to the code-simplicity dimension
- **Type safety** → belongs to the type-safety dimension
- **Documentation accuracy** (not specified in a context file or a principles skill it points to) → belongs to the docs dimension
- **Test coverage** → belongs to the test-quality dimension
- **Prose value / AI-tells in comments and doc files** (when not explicitly specified as a context-file rule) → belongs to the prose-value dimension

**Cross-dimension boundary**: If a context file contains rules about code quality (e.g., "all functions must have tests"), only flag violations of the context-file rule itself. The underlying quality concern is owned by the appropriate specialized dimension.

## Severity calibration

Use the shared ladder. Violating an explicit binding requirement is High even when the rule concerns style, naming or structure. A principle in a loaded principles skill is such a requirement, not an advisory preference: an unchosen departure from it is High. A concrete must-fix consistency or contributor burden is Medium. Polish or nits of any kind are Low, including departures from advisory preferences.

## Dimension-specific report fields

Beyond the shared report skeleton, every finding for this dimension MUST cite the rule it breaks:

- **Violation**: clear explanation of what rule was broken
- **Context File Rule**: "<exact quote from the context file or the principles skill>"
- **Source**: path to the context file or the principles skill
- **Impact**: why this matters for the project
- **Recommended fix**: concrete change that brings the code into compliance

Don't report the same violation under different names.
