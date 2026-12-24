# ADR: Starter principles add strategy, commercial, and operations sets and trim attention load across existing sets (surfaces v42)

## Status
Accepted — amended by 20261217-starter-principles-coherence-triggers-and-method-cleanup-surfaces-v43: moves **Isolate core paths from peripheral dependency failures** to `architecture.md`, removes `autoscaler` and unqualified `queue` from **Bound data-driven work** and **Shed excess load explicitly**, gates visual-only `design.md` lines behind `the project renders visual surfaces`, reconciles switching-risk framing and low-N live qualitative bets, and retires five generic lines in surfaces v43; amended by 20261220-user-level-working-practice-triggers-wrapper-audit-and-migration-deletion-surfaces-v45: widens `working-practice.md`'s **Delete and simplify before optimizing or automating.** in place to cover replacing and migrating alongside speeding up, scaling, or automating in surfaces v45; amended by 20261221-starter-principles-dependency-minimization-polling-gate-and-workarounds-surfaces-v46: adds **Minimize avoidable external dependencies.** and reconciles **Make non-build moves and inaction compete equally.** (`bounded manual step`, `permanent code ownership cost`) in `strategy.md` in surfaces v46; amended by 20261223-the-starter-design-line-decides-look-and-flow-in-the-open-surfaces-v47: the default side of the look-and-flow choice in `design.md` becomes **Decide look and flow in the open.** in surfaces v47; amended by 20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48: that default side is **Show rendered options for look and flow.** again, with new wording, in surfaces v48; amended by 20261224-match-decision-rule-to-payoff-shape-and-tighten-figure-out-assumptions-surfaces-v50: adds **Match the decision rule to the payoff shape.** to `strategy.md` in surfaces v50

## Area
Project context

## Decided by
The user, for the three new set-gated starter areas, the additions, sharpenings, merges, moves,
re-gates, and retirements across the nine existing starter sets, keeping the four held user-ruled
lines unchanged, and narrowing the 2026-12-11 rejection on settings. An agent in an unattended
run, with no review by a person, for the upgrade guide, verification fixture updates, test
projects, and drive scenarios.

## Context
Setup offered nine starter-principles sets totaling 140 entries, 92 of them unconditional
always-loaded lines. Every principle in a project's skills competes for attention when a session
loads that area, and two gaps showed up side by side:

- **High-signal gaps in existing and adjacent areas.** Projects operating live products or making
  hard-to-reverse bets lacked set-gated starter principles for strategy, commercial economics, and
  operations. Inside the nine existing sets, concrete failure classes also remained uncovered:
  public-interface and delivery boundaries, external calls inside locks or transactions, internal
  mocking in tests, untrusted path and URL confinement, real baselines and raw-input floors,
  deleting before optimizing, incentive-aligned product rules, faithful data visuals, and preserved
  view state.
- **Attention drag from redundant, overlapping, and over-broad lines.** Several existing entries
  repeated rules carried by neighbors (for example, **Reshape resisting code first** beside
  **Take the smallest sound diff**, **Make defaults work out of the box** beside **Cut steps and
  gates ahead of value**, **Keep recovery guidance where the error happened** beside **Answer
  every action and state**, and overlapping instruction-reconciliation and observable-input rules
  in `agent.md`), or stayed unconditional even when their concern only applied to a subset of
  projects (such as test-writing lines on projects without automated tests, or log-secret rules
  on projects holding no secrets or private data).

All four user-held starter lines (**Fix design problems at their source**, **Automate repetitive
work**, **Keep security usable**, and the **Size by demand / fixed cycle** choice) were kept
intact. One agent-decided record from v38 (`20261213-prefer-proven-domain-models`) was reopened
and superseded because **Widen or compose before adding concepts** and **Start from the domain
rules** carry the underlying architectural restraint with less prompt bulk.

## Decision
Ship surfaces `v42` with three new set-gated starter sets and an attention-budget overhaul across
all nine existing sets (`140` entries / `92` unconditional → `135` entries / `77` unconditional
across the nine existing sets, `-16%` always-loaded load, plus `16` set-gated entries across the
three new sets). The exact lines live in `setup-project/references/starter-principles/`.

- **Three new set-gated areas** added to `PRINCIPLES_SKILLS.md`:
  - `strategy.md` (`strategy-principles`, 6 lines): **Reconstruct the other side's reason before
    calling it wrong**, **Relieve the binding constraint first**, **Rule out ruin before weighing
    upside**, **Make non-build moves and inaction compete equally**, **Anchor projections to
    outside base rates**, and **Model counterparty incentives and responses**.
  - `commercial.md` (`commercial-principles`, 5 lines: 2 unconditional, 3 conditional): **Prove
    retention before scaling acquisition**, **Validate demand with real commitment**, **Address
    status-quo habit and switching friction in offers**, **Align pricing with customer value and
    unit cost**, and **Keep leaving as direct as joining**.
  - `operations.md` (`operations-principles`, 5 lines: 3 unconditional, 2 conditional): **Alert on
    user-impacting symptoms with a clear action**, **Monitor expected work completing, not just
    errors thrown**, **Isolate core paths from peripheral dependency failures**, **Stabilize live
    impact before diagnosing root cause**, and **Shed excess load explicitly**.
- **Nine existing sets** (`architecture.md`, `code.md`, `security.md`, `evaluation.md`,
  `agent.md`, `working-practice.md`, `product.md`, `design.md`, `writing.md`):
  - Add 12 high-delta lines (public-interface boundaries, external calls outside locks/transactions,
    domain logic out of delivery entry points, real collaborators in tests, path and URL
    confinement, real baseline, raw-input floor, delete/simplify before optimizing or automating,
    rule/incentive alignment, faithful data visuals, and preserved view state).
  - Merge overlapping pairs in place (release/migration recovery, instruction editing +
    reconciliation + examples, observable + empty/absent inputs, finish line + abort exit,
    defaults + cut steps/gates, answer actions + in-place recovery guidance, and timeless living
    docs), and fold cross-store durable intent, bounded queries/caches, startup config parsing,
    end-to-end task cost/time, exact settings, and kill/revisit triggers into their owning lines.
  - Move the look-and-flow choice from `working-practice.md` into `design.md` (unconditional under
    design's `Offered when`).
  - Re-gate conditional lines in `architecture.md`, `code.md`, `security.md`, `product.md`, and
    `design.md` behind explicit `Only where` applicability conditions.
  - Retire redundant or low-yield generic entries (**Prefer proven domain models**, **Reshape
    resisting code first**, **Keep modules deep**, **Pair negative tests with positive ones**,
    **Match the acceptance bar to the goal**, **Measure end-to-end task totals**, **Keep raw
    outputs and settings**, **Make prompt examples obey every rule**, **Hand back state clearly on
    pause or failure**, **Ship fewer things complete**, **Reserve interruptions for needed
    decisions**, and the **Keep task tools calm / Give return surfaces felt pull** choice).

This narrows `20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines`
(and its repeat in `20261213-count-the-work-a-cut-shifts-to-users`) only for folding exact
settings into **Pin subject, judge, and setting versions** after retiring **Keep raw outputs and
settings**. Pinning tool and config revisions across arms remains rejected as covered by
**Isolate one change per comparison**.

## Alternatives Considered
- **Add the new principles without pruning existing sets** — rejected: growing the nine existing
  sets from 140 to 161 entries would dilute attention across every loaded area.
- **Add `data-principles`, `collaboration`, `standalone research`, `support`, or `finance` starter
  sets** — rejected: either covered by existing areas (`architecture`, `evaluation`, `security`,
  `strategy`, `commercial`) or too niche to justify permanent starter-set upkeep.
- **Bundle a prevailing-practice reconstruction probe into `figure-out/tasks/RESEARCH.md` in the
  same change** — deferred: adding a probe to `figure-out`'s conditional research task file
  requires its own paired catch/stay-quiet drive evidence before shipping.
- **Keep Prefer proven domain models alongside Widen or compose before adding concepts** —
  rejected: the overlapping architecture line added permanent context cost for marginal lift.

## Consequences

### Positive
- Always-loaded unconditional lines across the nine existing starter sets drop by 16% (`92 → 77`)
  while closing concrete failure modes across architecture, code, security, evaluation, agent
  behavior, working practice, product, design, and writing.
- Strategy, commercial, and operations principles ship strictly set-gated so non-matching projects
  pay zero attention cost.
- Root-cause questioning, questioning requirements, and clean architectural boundaries are
  preserved and reinforced across the updated sets.

### Negative
- Projects upgrading from `v41` review a broader batch of in-place merges, sharpenings, and
  optional generic-line prunings, plus up to three new set-gated area offers.
- Cutting **Reshape resisting code first** relies on **Take the smallest sound diff** (*"including
  any root cause, sibling fixes and reshaping owed"*) to carry pre-change refactoring; behavior
  drives measure whether any reader shifts on tangled-code cases.
- Because `security.md` now has zero unconditional lines, projects adopting `security-principles`
  always select lines through matching `Only where` conditions rather than receiving a default line.

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks every starter set's shape;
`tests/test_starter_principles.py::test_the_method_names_exactly_the_sets_on_disk` checks
`PRINCIPLES_SKILLS.md` table parity;
`tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits` pins
the emitted digest to `v42`;
`tests/test_starter_lines_fixtures.py::test_the_deciding_project_holds_every_line_of_its_revision`
checks dynamic per-revision area loading. Behavioral reading, `v41` → `v42` updating, and
`Offered when` gating stay judgment, driven on demand by `verification/recipes/setup-project.md`.

## Revisit when
Adopting projects repeatedly restore one of the retired generic lines, report conflicts between
added `v42` lines and existing ones, or find the three new `Offered when` triggers firing on
non-matching projects (read in `doodledood/manifest-dev` GitHub Issues and drive records).

## Source
- Supersedes 20261213-prefer-proven-domain-models
- Narrows 20261211-rejected-starter-principles-proposals-already-covered-by-existing-lines only
  for folding exact settings into Pin subject, judge, and setting versions after cutting Keep raw
  outputs and settings; same narrowing reaches 20261213-count-the-work-a-cut-shifts-to-users.
- Amends 20261118-starter-principles-ship-as-sets-a-project-owns,
  20261202-interaction-and-error-proofing-guidance-across-starter-principles-and-skills,
  20261202-visual-hierarchy-de-emphasis-destructive-restraint-and-ui-craft-defaults,
  20261203-starter-principles-fit-pass-and-concern-ownership,
  20261206-evaluation-and-agent-starter-principles-widen-surfaces-v31,
  20261207-starter-principles-pstack-fit-pass-handles-and-concrete-citation-surfaces-v32, and
  20261211-starter-principles-take-the-owners-verdicts-on-issue-494.
- Related: 20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41
