# ADR: Private per-repo surfaces and no-repo-writes mode live strictly out of repo under a canonical repo key

## Status
Accepted; amended by 20261211-personal-and-private-direction-loads-only-where-that-setup-exists: decision 5's pointer line under `## Private project notes` in the user context file is no longer optional — every skill that records `private` mode writes it, naming the repository, its checkout folder and its store, so a skill that never reads `mode.md` still reads the private surfaces; switching away from `private` removes it; amended by 20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes: adds optional private `docs/goals/` under `~/.manifest-dev/projects/<repo-key>/` in `private` mode and includes saved page or feature goals in zero-repo-writes and committed-surface precedence

## Area
Project context

## Decided by
An agent in an unattended run, with no review, under the owner's explicit delegation on 2026-12-08 to solve and merge issues #487 and #488

## Context
When a team repository rejects committing manifest-dev surfaces, declining `setup-project` previously still left multiple in-repo write paths active: `figure-out`'s docs mode lazily created `CONTEXT.md` on the first glossary capture, appended `<!-- setup-project update declined through vN -->` into the team's `CLAUDE.md`/`AGENTS.md` (including in repos with pre-existing `docs/adr/` and no manifest-dev surfaces version), wrote `Drift` markers into verification recipes, offered `docs/PRODUCT_REALITY.md` and repo `## Taste` edits, and wrote `Rejected:` ADRs into `docs/adr/`. Meanwhile, developers who still wanted private glossary terms, decision records, direction notes, or local verification commands for a team repository had no worktree-safe, out-of-repo store.

This decision sits directly inside `NORTH_STAR.md`'s *Purpose* (working cleanly inside team repositories whose colleagues do not use manifest-dev) and keeps shared-project emitted surfaces unchanged at `v32`.

## Decision
1. **Strictly out-of-repo store (`~/.manifest-dev/projects/<repo-key>/`):** Per-repo opt-out mode and optional private surfaces live strictly outside the repository tree under `~/.manifest-dev/projects/<repo-key>/`. No `CLAUDE.local.md`, no `.gitignore` edits, and no repo-tree files are written.
2. **Deterministic canonical `<repo-key>` helper (`setup-project/scripts/repo-key.py`):** A zero-dependency stdlib Python helper resolves `<repo-key>` identically across SSH SCP, `ssh://`, `https://`, `git://`, clones, subdirectories, and linked git worktrees:
   - Network git remotes (`origin`, else first sorted remote) normalize to hashless `<host>/<path>` (credentials, query strings, default ports, trailing `/` and `.git` stripped; non-default ports encoded as `<host>_<port>`; nested subgroups preserved; unsafe/traversal segments rejected with non-zero exit and defense-in-depth `is_relative_to(store_root)` boundary checks).
   - Local filesystem remotes, local-only git repos (`realpath(git rev-parse --git-common-dir)` so linked worktrees share one store), and non-git directories resolve to `_local/<slug>-<sha256[:12]>`.
   - When a remote is added to a repo that already has a populated `_local/` store, `repo-key.py --json` surfaces `legacy_store_dir` so earlier notes are offered for migration rather than silently orphaned.
3. **Single-field `mode.md` and lazy optional surfaces:** `mode.md` holds one single `surfaces-mode` field (`no-repo-writes` or `private`) so illegal combinations cannot be represented, plus `repo-identity`. In `no-repo-writes` mode, zero surfaces are written anywhere (beyond `mode.md`); proposals stay in the Read or report. In `private` mode, optional `CONTEXT.md`, `NORTH_STAR.md`, `docs/adr/` (with `README.md`), and `VERIFICATION.md` are created lazily on opt-in/capture under the private store. Malformed or unreadable `mode.md` fails safe to zero repo writes with a clear repair prompt.
4. **Zero repo writes across all writers and mixed-repo precedence:** Declining setup or an update offer on a repository with no recorded surfaces version saves `mode.md` out-of-repo instead of editing the repository's context file. (Repositories that already opted into shared setup with a recorded surfaces version keep their existing in-repo update-decline line.) Once `mode.md` exists, no shipped skill creates or modifies any manifest-dev file inside the repository (`CONTEXT.md`, `NORTH_STAR.md`, `docs/adr/` including `Rejected:` records and `Enforced by` updates, `docs/PRODUCT_REALITY.md`, repo `## Taste`, recipe `Drift` markers, harness installs, `.gitignore`, or `CLAUDE.local.md`). `setup-project` without `--private` respects `mode.md` until the user explicitly switches back; `define` and `do` suppress missing-surfaces-version nags and harness installs; committed repository surfaces always win on every conflict while private surfaces fill gaps only.
5. **Optional plain-agent discoverability and privacy:** Never use `CLAUDE.local.md`; optionally offer one pointer line under `## Private project notes` in the active user context file for plain agents. Private surfaces and `~/.manifest-dev/projects/...` paths never appear in commits, PRs (including the author's own), shared Tickets, Slack, or status pages.

## Alternatives Considered
- **Store private pointers in `CLAUDE.local.md` inside the repo**: Rejected — Claude-Code-only, lost across linked git worktrees, dirties repositories whose `.gitignore` excludes it only per-user, and triggers Claude Code external `@`-import approval dialogs.
- **Have LLMs compute SHA-256 hashes of remote URLs in prose**: Rejected — LLMs drift when computing hashes manually; hashless normalized `<host>/<path>` is readable and deterministic, backed by stdlib `scripts/repo-key.py` for URL/worktree edge cases.
- **Store `surfaces-mode` plus a separate `private-surfaces: on | off` boolean**: Rejected — makes the illegal state (`no-repo-writes` + `private-surfaces: on`) representable; a single enum field prevents the class.
- **Restrict private store to `CONTEXT.md` + `docs/adr/` only**: Not chosen — making all four surfaces (`CONTEXT.md`, `NORTH_STAR.md`, `docs/adr/`, `VERIFICATION.md`) strictly lazy carries zero cost when unused while supporting private verification notes and direction drafts when wanted.

## Consequences

### Positive
- Team repositories stay 100% clean (`git status` empty) across clones and linked worktrees with zero accidental commits or `.gitignore` friction.
- Unversioned team repositories with pre-existing `docs/adr/` or `CLAUDE.md`/`AGENTS.md` are never mutated with manifest-dev HTML decline comments.
- Developers can still accumulate private domain vocabulary, ADRs, and verification notes per repo with strict repo-wins precedence.

### Negative
- Private per-repo surfaces are not automatically visible to teammates or to plain agents unless the user adds the optional pointer line in their user context file.
- Full key resolution for local-only repos and worktrees relies on `python3` being available (with a documented manual fallback for standard network remotes).

## Enforced by
partly — `tests/test_repo_key.py` (URL normalization, credential stripping, traversal rejection, worktrees, local remotes, non-git dirs, legacy store detection, CLI errors), `tests/test_personal_principles_and_private_surfaces.py` (single-field `mode.md`, zero-repo-writes guards across `WITH_DOCS.md`, `RECALL.md`, `autonomous.md`, `TASTE.md`, `TASTE_ON_REVERSAL.md`, `AUTHORITY.md`, `define`, `do`, `VERIFICATION.md`, `setup-project`, `create-principles-skill`), and `tests/test_setup_project_versions.py`; live end-to-end worktree cleanliness and private capture routing are verified by behavior drives in `verification/recipes/`.

## Revisit when
Multi-host agents adopt a standard out-of-repo per-repository config convention, or users report friction discovering private stores from non-manifest-dev sessions without a user-context pointer. Read in the official configuration documentation for supported hosts (Claude Code, Codex CLI, OpenCode, Pi, Cursor, Antigravity) and in `doodledood/manifest-dev` GitHub Issues.

## Source
- Session: GitHub issues #487 and #488
- Related: 20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos
- Related: 20261109-shared-additions-help-colleagues-who-do-not-use-manifest-dev
- Related: 20261015-projects-drive-themselves-as-far-as-each-user-climbs
- Amends: 20261107-only-setup-project-writes-the-surfaces-version
- Amends: 20261206-a-persons-rejection-is-recorded-and-checked-before-proposing
- Narrows: 20261015-the-verification-harness-is-optional
- Narrows: 20261013-set-up-projects-receive-updates-through-a-version-marker
