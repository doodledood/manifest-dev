# ADR: Widened living feature specs and three-state Goal delegation (surfaces v51)

## Status
Accepted; amended by 20261227-compress-standalone-direction-blocks-and-reconcile-babysit-pr-role: compresses the Agent-decided wording of the three-state `## Goal` / `## What must hold` / `## Non-goals` rules inside `DIRECTION_DECIDE`, `DIRECTION_REVIEW`, `DIRECTION_TERMINAL_OR_HELPER`, and `do/SKILL.md`'s anti-self-waiver paragraph while keeping every user-held governance and deny-unless-positively-verified security rail intact; amended by 20261229-the-agent-works-out-what-a-thing-is-for-and-digs-for-what-would-turn-it-down: lifts the list of parts that a `## Goal` had to state, and holds it to tests instead

## Area
Project context

## Decided by
The user, for widening lasting feature files inside the existing one-home order with optional `## What must hold` and `## Non-goals`, keeping `## Goal` person-confirmed by default with an explicit delegation valve for autonomous projects, bumping `setup-project` surfaces to `v51`, and keeping the existing-recipe rollout strictly reorganize-only with zero invented Goals or code-derived contracts. An agent in an unattended run, with no review, for the exact three-state deny-unless-positively-verified wording, `stated (delegated)` Intended Experience marking, `verify.mts` `--help` and `create-note.md` template text, and lock tests.

## Context
Saved page and feature goals (`20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes`) gave each user-facing feature one lasting home (`## Goal`), but left two gaps once finite Manifests slimmed into task deltas:

1. Four sentences of `## Goal` cannot hold a feature's standing user-observable promises or explicit exclusions, so real recipes accumulated paragraphs of behavioral rules inside `## How a user reaches it`, blurring entry points with standing contracts.
2. Autonomous projects with explicit owner delegation had no sanctioned way to establish or revise a feature `## Goal` without either silently treating an unattended guess as person-confirmed or blocking on every feature in a delegated project.

## Decision
Widen the lasting plain-language feature spec inside the existing three-tier one-home order (existing product spec or design doc → the feature's verification recipe → `docs/goals/`, preserving `private` and `no-repo-writes` zero-repo-write isolation) and ship the context-file and harness updates as **surfaces `v51`**:

1. **Widened plain-language feature spec sections:** Above `## How a user reaches it` (which holds entry points only) and `## Scenarios`, a user-facing feature file carries:
   - `## Goal` — who the feature serves, what they come away with, what the project gets, and which aim wins when they pull apart;
   - optional concise `## What must hold` — concrete standing user-observable promises and invariants tracing to authorized outcomes (never internal wiring, layout coordinates, unit-test mirrors, or agent-invented working bars);
   - optional concise `## Non-goals` — explicit standing exclusions.
2. **Split governance with three-state `## Goal` authority (deny unless positively verified):**
   - `## Goal` has three states: **person-confirmed** (the default when unmarked; changes only on a person's yes to exact text or retiring the feature, or under a trusted delegation explicitly covering revising confirmed goals), **agent-set under named delegation** (`Agent-set (delegated: <source>)`, granted strictly from a trusted assignment or repository/user scoped instruction naming target and scope — never `--autonomous`/`Auto` alone, unverified external comments, self-authored records/Tickets, or missing/ambiguous fields, and never overriding North Star owner-retained ends or principles; binds against accidental breaks, revisable by later delegated runs on evidence until ratified, surfaced first in reports and pull requests, marked `stated (delegated)` in *Intended Experience*), and **Unconfirmed** (`Unconfirmed` guess; non-covering, marked `inferred`).
   - `## What must hold` and `## Non-goals` carry split governance: updated in place in the PR diff by authorized feature changes, never silently weakened or deleted unless the authorized Outcome explicitly replaces or removes that promise; unchosen breaks are High/Critical findings in `review-code` and `review-design`, and surviving lines count as `stated` in *Intended Experience*.
3. **Stay-quiet creation and strictly reorganize-only rollout:** `SAVED_GOAL.md` stays unread on bug fixes, wording/spacing tweaks, refactors, drafts, one-offs, and projectless runs, and `setup-project` never backfills `## Goal`, `## What must hold`, or `## Non-goals` for untouched features. Existing recipes carrying prose behavioral rules inside `## How a user reaches it` are reorganized only by moving already-written rules into `## What must hold` / `## Non-goals` without inventing Goals or code-derived contracts.
4. **Surfaces `v51`:** Bump `NORTH_STAR_FORMAT.md` emitted surfaces wording, `setup-project/references/harness/verify.mts` (`--help`) and `create-note.md`, `VERIFICATION_HARNESS.md`, `CHANGES.md` / `changes/v51.md` / `upgrades/v50-to-current.md`, and eval scaffolds (`53-update-offer-from-v50`, `v51` fixtures).

## Alternatives Considered
- **Persist full Manifests in the repository as living specs:** Rejected — Manifests capture finite run deltas, temporary assumptions, and Deliverable slices; keeping them alive conflates task history with standing product truth and creates two competing feature homes beside verification recipes.
- **Allow `--autonomous` or `Auto` to edit `## Goal` freely:** Rejected — violates `security-principles` (**Deny unless positively verified**) and lets execution mode flags silently overwrite person-confirmed product intent.
- **Backfill `## Goal` and `## What must hold` across all existing recipes from source code:** Rejected — turns code accidents into binding promises and violates `product-principles` (**Write the person's own view only on their yes**).

## Consequences

### Positive
- Feature recipes separate durable mission (`## Goal`), standing promises (`## What must hold` / `## Non-goals`), entry points (`## How a user reaches it`), and checks (`## Scenarios`) in one lasting home.
- Autonomous delegated projects can evolve feature goals explicitly and audibly while keeping person-confirmed goals protected by default.
- Reviewers (`review-code`, `review-design`, `audit-ux`) catch unchosen breaks of standing promises without requiring stamped boilerplate in every Manifest.

### Negative
- Projects on `v50` need one surfaces upgrade pass (`v50` → `v51`) to update their context file and `verify.mts` `--help`.
- Three-state `## Goal` rules add nuance to direction blocks and require explicit trust-source verification on every delegated edit.

## Enforced by
partly — `tests/test_shared_blocks.py`, `tests/test_saved_goals.py`, `tests/test_intended_experience.py`, `tests/test_setup_project_versions.py`, `tests/test_verify.py`, and `tests/test_slim_manifest_and_standing_ledger.py` (retargeted for `17.0.0` single-contract Manifests) pin the `v51` digest, shared blocks, 3-state trust boundaries, `verify.mts` `--help`, and `create-note.md` template; live delegation and stay-quiet behavior stays judgment exercised by paired behavior drives in `verification/recipes/{figure-out,review-code}.md`. Success signal: touched feature recipes keep entry points separate from `## What must hold` / `## Non-goals` without unsolicited backfill, delegated goals always carry `Agent-set (delegated: ...)` until ratified, and reviewers catch unchosen breaks of standing promises, read in PR diffs and `review-code` / `review-design` reports.

## Revisit when
Paired drives or real use show agents either inventing code-derived `## What must hold` bloat on routine fixes or failing to distinguish `person-confirmed` from `stated (delegated)` goals, observed in review findings or drive transcripts.

## Source
- Related: 20261226-slim-delta-manifests-and-builtin-do-standing-completion-ledger
- Related: 20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes
- Related: 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals
- Related: 20261205-surfaces-are-judged-against-the-intended-experience-first
- Related: 20261014-one-verification-harness-per-project
- Related: 20261206-every-call-and-finding-brings-the-projects-direction-to-bear
- Related: 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out
