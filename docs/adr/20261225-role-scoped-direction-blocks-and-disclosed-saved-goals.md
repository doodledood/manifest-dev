# ADR: Role-scoped direction blocks, disclosed saved goals, and anti-prescription locks

## Status
Accepted

## Area
Project context

## Decided by
The user, for the outcome-focused fix-all direction across `manifest-dev` and `manifest-dev-tools`
skills without regressing capability. An agent in an unattended run, with no review (under `/auto`
delegation), for splitting the omnibus direction block into three role-scoped standalone blocks,
progressively disclosing saved page and feature goals and audit post-read handoffs behind inline
triggers, splitting prototype execution out of `write-goal`'s shared outcome block, and enforcing
role-boundary and anti-prescription locks in tests.

## Context
Two agent-decided packaging choices made always-loaded skill prompts grow and contradict their own
roles:
1. One verbatim 622-word `*The project's direction*` block (`DIRECTION`, added in
   `20261206-every-call-and-finding-brings-the-projects-direction-to-bear`) sat inside all 21
   deciding, reviewing, terminal, and internal helper skills. That injected interactive ask-and-wait
   instructions into terminal and helper skills (`escalate`, `done`, `review-pr-holistic`,
   `review-pr-judgment`, `review-pr-thread-verify`), contradicted `escalate`'s explicit no-wait
   rule, loaded deciding-role rules into all six reviewing skills (including a double-load when
   `review-prompt` loads `prompt-engineering`), and re-loaded direction across `review-pr`'s three
   helpers.
2. One verbatim 491-word `*What a page or feature is for outlives the work*` block (`SAVED_GOAL`,
   added in `20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes`)
   sat unconditionally inline in `figure-out/SKILL.md`, `define/SKILL.md`, and `design/SKILL.md`
   alongside duplicated Manifest-encoding and standalone-session write rules, taxing every bug fix,
   refactor, spacing tweak, and projectless run.

Adjacent tool and wrapper skills accumulated similar role mismatches and procedural sprawl:
`write-goal/SKILL.md` inherited the prototype-building paragraph from `OUTCOME_AND_WAY` before
contradicting it below, the three customer audit wrappers (`audit-ux`, `audit-customer-anxiety`,
`audit-customer-friction`) loaded post-read Ticket/ADR/goal handoff prose before running the audit
pass, `check-pr/SKILL.md` hardcoded polling wait durations (`~300s`/`~600s`/`~120s`), and
one-way phrase-pinning tests locked verbose agent wording while lacking negative checks against
re-introducing interactive ask-and-wait loops in terminal/helper skills, numbered procedures in
review skills, or hardcoded polling durations.

This sits inside `NORTH_STAR.md`'s *Purpose*: standalone, outcome-focused skills that carry what
each role needs without loading contradictory or irrelevant bulk.

## Decision
1. **Three role-scoped standalone direction blocks.** Replace the single omnibus `DIRECTION` block
   with three standalone blocks locked verbatim per role in `tests/test_shared_blocks.py`, while
   preserving the user's ruling that deciding, reviewing, and terminal skills bring project
   direction to bear and keeping the output-channel privacy rail inline in every carrier:
   - `DIRECTION_DECIDE` (10 deciding skills: `figure-out`, `define`, `design`, `do`, `next-ticket`,
     `orchestrate`, `run-ticket`, `ticket-up`, `babysit-pr`, `prompt-engineering`): keeps pre-call
     loading, covering-line and held-record rules, North Star handling, saved-goal status,
     interactive conflict ask and unattended report-first conflict rule, citation format,
     `PRIVATE_SURFACES.md` trigger, and inline output-channel privacy rail; drops review-only rules.
   - `DIRECTION_REVIEW` (6 reviewing skills: `review-code`, `review-design`, `review-writing`,
     `review-prompt`, `review-pr`, `walk-pr`): keeps pre-finding loading, pre-change baseline,
     covering-line and departure-authority rules, held-record and saved-goal status, citation
     format, `PRIVATE_SURFACES.md` trigger, and inline output-channel privacy rail; drops all
     interactive deciding and North-Star-deciding clauses. `review-prompt` loads `prompt-engineering`
     for prompt principles only while keeping its v40 principles binding and `DIRECTION_REVIEW`.
   - `DIRECTION_TERMINAL_OR_HELPER` (5 terminal/helper skills: `done`, `escalate`,
     `review-pr-holistic`, `review-pr-judgment`, `review-pr-thread-verify`): applies direction
     supplied by the caller or already in context without re-loading files or starting an
     interactive ask-and-wait loop, preserves direction-citation and unattended-conflict reporting
     alongside `USERS_CALL` in `done` and `escalate`, and keeps the inline output-channel privacy
     rail verbatim.

2. **Trigger-disclosed saved goals and post-read audit handoffs.**
   - Move `SAVED_GOAL` into a standalone `references/SAVED_GOAL.md` inside each of `figure-out`,
     `define`, and `design`, triggered by a shared compact inline block (`SAVED_GOAL_TRIGGER`) that
     loads `references/SAVED_GOAL.md` only when work creates, reworks, adds to, or removes a
     user-facing page or feature and explicitly skips reading it on bug fixes, wording or spacing
     tweaks, refactors, disposable drafts, projectless sessions, and projects with nothing people
     use. Fold `define`'s Manifest-encoding rules and `design`'s standalone-session rules into
     their own `references/SAVED_GOAL.md` files (retaining concise inline hooks and security mode
     checks in `SKILL.md`).
   - Split the prototype-building paragraph (`PROTOTYPE_PICK`) out of `OUTCOME_AND_WAY` so
     `figure-out`, `define`, and `design` keep it while `write-goal` carries only the core outcome
     ownership block plus its own downstream-agent prototype delegation rule.
   - Move the post-read handoff, saved-goal offer, and rejection-record rules of `audit-ux`,
     `audit-customer-anxiety`, and `audit-customer-friction` into each skill's standalone
     `references/POST_READ.md` loaded only after `figure-out` returns its read, keeping the consent
     and unattended-authorization boundary inline.

3. **Structural and negative anti-prescription locks (zero numeric word-count caps).**
   - Update `tests/test_shared_blocks.py`, `tests/test_saved_goals.py`,
     `tests/test_design_standalone.py`, `tests/test_personal_principles_and_private_surfaces.py`,
     and `tests/test_principles_skills.py` to enforce the three role-scoped direction blocks,
     disclosed saved-goal triggers and references, and all security, privacy, and authority
     invariants.
   - Add `tests/test_anti_prescription.py` enforcing negative role-boundary and anti-prescription
     locks without any numeric word-count ceiling: no interactive ask-and-wait rules inside
     terminal/helper skills (`done`, `escalate`, `review-pr-*`), no numbered `## Procedure` or
     fixed pass-count loops inside review skills, and no hardcoded polling wait durations in
     `check-pr`.

## Alternatives Considered
- **Keep one verbatim omnibus `DIRECTION` block and always-inline `SAVED_GOAL`:** Rejected — leaves
  active contradictions in `escalate` and `done`, loads deciding rules 4x across `review-pr`
  helpers, and pays always-loaded `SAVED_GOAL` bulk on non-UI runs.
- **Point all 21 skills to a single cross-skill direction reference file:** Rejected — breaks
  standalone skill installation (`manifest-dev-tools` skills cannot read files inside
  `manifest-dev`, and installed skills must work alone).
- **Add numeric word-count caps or spine-length gates:** Rejected — brittle stand-ins that invite
  padding or cutting load-bearing safety rules; role-boundary and negative anti-prescription checks
  guard the actual failure classes without invented thresholds.

## Consequences

### Positive
- Terminal and helper skills (`done`, `escalate`, `review-pr-*`) carry zero interactive
  ask-and-wait rules and stop re-loading direction files the caller already gathered.
- Review skills drop deciding-role rules while preserving pre-change baselines, principles binding,
  and inline output-channel privacy rails.
- Non-UI, bug-fix, refactor, and projectless runs of `figure-out`, `define`, and `design` avoid
  loading `SAVED_GOAL` bulk with zero extra tool calls, while UI/feature runs load the standalone
  reference on demand.
- `write-goal` eliminates its inline prototype self-contradiction, `check-pr` drops hardcoded
  polling wait seconds, and negative locks stop these anti-patterns from returning.

### Negative
- Three role-scoped direction blocks require updating up to three constants in
  `tests/test_shared_blocks.py` when a cross-role direction rule changes.
- UI/feature runs of `figure-out`, `define`, and `design`, and post-read follow-ups in customer
  audits, perform one targeted reference file read when their trigger matches.

## Enforced by
partly — `tests/test_shared_blocks.py` (enforces `DIRECTION_DECIDE`, `DIRECTION_REVIEW`,
`DIRECTION_TERMINAL_OR_HELPER`, `SAVED_GOAL_TRIGGER`, `SAVED_GOAL`, `OUTCOME_AND_WAY`,
`PROTOTYPE_PICK`, `NO_DIRECTION_BLOCK`, and `USERS_CALL` pairing),
`tests/test_personal_principles_and_private_surfaces.py` (verifies Cut 4 inline output-channel
privacy rails across all three direction blocks and `PRIVATE_SURFACES.md` triggers),
`tests/test_saved_goals.py` (verifies structural trigger disclosure, standalone `SAVED_GOAL.md`
references, one-home/privacy/authority invariants), and `tests/test_anti_prescription.py` (negative
locks blocking interactive ask-and-wait rules in terminal/helper skills, numbered `## Procedure` or
fixed pass-count loops in review skills, and hardcoded polling wait durations in `check-pr`).
Whether models trigger `references/SAVED_GOAL.md` on UI/feature runs and stay quiet on non-UI runs
stays judgment, verified by paired behavior drives across `verification/recipes/`.

## Source
- Session: outcome-focused skill audit and Slice 2 execution under `/auto`, 2026-12-25.
- Amends 20261206-every-call-and-finding-brings-the-projects-direction-to-bear: replaces the single
  verbatim omnibus direction block with three role-scoped standalone blocks (`DIRECTION_DECIDE`,
  `DIRECTION_REVIEW`, `DIRECTION_TERMINAL_OR_HELPER`) while preserving the user's ruling that
  deciding, reviewing, and terminal skills bring project direction to bear and keeping the
  output-channel privacy rail inline in every carrier.
- Amends 20261224-page-and-feature-goals-persist-in-one-lasting-home-and-govern-later-changes:
  moves saved-goal mechanics from always-inline `SKILL.md` bulk into per-skill
  `references/SAVED_GOAL.md` behind a shared inline trigger (`SAVED_GOAL_TRIGGER`) that stays
  unread on bug fixes, wording/spacing tweaks, refactors, drafts, projectless sessions, and
  projects with nothing people use.
- Related: 20261211-personal-and-private-direction-loads-only-where-that-setup-exists,
  20261211-review-prompts-state-outcomes-and-the-model-chooses-how,
  20261223-the-person-owns-the-outcome-and-the-agent-owns-the-way,
  20261224-a-new-design-is-picked-from-prototypes-made-for-the-outcome-surfaces-v48
