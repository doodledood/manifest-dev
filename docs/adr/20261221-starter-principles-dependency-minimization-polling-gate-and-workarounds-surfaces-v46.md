# ADR: Starter principles add dependency-minimization lines, recurring-run change-check gate, and workaround root-cause sharpening (surfaces v46)

## Status
Accepted

## Area
Project context

## Decided by
The user, for all four scope and content rulings plus the standing downstream rollout rule: (1) shipping the targeted `v46` dependency-minimization additions and sharpenings across `architecture.md`, `strategy.md`, and `working-practice.md` verbatim; (2) including the conditional recurring-run deterministic change-check polling line in `agent.md` over the investigation's recommendation against adding it; (3) adding `or workarounds` to **Solve problems at their source.** in `working-practice.md`; (4) keeping personal user-level principles customization outside this repository change; and (5) establishing the standing post-merge downstream upgrade rule (whenever `manifest-dev` surfaces upgrade and merge, downstream surfaces upgrade afterward in order while preserving custom personal lines). An agent in an unattended run, with no review, under the user's explicit `/auto` execution delegation, for the `v45 → v46` release mechanics (`CHANGES.md`, `changes/v46.md`, `upgrades/v45-to-current.md`, `NORTH_STAR_FORMAT.md`, plugin version `15.58.0`, packaging sync, eval scaffold moves), pinning property tests, paired behavior-drive cases, and applying the applicable `v46` changes to this repository's own project principles skills.

## Context
A review of `manifest-dev`'s shipped starter principles against dependency-minimization failure modes surfaced five distinct gaps across architecture, strategy, working practice, and agent behavior:

1. **Vendor-console and proprietary-store stranding (`architecture.md`).** Existing architecture lines governed concern ownership and earning standing mechanisms, but none required keeping canonical project data, business rules, and core configuration in project-owned sources or standard exportable formats rather than vendor-proprietary stores or hand-configured consoles.
2. **Avoidable external platform, gatekeeper, and partner bets (`strategy.md`).** `strategy.md` covered counterparty incentives and ruin prevention, but had no principle favoring self-contained strategies and products over avoidable outside platforms, gatekeepers, partners, or recurring external handoffs.
3. **Under-priced manual upkeep and external dependency drag (`working-practice.md` and `strategy.md`).** **Price ownership cost, not build effort.** listed only ongoing code/UI surface, bug surface, and test drag, omitting recurring manual upkeep and external or cross-party dependencies. Meanwhile, `strategy.md`'s **Make non-build moves and inaction compete equally.** listed `"a manual step"` as avoiding `"permanent ownership cost"`, which collided with pricing recurring manual toil unless narrowed to `"a bounded manual step"` avoiding `"permanent code ownership cost"`.
4. **Standard-library fit and external lock-in in standing-mechanism checks (`architecture.md`).** **Earn new standing mechanisms.** checked whether `"existing parts"` could fill a gap and listed ongoing state, cost, and cognitive load without naming `"the standard library"` or `"external lock-in"`.
5. **Unchecked recurring model polling (`agent.md`) and recurring workarounds (`working-practice.md`).** Scheduled model loops repeatedly polled unchanged state when cheap deterministic checks (hashes, cursors, timestamps, or diffs) could gate invocation, and **Solve problems at their source.** named `"recurring problems"` without explicitly naming `"recurring problems or workarounds"`.

The investigation recommended shipping the first four changes and skipping the `agent.md` polling line as narrower than a general starter line. The owner reviewed all recommendations and ruled four decisions: (1) approve the targeted `v46` dependency-minimization changes across `architecture.md`, `strategy.md`, and `working-practice.md` verbatim; (2) include the conditional `agent.md` deterministic change-check polling line because recurring model polling wastes runs and invites spurious actions; (3) add `"or workarounds"` to **Solve problems at their source.**; and (4) keep user-level personal principles customization out of this repository change.

This sits inside `NORTH_STAR.md`'s *Purpose*: keeping project direction and principles clear enough that sessions avoid lock-in, recurring toil, and wasteful loops without repeated human steering.

## Decision
Ship `surfaces v46` (`manifest-dev` `15.58.0`) across the four starter-principles sets, release mechanics, eval fixtures, property tests, behavior drives, and this repository's own project surfaces:

- **`starter-principles/architecture.md`:**
  - Add conditional **Keep canonical data and rules portable.** (`Only where external platforms or third-party vendors hold canonical project data, business rules, or core configuration:`) after **Earn new standing mechanisms.**, yielding when the platform is the committed target ecosystem, a chosen native capability has a documented export path, or the state rebuilds from project inputs.
  - Sharpen **Earn new standing mechanisms.** in place (`a gap existing parts cannot fill` → `a gap the standard library and existing parts cannot fill`; `each adds ongoing state, cost, and cognitive load` → `each adds ongoing state, cost, cognitive load, or external lock-in`).
- **`starter-principles/strategy.md`:**
  - Add **Minimize avoidable external dependencies.** preferring self-contained strategies and products over outside platforms, gatekeepers, partners, or recurring external handoffs, yielding for a bounded temporary test or when the external party provides leverage, distribution, capability, or required authority a self-contained path cannot match, with the exit cost or fallback named.
  - Reconcile **Make non-build moves and inaction compete equally.** in place (`a manual step` → `a bounded manual step`; `without permanent ownership cost` → `without permanent code ownership cost`).
- **`starter-principles/working-practice.md`:**
  - Sharpen **Price ownership cost, not build effort.** in place to add `recurring manual upkeep, and external or cross-party dependencies` to the ownership-cost list and state that `skipping a sound fix or accepting recurring manual toil and external dependencies compounds ongoing drag`.
  - Sharpen **Solve problems at their source.** in place (`Fix recurring problems` → `Fix recurring problems or workarounds`).
- **`starter-principles/agent.md`:**
  - Add conditional **Gate recurring model runs on deterministic change checks.** (`Only where a scheduled or recurring model run checks state for changes:`) after **Put meaning in prompts, exact rules in code.**, yielding when no deterministic signal separates meaningful change from noise or when the run is rare enough that maintaining change-detection state costs more than running it.
- **Release mechanics and eval fixtures:** add `changes/v46.md` with its emitted digest, append `v46` to `CHANGES.md`, advance `NORTH_STAR_FORMAT.md` to `v46`, add `upgrades/v45-to-current.md`, move the seven current-setup eval scaffolds to `v46`, replace `53-update-offer-from-v44` with `53-update-offer-from-v45` (graded on offering Shelfnote only **Earn new standing mechanisms.** while staying quiet on both conditional lines and declined/absent areas), bump `manifest-dev` to `15.58.0`, and sync multi-host packaging via `python3 scripts/sync_dist.py`.
- **This repository's own project surfaces:** advance `CLAUDE.md` to `<!-- setup-project surfaces v46 -->` and adopt applicable `v46` lines into `.claude/skills/{architecture,strategy,working-practice,prompt}-principles/SKILL.md` (preserving `interface surface` in `working-practice-principles`, mapping `agent` by purpose to `prompt-principles` without `Only where` prefix because `manifest-dev` ships scheduled/recurring state-checking prompts such as `orchestrate`, `babysit-pr`, `review-pr`, and `poll-slack`, and omitting conditional **Keep canonical data and rules portable.** from `architecture-principles` because `manifest-dev` keeps all canonical data, rules, and configuration in git).
- **Standing post-merge downstream upgrade rule:** whenever a `manifest-dev` surfaces upgrade merges, downstream surfaces are upgraded afterward in order rather than relying on session memory: (1) refresh user-level personal principles installs first via `/setup-project --user`, preserving customized personal lines with zero repository writes; (2) run `/setup-project` across downstream repositories carrying `manifest-dev` surfaces so they adopt the new surfaces version. No downstream repositories are modified inside the `manifest-dev` release PR itself.
- **Out of scope:** personal user-level principles customization and downstream repository upgrades stay outside this repository change.

## Alternatives Considered
- **Omit the `agent.md` deterministic polling gate (investigation recommendation):** rejected by the owner — recurring scheduled model runs over unchanged state are a high-waste failure mode, and `Only where` gating keeps projects without recurring state checks unaffected.
- **Leave **Solve problems at their source.** on `"recurring problems"` alone:** rejected by the owner — teams routinely normalize repeated local workarounds without calling them "problems"; naming `"or workarounds"` directly addresses that blind spot with two words.
- **Broaden `working-practice.md` ownership cost without reconciling `strategy.md`'s `"a manual step"`:** rejected — leaving `strategy.md` asserting manual steps carry no permanent ownership cost would directly contradict pricing recurring manual upkeep in `working-practice.md`.
- **Add unconditional vendor-portability rules without ecosystem/export yields:** rejected — over-triggers against committed target ecosystems (such as native iOS APIs), well-supported vendors with documented exports (such as Stripe or Auth0), and standard databases such as PostgreSQL.

## Consequences

### Positive
- Projects receive explicit, yield-bounded guidance against vendor-console stranding, avoidable gatekeeper bets, hidden recurring manual/external ownership drag, wasteful scheduled model polling, and repeated local workarounds.
- Both new high-specificity lines (**Keep canonical data and rules portable.** and **Gate recurring model runs on deterministic change checks.**) carry `Only where` gates so non-matching projects pay zero attention cost.
- `strategy.md` and `working-practice.md` stay mutually consistent on bounded manual steps versus recurring manual toil.

### Negative
- Projects at `v45` keeping `architecture`, `strategy`, `working-practice`, or `agent` skills receive one targeted `v46` upgrade offer batch across their matching areas.
- Total lines across the twelve starter sets grow by three (one unconditional in `strategy.md` and two `Only where`-gated lines in `architecture.md` and `agent.md`).

## Enforced by
partly — `tests/test_principles_skills.py::test_v46_dependency_minimization_starter_principles_and_upgrade_are_pinned`, `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`, `tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits`, `tests/test_adr_index.py::test_adr_index_equals_a_rebuild_from_the_records`, and `scripts/sync_dist.py --check` enforce starter-line shape, verbatim clauses across source and `dist/codex`, `v46` emitted digest, upgrade-guide segmentation, and ADR index parity. Behavioral catch/stay-quiet judgment and `v45 → v46` update filtering stay judgment, checked on demand by pre-registered host-owned general-agent drives in `verification/recipes/setup-project.md` and `verification/recipes/figure-out.md`.

## Revisit when
Paired reading drives or adopting projects repeatedly misfire on yield boundaries (for example, rejecting Stripe/Auth0 with documented export, committed native ecosystems, Paddle MoR, frontier LLMs, normal teammate PR review, or rare scheduled runs, or pitching speculative database wrappers) or repeatedly strike one of the new `v46` lines (read in `doodledood/manifest-dev` GitHub Issues and drive records in `verification/recipes/setup-project.md`).

## Source
- Session: owner rulings on starter-principles dependency-minimization review, 2026-12-21.
- Amends 20261203-starter-principles-fit-pass-and-concern-ownership
- Amends 20261205-design-and-working-practice-starters-solve-a-problem-where-it-comes-from
- Amends 20261211-starter-principles-take-the-owners-verdicts-on-issue-494
- Amends 20261213-check-for-other-misplaced-responsibilities
- Amends 20261215-judge-standing-mechanisms-by-the-existing-owners-purpose
- Amends 20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42
- Related: 20261118-starter-principles-ship-as-sets-a-project-owns, 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43, 20261220-user-level-working-practice-triggers-wrapper-audit-and-migration-deletion-surfaces-v45
