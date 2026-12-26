# ADR: Unify `write-goal` into `/define --goal` and move `OUTCOME_INTERVIEW` into `figure-out`

## Status
Accepted

## Area
Goal setting

## Decided by
The user, for unifying write-goal into define --goal with no alias, keeping in-project direction without delivery ceremony, delegating prototypes in --goal, placing OUTCOME_INTERVIEW in figure-out with question-tool defaults, and shipping in one PR. An agent in an unattended run under /auto delegation, with no review, for the Turn-0 file split, SCHEMA.md absorption, reconciliation wording, and test locks.

## Context
`write-goal` (in `manifest-dev-tools`) and `define` (in `manifest-dev`) both turned a rough request, read, or earlier contract into an unambiguous definition of done, and across ten of twelve `write-goal` commits the two skills converged into duplicate contract-authoring prompts maintained across two plugins. At the same time, four concrete defects sat across the boundary:

1. `write-goal` missed standing project direction (context rules, principles skills, decision records, North Star, and saved page/feature goals) on fresh requests inside an existing repository, and when obligations exceeded 4,000 characters it forced cuts or a manual restart instead of offering an upgrade to a full Manifest.
2. `define/SKILL.md` loaded Manifest-only schema, recall, and task-file bulk before interviewing, taxing every run and blocking a clean lightweight mode inside `define`.
3. `figure-out/SKILL.md` omitted the shared `OUTCOME_INTERVIEW` block (leaving it isolated in `references/INTERVIEW.md`), so open understanding sessions missed the precision closing rejection check and adjacent real-use probing — observed directly on `origin/main` (`1c52c40d`) baseline drives where `figure-out / rough-improvement` skipped rejection and timing probes, `define / hidden-outcome` never asked which aim wins when truth and emotion pull apart, `write-goal / rough-improvement` asked concrete CSS/server/link and model-to-copy questions, and `write-goal / clear-request` over-interviewed routine placements and stated tests.
4. `manifest-dev-tools` carried `write-goal` as an experimental skill separate from `manifest-dev`, duplicating shared rules without sharing `define`'s project awareness.

This sits inside `NORTH_STAR.md`'s *Purpose*: one contract-authoring entry point with strong outcome-focused interviewing and lean, progressive disclosure rather than duplicated workflow surfaces.

## Decision
1. **Unify `write-goal` into `/define --goal` and delete `write-goal` with no alias.**
   - `claude-plugins/manifest-dev-tools/skills/write-goal/` is deleted with no forwarding alias, bumping `manifest-dev-tools` to `9.0.0`, root `package.json` (`@doodledood/manifest-dev-pi`) to `14.0.0`, and `manifest-dev` to `15.68.0`, with visible migration notices in READMEs and the PR description directing users from `/write-goal` to `/define --goal`.
   - `claude-plugins/manifest-dev/skills/define/SKILL.md` becomes a lean shared spine with strict Turn-0 mode precedence before loading any mode reference or task file: (1) `--babysit <pr-url>` (halting on conflict with `--goal` or `<manifest-path>`) → `references/BABYSIT_MODE.md` + `references/MANIFEST.md`; (2) `--goal` or an explicit standalone-goal request (explicitly excluding Manifests, `/hillclimb`, and saved page/feature goals; outranking `<manifest-path>` so `--goal <manifest-path>` stays read-only and never routes to `AMENDMENT.md`) → `references/GOAL.md`; (3) `<manifest-path>` without `--goal` → `references/AMENDMENT.md` + `references/MANIFEST.md`; (4) default → `references/MANIFEST.md`.
   - `define/references/MANIFEST.md` absorbs `SCHEMA.md` (deleting `SCHEMA.md`), defers loading `define/tasks/*.md` explicitly until *after* the outcome interview settles, and holds `PROTOTYPE_PICK`, `SAVED_GOAL_TRIGGER`, `RECALL.md`, `REVIEW.md`, `TASTE_ON_REVERSAL.md`, digest, and `/do` handoff so `--goal` never loads contradictory Manifest ceremony.
   - `define/references/GOAL.md` preserves every audited `write-goal` guarantee (all source types, settled-source fidelity, stale-policy override, `file-to-send`/`file-at-hand`, downstream 2–3 prototype delegation unless asked, list-before-draft, programmatic ≤4,000-char count, one-context goal-first cold read, bare plain-text fence + compact note) and adds:
     - **In-project direction read-only on fresh or open requests** (honoring context rules, principles skills, decision records, North Star, and confirmed saved goals read-only, while skipping task-file quality gates, `RECALL.md` debt-folding, verification-first Deliverable 1, `BUG.md`'s rejected pre-fix design step, and `/do` handoff; projectless runs stay light; pasted goals remain portable shared output channels with zero `personal-<area>-principles` citations or local home paths).
     - **Overflow and high-complexity valve** that names specific cuttable obligations *and* offers a one-read upgrade to `references/MANIFEST.md` carrying everything already settled with zero re-interviewing.
     - **Unified open-request routing** through `figure-out --no-docs --no-log` (passing caller-agnostic text-only, no-continuation-goal, and downstream prototype-delegation scope), while keeping settled sources, single sharp gaps, earlier-goal updates, clear requests, and unattended (`--autonomous`) runs direct inside `define --goal`.

2. **Place reconciled `OUTCOME_INTERVIEW` in `figure-out/SKILL.md` and sharpen outcome-space focus.**
   - Verbatim `OUTCOME_INTERVIEW` moves into `figure-out/SKILL.md` alongside `define/SKILL.md` (deduplicating `figure-out/references/INTERVIEW.md` down to its interview-only overrides), reconciled in place with: host question-selection capability by default (`20261018`), explicit stay-quiet guards for clear requests/plain bugs/lookups/settled aims/live harm, `--autonomous` override of `"Only their answer closes it"`, caller-agnostic continuation suppression in `figure-out/references/autonomous.md`, and caller-agnostic respect when a caller delegates visual prototypes downstream.
   - `OUTCOME_AND_WAY` (shared across `figure-out`, `define`, and `design`) and `OUTCOME_INTERVIEW` sharpen outcome-space questioning — eliciting great-success criteria, trade-off priority, rejection criteria, and adjacent real-use failure moments while excluding how-to/technical details, models to copy, and prototype-offer asks, and restraining over-interviewing on routine placements, tables, seams, or stated checks inside clear requests.

## Alternatives Considered
- **Keep `write-goal` as a separate skill in `manifest-dev-tools` or move it as a standalone skill into `manifest-dev`**: Not chosen — keeps duplicate contract-authoring prompts drifting across two skills and leaves users choosing between two overlapping contract builders instead of one `/define` entry point with an explicit `--goal` mode.
- **Keep a `/write-goal` forwarding alias**: Not chosen — the user explicitly wanted no alias and clean deletion with visible migration notice so old names do not linger or mislead about what is live.
- **Keep `OUTCOME_INTERVIEW` only inside `figure-out/references/INTERVIEW.md`**: Not chosen — open `figure-out` sessions missed rejection criteria and real-use edge probing when the user did not explicitly ask for an interview alone.
- **Give `figure-out` a `--goal` flag or off-switch**: Not chosen — leaks caller-specific choices into `figure-out`; standard `--no-docs --no-log` plus caller-agnostic assignment scope keeps `figure-out` focused on understanding.

## Consequences

### Positive
- One contract-authoring skill (`/define`) serves both full Manifests and ≤4,000-char standalone goals, with a direct zero-re-interview upgrade path when a standalone goal outgrows 4,000 characters.
- `/define --goal` honors repo-committed direction inside a project without dragging in Manifest delivery ceremony, file mutations, or private/personal path leaks.
- Both `figure-out` and `define` (in both modes) share one reconciled outcome-interview rule with sharper outcome-space focus and stay-quiet restraint.
- Manifest mode defers task-file loading until after the outcome settles and collapses `SCHEMA.md` into `MANIFEST.md`.

### Negative
- Existing callers invoking `/write-goal` directly must switch to `/define --goal` (breaking change in `manifest-dev-tools` `9.0.0` and `@doodledood/manifest-dev-pi` `14.0.0`).
- `define/SKILL.md` now owns Turn-0 mode routing across `--babysit`, `--goal`, amendment, and default Manifest mode, requiring deterministic precedence tests to guard against mode leakage.

## Enforced by
partly — `tests/test_define_goal_mode.py` (Turn-0 precedence, `--goal` read-only/zero-bloat/portable-privacy/overflow-upgrade/routing invariants, `figure-out` reconciliation, caller-agnostic suppression, and retirement of `write-goal` and `SCHEMA.md`), `tests/test_shared_blocks.py` (`OUTCOME_AND_WAY`, `OUTCOME_INTERVIEW`, `PROTOTYPE_PICK`, `DIRECTION_DECIDE`, `USERS_CALL`), `tests/test_entry_points.py`, `tests/test_section_pointers.py`, and paired behavior drives in `verification/recipes/{define,define-goal,figure-out}.md`; whether a run asks sharp outcome questions and stays quiet on clear requests stays judgment.

## Revisit when
Paired behavior drives in `verification/recipes/define-goal.md` or `verification/recipes/define.md` show `--goal` leaking Manifest ceremony or file writes, or `define/SKILL.md`'s Turn-0 router misroutes Manifest, `/hillclimb`, or saved-goal requests.

## Source
- Session: interactive `/figure-out` and `/auto` run on 2026-12-26
- Supersedes 20261101-write-goal-replaces-manifest-to-goal-and-fills-gaps-first
- Related: 20261018-figure-out-and-define-ask-through-the-question-capability-by-default
- Related: 20261025-manifest-to-goal-lists-what-the-goal-owes-and-has-it-read-cold
- Related: 20261222-write-goal-and-define-interview-until-the-outcome-is-precise
- Related: 20261222-faults-found-reopen-the-outcome-and-the-interview-runs-in-rounds
- Related: 20261223-the-interview-alone-is-reached-through-figure-out
- Related: 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way
- Related: 20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48
- Related: 20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes
- Related: 20261224-rejected-the-step-before-a-fix-in-the-goals-write-goal-writes
- Related: 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals
