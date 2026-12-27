# ADR: User-level principles skills use a `personal-` prefix, fall back per area, yield silently to repositories, and stay out of shared outputs

## Status
Accepted; amended by 20261211-personal-and-private-direction-loads-only-where-that-setup-exists: the per-area fallback and silent yield of decision 3 live in `setup-project`'s `PRIVATE_SURFACES.md` → *Personal and private direction*, loaded by a trigger in the shared block, rather than in the block itself; the output-channel sentence of decision 4 stays in the block; amended by 20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40: `*User-level shape*` widens the local closing fresh-start check to substantive proposals, decisions, plans, and designs with the same small-call, disposable-draft, reshape, and collision bounds while keeping silent repo-wins yield and output-channel privacy intact; amended by 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43: updates `*User-level shape*` with one-concern/one-yield `Edit rule:`, joint fresh-start check across loaded skills, `self-graded` fallback, and `small, local, reversible calls` in surfaces v43; amended by 20261220-user-level-working-practice-triggers-wrapper-audit-and-migration-deletion-surfaces-v45: adds all-change wording (`Any work`, `Use before deciding on or making any change...`, `before calling any change done locally`) for user-level change-making skills such as `personal-working-practice-principles`, cross-references *The shape* for concrete pointer timing, and extends `--user` updates in `UPDATE.md` to audit and repair drifted wrappers and already-wired `## Personal principles` headers and pointers without overwriting custom lines (keeping `## User-level principles skills` outside `emitted_digest()`) in surfaces v45; amended by 20261227-lean-standalone-outcome-first-review-code-retiring-bearer-test: moves Decision 4's repo-vs-personal context-file split and PR exclusion out of retired `review-code/references/context-file-adherence.md` into `review-code/SKILL.md` while keeping the output-channel privacy boundary intact

## Area
Project context

## Decided by
An agent in an unattended run, with no review, under the owner's explicit delegation on 2026-12-08 to solve and merge issues #487 and #488

## Context
Developers working inside team repositories that reject committing shared manifest-dev files (`CONTEXT.md`, `docs/adr/`, `.claude/skills/<area>-principles`) previously had no way to carry per-area principles across repositories or use them on their own local work without dirtying the team repository. At the same time, `review-code/references/context-file-adherence.md` audited user-global context files (`~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md`, `~/.config/opencode/AGENTS.md`) alongside repository-committed context files, creating a risk of enforcing personal rules on teammates' PRs or leaking home-directory paths into shared outputs.

Primary multi-host verification across Claude Code, Codex CLI, OpenCode, Pi, Cursor, and Antigravity established four structural constraints:
1. Claude Code does not read `~/.agents/skills/` and ranks personal skills (`~/.claude/skills/`) **above** project skills (`.claude/skills/`) on name collision.
2. OpenCode ranks `~/.agents/skills/` and `~/.config/opencode/skills/` **above** project `.claude/skills/` on name collision.
3. Codex CLI shows duplicate selector entries when user and project skills share a name, and Pi emits startup collision diagnostics.
4. Cursor has no fixed user context dotfile on disk (User Rules live in Settings UI) and syncs `~/.cursor/skills/` (not `~/.agents/skills/`) to Cloud Agents; Codex CLI and Pi honor `AGENTS.override.md` ahead of `AGENTS.md`.

This decision sits directly inside `NORTH_STAR.md`'s *Purpose* (helping developers inside teams whose colleagues do not use manifest-dev) without altering shared-project emitted files (`v32`).

## Decision
1. **Distinct `personal-<area>-principles` namespace:** User-level principles skills are named `personal-<area>-principles` rather than reusing `<area>-principles`, preventing silent shadowing on Claude Code and OpenCode and collisions on Codex and Pi.
2. **Multi-host canonical storage and context wiring:** Store one canonical copy in the active host's native user skills root (`~/.claude/skills/`, `~/.agents/skills/`, `~/.cursor/skills/`, `~/.gemini/config/skills/`), with opt-in directory symlinks to other detected sibling hosts (checking for non-symlink collisions first; never duplicate copies). Wire pointers under `## Personal principles` in the active user context file (`~/.claude/CLAUDE.md`, `~/.codex/AGENTS.override.md` else `AGENTS.md`, `~/.config/opencode/AGENTS.md`, `~/.pi/agent/AGENTS.override.md` else `AGENTS.md`, `~/.gemini/config/AGENTS.md` or `GEMINI.md`; printed for Cursor Settings → Rules) so plain agents without manifest-dev load and defer properly.
3. **Per-area project fallback and silent repo-wins deference:** Precedence is explicit session/assignment instruction > repository-committed direction > private per-repo overlay > `personal-<area>-principles` > cross-cutting user `## Taste` > shipped defaults. When a repository has a project principles skill covering an area (matched by stated area, not filename), skip `personal-<area>-principles` for that area; cross-cutting `## Taste` still layers. For uncovered areas, `personal-<area>-principles` applies on local, non-shared work and reviews (High labeled `personal`) and yields silently to any repository-committed rule, convention, or decision record without triggering a moved-or-exception prompt.
4. **Hard output-channel privacy boundary:** Any review or output targeting a pull request (including the author's own PR), PR description, commit message, shared Ticket, Slack message, or shared status page enforces only repository-committed direction and never cites `personal-<area>-principles`, private per-repo surfaces, or local/home-directory paths in any form (`~/...`, `$HOME/...`, or resolved absolute paths). `review-code/references/context-file-adherence.md` splits committed project context files from personal/local context files and applies personal/local files strictly to local, non-shared reviews.
5. **Existing entry points and decoupled upkeep (keeping shared project surfaces at `v32`):** Extend `setup-project --user` and `create-principles-skill --user` (both working with or without a project and writing zero files inside any repository), route single-area user-level preferences (and area preferences inside `no-repo-writes`/`private` repos) to `personal-<area>-principles`, embed `<!-- starter-principles vN -->` inside each personal skill, and track declined starter-only refresh offers in host-neutral `~/.manifest-dev/personal-state.md`. Keep shared-project emitted sections in `PRINCIPLES_SKILLS.md` unchanged so existing shared `v32` repositories get no spurious upgrade prompt, placing user-level rules in `PRINCIPLES_SKILLS.md` → `## User-level principles skills`.

## Alternatives Considered
- **Reuse `<area>-principles` in user scope**: Rejected because Claude Code and OpenCode silently let user skills shadow project skills, breaking repo-wins precedence, while Codex duplicates entries and Pi logs collision warnings.
- **Line-level layering of personal skills under project skills**: Not chosen — layering two starter-derived skills for one area doubles context load and risks resurrecting starter lines a curated repository deliberately struck. Revisit if teams routinely keep tiny 1-2 line project skills that leave large uncovered gaps.
- **Force `~/.agents/skills/` as canonical root on every host**: Not chosen — Claude Code does not read `~/.agents/skills/`, and Cursor Cloud syncs `~/.cursor/skills/` rather than `~/.agents/skills/`.
- **Add a standalone `setup-personal` skill**: Not chosen — extends existing concern owners (`setup-project --user`, `create-principles-skill --user`) instead of adding another top-level entry point.
- **Bump shared-project surfaces to `v33`**: Not chosen — zero bytes change in files emitted into shared projects, so bumping `v33` would nag every set-up repository with a no-op update.
- **Grade personal principles Advisory/Medium locally**: Not chosen — developers in teams rejecting shared commits want the same local gate rigor (`High`, labeled `personal`) while yielding silently to repo rules and staying off PRs.

## Consequences

### Positive
- Developers inside teams rejecting shared setup can carry and maintain area principles across all six supported hosts for both manifest-dev runs and plain agents, with zero repo edits.
- Repo-wins precedence holds mechanically across every host with zero shadowing or collision warnings.
- Pull requests (including the author's own) and shared channels cannot accidentally enforce personal preferences or leak local home-directory paths.

### Negative
- Users running multiple hosts must accept the one-time symlink offer (or keep Cursor Settings UI pasted manually) so sibling hosts see the same canonical skill files.
- A repository with a sparse project skill for an area suppresses the user's `personal-<area>-principles` skill for that entire area until layered fallback is explicitly desired.

## Enforced by
partly — `tests/test_principles_skills.py::test_user_level_principles_shape_and_rules_are_pinned`, `tests/test_shared_blocks.py::test_block_is_verbatim_in_each_file`, `tests/test_personal_principles_and_private_surfaces.py` (direction block trigger and privacy boundary, *Personal and private direction* fallback and silent yield, `review-code/SKILL.md` repo-vs-personal split, shared-output guards, entry-point flags), and `tests/test_setup_project_versions.py` (`v32` digest preserved); live adherence across hosts is verified by behavior drives in `verification/recipes/`.

## Revisit when
Claude Code and OpenCode change user-vs-project skill precedence, or real use shows users frequently working in repositories with sparse project principles skills who need line-level fallback beneath them. Read in Claude Code and OpenCode official skills documentation and in `doodledood/manifest-dev` GitHub Issues.

## Source
- Session: GitHub issues #487 and #488
- Related: 20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key
- Related: 20261109-shared-additions-help-colleagues-who-do-not-use-manifest-dev
- Related: 20261015-projects-drive-themselves-as-far-as-each-user-climbs
- Amends: 20261109-area-principles-live-in-project-skills
- Amends: 20261118-starter-principles-ship-as-sets-a-project-owns
- Amends: 20261107-only-setup-project-writes-the-surfaces-version
- Amends: 20261206-every-call-and-finding-brings-the-projects-direction-to-bear
- Amends: 20261117-a-review-holds-work-to-the-projects-principles-unless-a-person-chose-the-departure
- Narrows: 20261102-taste-stays-a-section-of-the-memory-file
- Narrows: 20261014-project-surfaces-follow-the-context
