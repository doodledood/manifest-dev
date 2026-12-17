# ADR: Starter principles resolve cross-set contradictions, trigger gaps, and method flaws (surfaces v43)

## Status
Accepted

## Area
Project context

## Decided by
The user ruled that root-cause questioning, requirement questioning (including on non-product
work), and clean architectural boundaries remain strong, and explicitly delegated the audited
principles-coherence cleanup and its judgment calls (including narrowing the user-held design-source
and issue #494 records). An agent in an unattended run under that explicit delegation (bounded by
the independent principles audit, the standing values above, and leaving `NORTH_STAR.md` and the
shared `*The project's direction*` block unchanged), with no personal review of the final record,
decided the exact starter-set edits, moves, re-gates, retirements, `PRINCIPLES_SKILLS.md` method
and wrapper updates, `v43` upgrade guide, property tests, and behavior drive scenarios.

## Context
An end-to-end coherence audit of the `v42` shipped starter corpus (`12` sets, `151` lines) and
`PRINCIPLES_SKILLS.md` surfaced four classes of defects that weakened review authority and wasted
attention:

- **Cross-set contradictions and leaky yields.** `Bound data-driven work` and `Shed excess load
  explicitly` exempted `"autoscaler"` and unqualified `"queue"`, colliding with spend caps and
  backpressure because autoscalers scale cost rather than bounding load. `agent.md`'s routine
  catch-and-quiet smoke check collided with `evaluation.md`'s unconditional pre-registration,
  real-baseline, power, and held-out bars. `Grant least privilege`'s sandbox yield omitted real
  data, secrets, and external network access. `Guard irreversible actions outside the model`
  appeared to conflict with explicit advance delegation unless checked in code or host permissions.
  `Use one term per concept` named `code` alongside UI and docs, conflicting with keeping internal
  plumbing out of user vocabulary. `Verify the gap and noise floor before acting` trapped
  low-volume live products with no statistically powered baseline. `Explain through form before
  prose` conflicted with `commercial.md`'s switching-risk offer framing.
- **Trigger holes and non-UI leaks.** `security.md`'s `Offered when` omitted installing third-party
  packages, plugins, skills, or tool servers, making **Vet what runs with your access** unreachable
  for non-auth CLI or library projects. Conversely, `design.md`'s three visual-surface lines
  (look-and-flow choice, **Build accessible visual surfaces**, and **Inspect real renders against
  worst real content**) remained unconditional under an `Offered when` that includes plain CLI
  messages and text documents.
- **Method and wrapper flaws.** The closing fresh-start check in `*The shape*`, `*User-level
  shape*`, and `figure-out/SKILL.md` exempted `small, local or reversible calls` (the `or`
  inadvertently exempted substantive reversible designs), lacked explicit multi-skill combination
  and self-graded fallback wording when no isolated context exists, and lacked pointer-timing
  guidance. `PRINCIPLES_SKILLS.md` contradicted itself between always-loaded `working-practice`
  skills and *Where content goes*, allowed 3-area rubber-stamp setup batches (often 35–50 lines per
  turn), encouraged mega-bullet stacking under *With skills already in place* and *Sharpen before
  adding*, and packed the entire review contract into a single 460-word paragraph.
- **Misplaced or low-signal lines.** **Isolate core paths from peripheral dependency failures**
  belonged to system boundaries in `architecture.md` rather than `operations.md`; the pass-through
  layer choice belonged in `architecture.md` beside delivery boundaries while the pure-logic choice
  belonged in `code.md` beside narrow mutable state. Five generic lines (**Use vetted security
  primitives**, **Start from the domain rules**, **Never claim what is not true**, **Fix design
  problems at their source**, and **Explain systems as a problem-driven progression**) either
  restated stronger neighbors, failed the review-obligation bar, or duplicated working-practice's
  cross-cutting **Solve problems at their source**.

## Decision
Ship surfaces `v43` (`12` sets, `146` lines) resolving each class at its source while leaving
`NORTH_STAR.md`, the shared `*The project's direction*` block, and `When someone asks...`
(`showing the line as it would read if it moved`) untouched:

- **Method and wrapper (`PRINCIPLES_SKILLS.md` and `figure-out/SKILL.md`):**
  - Add one-concern / one-clean-yield discipline and the review-obligation bar to *What a line must
    be*, tighten `Edit rule:` accordingly, prohibit stacking unrelated concerns or partial yields in
    *With skills already in place* and *Sharpen before adding*, and include retiring prose lines now
    enforced by checks in *Prune on contact*. Note explicitly in `changes/v43.md` and
    `upgrades/v42-to-current.md` that the fit-pass edit refines offer presentation only without
    widening held/lacked coverage, so projects fitted at `v42` do not re-audit untouched areas.
  - Update the closing fresh-start check in *The shape* and *User-level shape* to check across all
    loaded principles skills together, state the cold line-by-line self-check labeled `self-graded`
    fallback where no isolated context is available, and tighten `small, local or reversible calls`
    to `small, local, reversible calls` (swept into `figure-out/SKILL.md` and affected recipes).
  - Add pointer-timing guidance below the pointer template (naming concrete scoping moments such as
    loading `strategy-principles` before scoping a new initiative or capability).
  - Resolve *Where content goes* into the three-way split matching
    `20261118-starter-principles-ship-as-sets-a-project-owns` (few read-only-needed lines in the
    context file; change-making rules in `working-practice-principles`; single-area rules in
    `<area>-principles`), and reconcile `figure-out/references/WITH_DOCS.md` and
    `figure-out/references/TASTE.md` with the same three-way split.
  - Cap interactive setup offer batches at one large area, or up to two small areas totaling at
    most about fifteen lines per turn (unless asked for more or answered in advance).
  - Separate attended vs. unattended conflict handling and structure the review contract in *Using
    one* into scannable bullets without altering any pinned review obligation.
- **Starter-set coherence, triggers, moves, and retirements (`starter-principles/*.md`):**
  - `security.md`: widen `Offered when` to cover installing packages, plugins, skills, or tool
    servers made by others and drop `"handles authentication or cryptography"`; sharpen **Keep
    secrets out of code and rotatable** → **Keep secrets out of source and client bundles** (runtime
    per-environment loading rotating without code changes); retire **Use vetted security primitives**.
  - `architecture.md` / `code.md` / `operations.md`: move **Isolate core paths from peripheral
    dependency failures** from `operations.md` to `architecture.md` gated on core paths calling
    peripheral external dependencies; swap the pass-through-layers choice into `architecture.md`
    (beside **Keep domain logic out of delivery entry points**) and the pure-logic choice into
    `code.md` (keeping its `Only where` gate); remove `"autoscaler"` and unqualified `"queue"` from
    **Bound data-driven work** and **Shed excess load explicitly** (requiring an explicit verified
    semaphore, bounded queue, or gateway limit, without waiving backpressure on spend); retire
    **Start from the domain rules**.
  - `agent.md`: require no real data, secrets, or external network access in **Grant least
    privilege**'s sandbox yield; clarify **Guard irreversible actions outside the model** (keeping
    `Holds without a yield.`) so the external check covers a person's confirmation or a code or
    host-permission check enforcing explicit advance delegation and its bounds.
  - `evaluation.md`: add strictly bounded low-stakes, easily reverted smoke-check yields (claiming
    no measured, comparative, or proven gain) to **Pre-register the decision rule**, **Measure
    against a real baseline**, **Report run count, spread, and power**, and **Score on held-out
    data** (preserving pre-run agreement for other small-sample calls and keeping high-stakes guards
    intact).
  - `product.md`: retire **Never claim what is not true**; tighten **Cut steps and gates ahead of
    value** (`steps required to choose or verify what follows`); add a low-volume live qualitative
    yield to **Verify the gap and noise floor before acting** when sample sizes cannot clear
    statistical noise and direct qualitative evidence grounds the move as an explicit bet.
  - `design.md`: retire **Fix design problems at their source** (covered by working practice's
    **Solve problems at their source**); add offer or pricing framing addressing switching risk to
    **Explain through form before prose**'s yield; clarify `consequential` irreversible acts in
    **Use undo for reversible acts, specific confirmation for irreversible ones**; gate the
    look-and-flow choice, **Build accessible visual surfaces**, and **Inspect real renders against
    worst real content** behind `Only where the project renders visual surfaces:`.
  - `writing.md`: scope **Use one term per concept** to user-facing surfaces and docs (dropping
    `code`); retire **Explain systems as a problem-driven progression**.
  - `working-practice.md`, `strategy.md`, and `commercial.md` stay unchanged.

## Alternatives Considered
- **Soften `When someone asks...` and the shared `*The project's direction*` block to ask moved-or-exception without showing a drafted replacement line** — rejected: breaks existing `plain-steer` and `principle-steered-against` behavior drives, turns a one-turn confirmation into a two-turn round trip, reverses `20261206-every-call-and-finding-brings-the-projects-direction-to-bear`, and churns 21 carrier skills across both plugins for negative ergonomic value.
- **Give `Guard irreversible actions outside the model` an explicit `Yields when` clause for advance delegation** — rejected: risks letting agents self-waive external safeguards on vague delegation claims; folding code or host-permission enforcement of advance delegation into the rule body keeps `Holds without a yield.` airtight.
- **Gate `design.md`'s visual lines on `"visual or interactive surfaces"`** — rejected: interactive CLI tools have interactive prompts without visual viewports, keyboard focus order, or rendered screens, so gating strictly on `"the project renders visual surfaces"` cleanly separates CLI text from rendered visual UI.
- **Drop `Verify the check catches a known bad case` or add a broad smoke-check yield to all evaluation lines** — rejected: broad yields would weaken high-stakes guard cases (such as customer-facing refund decisions); scoping the four yields strictly to low-stakes, easily reverted smoke checks claiming no measured/proven gain resolves the contradiction without weakening real evaluations.

## Consequences

### Positive
- Eliminates every identified cross-set contradiction across architecture, operations, agent behavior,
  evaluation, product, commercial, design, and writing while keeping root-cause questioning,
  requirement questioning, and architectural boundaries strong.
- Closes the unreachable third-party-installs security trigger and prevents non-UI CLI or docs
  projects from receiving visual-only design rules.
- Tightens `small, local, reversible calls`, caps setup offer walls to reviewable batches, prevents
  mega-bullet stacking, and makes *Using one* scannable without losing any pinned review guarantee.
- Trims total starter corpus size from `151` to `146` lines across 12 sets with cleaner area
  boundaries.

### Negative
- Projects upgrading from `v42` review wrapper updates across their skills plus targeted moves,
  sharpenings, and optional generic-line prunings across up to nine changed areas.
- Removing **Fix design problems at their source** from the generic design starter assumes
  design-only reviewers either load `working-practice-principles` or keep a project-specific copy
  when reviewing design in isolation (`upgrades/v42-to-current.md` notes this explicitly).

## Enforced by
partly — `tests/test_starter_principles.py::test_every_starter_set_keeps_the_shape_setup_reads`
checks starter shape; `tests/test_principles_skills.py` checks `PRINCIPLES_SKILLS.md` review
markers, closing-check bounds, `small, local, reversible calls`, and `figure-out/SKILL.md`;
`tests/test_emitted_surfaces.py` checks rendered context/skill templates;
`tests/test_setup_project_versions.py::test_latest_version_matches_what_setup_project_emits` pins
the emitted digest to `v43`; and `tests/test_adr_index.py` checks ADR index parity. Behavioral
reading (`starter-lines-decide` Cases 1–42), `v42 → v43` updates, third-party-installs trigger and
batch-cap adherence, and `figure-out` wrapper behavior stay judgment, driven in
`verification/recipes/setup-project.md` and `verification/recipes/figure-out.md`.

## Revisit when
Adopting projects repeatedly restore one of the five retired generic lines, hit new cross-set
contradictions across loaded skills, or report false triggers from `security.md`'s third-party
installs clause or `design.md`'s visual-surface gate (read in `doodledood/manifest-dev` GitHub
Issues and drive records).

## Source
- Supersedes 20261215-start-architecture-from-domain-rules
- Supersedes 20261215-map-relationships-before-explaining-a-system
- Narrows 20261205-design-and-working-practice-starters-solve-a-problem-where-it-comes-from (retires
  the generic design starter duplicate while keeping working practice's cross-cutting **Solve
  problems at their source**)
- Narrows 20261211-starter-principles-take-the-owners-verdicts-on-issue-494 (retires **Explain
  systems as a problem-driven progression**, tightens **Bound data-driven work** to explicit
  semaphore, bounded queue, or gateway caps without `autoscaler`, and adds a low-volume live
  qualitative yield to **Verify the gap and noise floor before acting**)
- Amends 20261109-area-principles-live-in-project-skills,
  20261118-starter-principles-ship-as-sets-a-project-owns,
  20261119-a-starter-line-is-held-only-where-one-line-states-all-of-it,
  20261203-starter-principles-fit-pass-and-concern-ownership,
  20261208-user-level-principles-skills-use-personal-prefix-and-yield-to-repos,
  20261215-bounded-cold-principles-critique-and-checkable-gates-surfaces-v40,
  20261216-starter-principles-settle-their-conflicts-and-cover-untrusted-content-surfaces-v41, and
  20261217-starter-principles-attention-budget-and-new-areas-surfaces-v42
