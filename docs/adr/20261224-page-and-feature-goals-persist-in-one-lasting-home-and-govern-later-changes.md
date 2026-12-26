# ADR: Page and feature goals persist in one lasting home and govern later changes

## Status
Accepted; amended by 20261225-role-scoped-direction-blocks-and-disclosed-saved-goals: moves `*What a page or feature is for outlives the work*` from always-inline `SKILL.md` bulk into per-skill standalone `references/SAVED_GOAL.md` behind a shared inline trigger (`SAVED_GOAL_TRIGGER`) that stays unread on bug fixes, wording or spacing tweaks, refactors, drafts, projectless sessions, and projects with nothing people use; amended by 20261226-unify-write-goal-into-define-goal-and-move-outcome-interview-into-figure-out: moves `define`'s `SAVED_GOAL_TRIGGER` into `define/references/MANIFEST.md` while `/define --goal` (`define/references/GOAL.md`) honors saved page and feature goals read-only on fresh or open project requests without writing saved-goal files

## Area
Project context

## Decided by
The user, for the need: a lasting goal for every user-facing page or feature — settled with the person before design, saved next to the thing, and used to hold new work, additions, reworks and reviews, leaving the North Star, decision records and principles skills alone as places for it, with no new skill, no new review pass and no upkeep job. An agent in an unattended run, with no review (under review-tier pull-request delegation), for the rest: the three-tier one-home resolution order, confirmed-by-default unless marked unconfirmed, extending the shared *The project's direction* block and adding the shared *What a page or feature is for outlives the work* block, reconciling `/do`'s recipe updates in place, keeping setup-project surfaces at v49, and the wording, tests and scenarios.

## Context
Before a design, `figure-out`, `define`, and `design` settle with the person what should come of the work: who it is for, what they come away with, what the project gets, what counts as failing, and which aim wins when aims pull apart. That goal belonged only to one piece of work. Once the work landed, its Manifest, investigation log, or chat context went out of sight with it.

When a later session added to, reworked, or removed part of the same page or feature — screen or screenless — nothing led it to what the page or feature was there to do. Each change could satisfy its own narrow request while stripping away pricing disclosures, guarantees, or machine-interface contracts that the project relied on. The North Star states what the whole repository is for, and decision records capture architectural trade-offs; nothing sat between the North Star and a single piece of work.

Paired baseline behavior drives on `4a769a31` (`origin/main`) across made-up projects (`Cedar Books`, `Bramble CLI`, `Pebble Mail`, `Vector Math`) confirmed six concrete misses today:
1. `figure-out` on a new page in a harness project never offered to save the goal in `verification/recipes/gift-cards.md` — it offered `docs/adr/` instead and left zero lasting goal file.
2. `figure-out` on a screenless email rework in a project with no verification harness offered nothing to save, stranding the settled goal in its throwaway log.
3. `define` on a new page encoded a scenario-only verification recipe with no saved `## Goal` and routed durable choices toward `docs/adr/`.
4. `design` on a new page offered nothing to save when unprompted (and when asked what should be saved, misfiled the goal into `docs/adr/` and duplicated it in workflow records while refusing `verification/recipes/gift-cards.md`).
5. `figure-out` on an addition fitting a saved goal did not state which part of the saved goal the addition served.
6. `figure-out` on an addition to an ungoaled page did not state that no saved goal existed before going on.

The same baseline runs also showed that once a `## Goal` already sits in a recipe or `docs/goals/` in a small repo, capable models already catch conflicting requests, unauthorized rewrites, and unconfirmed marks during `figure-out`, `do`, `review-code`, and `review-design`. The design therefore focuses structural additions on settling, persisting to one home, handling work kinds cleanly, and reconciling existing rules in place (`do/references/VERIFICATION.md`, `DIRECTION`, `review-code`, `review-design`, `audit-ux`) so behavior does not rely on one model's temperament.

This sits inside `NORTH_STAR.md`'s *Purpose*: lasting shared understanding so later sessions keep what matters to the people a project serves without relying on memory or repeating settled questions.

## Decision
1. **One lasting plain-file home (three-tier resolution order).** A user-facing page or feature's settled goal — screen or screenless (such as a command or email), holding who it serves, what they come away with, what the project gets, what counts as failing, and which aim wins (never current layout, placement, or internal wiring) — lives in one lasting plain file useful to readers with or without manifest-dev:
   - First, the project's existing goal, product spec, or design doc for that page or feature (updated in place; never copied or duplicated into a second home).
   - Else, where the project keeps recipes, that page or feature's own recipe under `## Goal` (one goal per page or feature where a recipe covers several; link to the one home where several recipes share one; never in a whole-tree `suite` recipe; omit nonexistent paths from `covers:` until the page or feature exists so `verify check` passes, with later `/define` and `/do` runs attaching `covers:` and scenarios to that same file).
   - Else, a plain file under `docs/goals/` naming the paths or surfaces it covers.
   - Never save a page or feature goal as a North Star entry, a decision record, or a project principle.
   - In `no-repo-writes` and `private` modes (`setup-project/references/PRIVATE_SURFACES.md`), zero goal files are written inside the repository: `private` routes to `~/.manifest-dev/projects/<repo-key>/docs/goals/` (yielding silently to committed repository goals), and `no-repo-writes` returns the exact text in the Read/digest/report.

2. **Shared direction and work-kind rules across existing skills (no new skill, review pass, or upkeep job).**
   - Extend the shared `*The project's direction*` block (`DIRECTION`, carried by all 21 deciding/judging skills) to include confirmed saved page and feature goals. A goal saved in a document written for the project's makers counts as confirmed unless explicitly marked unconfirmed. A confirmed saved goal changes only on a person's explicit yes to its exact revised text (or their yes to retiring the whole page or feature); an unconfirmed one stays a non-covering guess, and outside a review the next session with a person working on it asks whether to confirm or revise it.
   - Add one concise shared block, `*What a page or feature is for outlives the work*` (`SAVED_GOAL`), across `figure-out/SKILL.md`, `define/SKILL.md`, and `design/SKILL.md` (pinned in `tests/test_shared_blocks.py`), specifying the one-home rule, the four work kinds (new or ungoaled rework settles before designing and saves on person's yes — unattended proposes in report, never writes confirmed; rework with goal starts from it, asks at most whether it still holds, and names every removed/hidden/moved item and what people lose; addition names which part it serves or states none exists and goes on without waiting; removal states what the goal loses), and the stay-quiet exclusions (bug fix, wording/spacing tweak, refactor, disposable draft/throwaway work, projectless session, project with nothing people use, never backfilling untouched pages).
   - Extend `figure-out/references/WITH_DOCS.md` (beside the accepted principles-skill write carve-out, keeping the five-exceptions no-branch sentence intact), `define/SKILL.md` + `tasks/{UI,FEATURE}.md` + `references/REVIEW.md`, `design/SKILL.md` (standalone sessions only), `do/SKILL.md` + `do/references/VERIFICATION.md` (reconciling routine recipe updates in place so `## Goal` is never rewritten or deleted to fit a change), `done/SKILL.md`, `review-design/SKILL.md`, `review-code/SKILL.md` + `references/change-intent.md`, `audit-ux/SKILL.md` (aligning its closing offer and `stated`/`inferred` rules), `write-goal/SKILL.md`, `ticket-up/SKILL.md`, and non-emitted `setup-project/references/{VERIFICATION_HARNESS,PRIVATE_SURFACES}.md` (explicitly barring `setup-project` from backfilling `## Goal` on existing pages).
   - Update `CONTEXT.md` (*Recipe* and *Intended Experience*) and sync `manifest-dev-help/references/GLOSSARY.md` fingerprints and STE limits in the same change.

3. **Keep setup-project surfaces at v49.** Do not bump the emitted surfaces templates (`NORTH_STAR_FORMAT.md` / `harness/recipes/create-note.md`) to v50: adding page-goal text to every repository's resident context file would tax projects with nothing people use and trigger upgrade churn across all v49 repositories without plain-agent (`--no-plugins`) evidence that the context file needs it.

## Alternatives Considered
- **Bump setup-project surfaces to v50 and add saved-goal lines to emitted context files and recipe templates:** Rejected for now. Taxes every project (including internal libraries with nothing people use), triggers migration churn across every v49 repo, and lacks `--no-plugins` plain-agent drive evidence showing the extra resident context-file bulk pays for itself.
- **Create a dedicated saved-goals skill, pre-code concept check, or separate review pass:** Rejected. Explicitly ruled out by `20261211-rejected-a-principles-review-pass-a-pre-code-concept-check-a-strain-callout-and-a-required-ci-check`; extending existing direction, outcome, verification, and review owners reaches every workflow without new machinery or extra passes.
- **Store page and feature goals in `NORTH_STAR.md`, `docs/adr/`, or principles skills:** Rejected. Each holds a distinct level of direction (whole-project standing ends, architectural trade-offs, area craft rules); baseline drives confirmed that without an explicit home, models misfile page goals into `docs/adr/`.
- **Always save into `docs/goals/` even in harness projects:** Rejected. Projects with a verification harness already route every change to its touched recipes via `verify affected`, so keeping `## Goal` in the page or feature's own recipe meets later sessions where they already look while `docs/goals/` covers projects with no harness or existing spec/design doc.
- **Write unattended guesses directly to disk marked `Unconfirmed`:** Rejected in favor of carrying proposed goals in the Read/report/PR and writing repository goal files only on a person's yes (while still handling any pre-existing file marked `Unconfirmed` as a non-covering guess). Avoids unsolicited commits of inferred intent while preserving the safe contract when an unconfirmed file already exists.

## Consequences

### Positive
- Settled user-facing page and feature goals outlive Manifests, logs, and chat sessions in one plain-file home useful to contributors with or without manifest-dev.
- Works identically for screen and screenless features (CLIs, emails) and for projects with or without a verification harness.
- Eliminates the baseline pattern where `figure-out`, `define`, and `design` either lost settled goals or misfiled them into `docs/adr/`.
- Protects confirmed `## Goal` sections explicitly during `/do`'s routine recipe updates and binds them at High/Critical in `review-code` and `review-design` without adding a new review pass.
- Stay-quiet controls show zero added ceremony and zero measurable wall-time drag on ordinary bug fixes, spacing tweaks, throwaway drafts, and internal libraries.

### Negative
- Adds ~75 words to `*The project's direction*` across its 21 carrier skills and ~220 words (`SAVED_GOAL`) to `figure-out`, `define`, and `design`.
- Without a v50 context-file addition, agents running completely without manifest-dev in a no-harness repository only discover `docs/goals/` if they scan `docs/` (though paired baseline drives showed modern agents already do so on small-to-medium repos; if field use shows plain-agent misses, a targeted surfaces update can be measured with `--no-plugins` drives later).

## Enforced by
partly — `tests/test_shared_blocks.py` (pins the three role-scoped `*The project's direction*` blocks across all 21 carriers, `SAVED_GOAL_TRIGGER` across `figure-out/SKILL.md`, `define/references/MANIFEST.md`, and `design/SKILL.md`, and `SAVED_GOAL` across their standalone `references/SAVED_GOAL.md` files), `tests/test_intended_experience.py` (pins confirmed-stated vs unconfirmed-inferred marking across `review-design` and `audit-ux`), `tests/test_saved_goals.py` (pins structural trigger disclosure, standalone `SAVED_GOAL.md` references, one-home, confirmation, recipe-goal protection, review-binding, private/no-repo-writes routing, and stay-quiet rules across source and Codex copies), `tests/test_manifest_dev_help_skill.py` (pins `CONTEXT.md` and `GLOSSARY.md` parity for *Recipe* and *Intended Experience*), and paired behavior-drive scenarios in `verification/recipes/{figure-out,define,define-goal,design,do,review-design,review-code}.md`; whether a model judges a specific change as conflicting with a saved goal stays judgment.

## Source
- Issue: https://github.com/doodledood/manifest-dev/issues/575
- Amends: 20261206-every-call-and-finding-brings-the-projects-direction-to-bear, 20261205-surfaces-are-judged-against-the-intended-experience-first, 20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way, 20261014-one-verification-harness-per-project, 20261208-private-per-repo-surfaces-live-out-of-repo-under-canonical-repo-key
- Related: 20261211-rejected-a-principles-review-pass-a-pre-code-concept-check-a-strain-callout-and-a-required-ci-check
