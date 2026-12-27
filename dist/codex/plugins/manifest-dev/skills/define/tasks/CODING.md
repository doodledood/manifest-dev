# CODING Task Guidance

Base guidance for code-change tasks (features, bugs, refactors).

## Quality Gates

Encode compact, falsifiable project-checks and cold-review rejection bars directly in the Manifest
(concise outcome-first gates, no default grade vetoes, and no per-dimension review matrices):

- **Whole-tree checks and touched recipes:** every whole-tree project check (lint, types, tests,
  build) and every touched verification recipe passes (`../references/MANIFEST.md` → *Verification
  comes before the work it checks*).
- **Substantive cold code and principles review:** activate `review-code` on the finished diff so
  it leaves zero unresolved demonstrated defects, broken promises or saved feature specs, unchosen
  departures from touched repository principles skills
  (`../../setup-project/references/PRINCIPLES_SKILLS.md`), or material quality costs in supported
  use or maintenance (grades inform substantive acceptance and substantive failures received as Low
  are regraded from evidence; preserve a deliberately required review policy with its source).
  Coverage stays broad even when several checks share one claim. Cover any uncovered touched
  repository principles skill in the same review gate or a bounded check of its own.
- **E2E verification routing:** manifest criteria are for what you want independently fix-targeted;
  the test suite is for breadth:
  - single-deliverable behavioral check (one Deliverable's path run end-to-end) → a Deliverable AC;
  - genuinely cross-cutting e2e (spans multiple Deliverables) → a Global Invariant (`INV-*`);
  - comprehensive edge-case matrix → test code under the project test suite, not enumerated gates.
  For slow or deploy-dependent e2e checks, state duration and dependencies in the gate body or
  `Check:` so `/do` runs them on a settled state.
- **Verification-first observability (*Fit to trust*):** when the project's existing checks cannot
  verify what the work touches or leave the run unable to perceive or diagnose it directly, cut a
  verification-first Deliverable 1 (`../references/MANIFEST.md` → *Verification comes before the
  work it checks*) so what the change relies on is controllable and observed in model-readable form
  (such as motion, 3D geometry, audio, timing, or internal state), extending observation with
  reusable views and stats (and fold reusable verification or diagnostic scripts into the
  project's verification tooling) without editing frozen scoring or grading suites, naming what a
  view or summary still cannot prove and keeping generated captures uncommitted.
- **Multi-repo:** per-repo project checks and contracts differ; declare `Repos:` and `Branch:` in
  `## 1. Intent` per `../references/MULTI_REPO.md` and encode any cross-repo contract criteria.
