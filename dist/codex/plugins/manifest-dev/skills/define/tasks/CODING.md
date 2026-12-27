# CODING Task Guidance

Base guidance for code-change tasks (features, bugs, refactors).

## Standing coverage vs. Manifest gates

`/do`'s built-in standing completion ledger automatically runs `review-code` across all applicable
defect-finding and advisory dimensions (including `contracts` when calling or changing APIs, public
interfaces, service boundaries, or durable data contracts, and `type-safety` on typed languages),
whole-tree project checks (lint, types, tests, build), and touched verification recipes. Do **not**
stamp boilerplate code-review or project-check gates or `PG-*` craft bullets into the Manifest.

Encode task-specific code gates or notes only for what goes beyond standing coverage:

- **Custom review policy:** Preserve a deliberately required review policy with its source
  (`hard`), including any custom severity threshold or approval. Never turn reviewer grades into
  default vetoes. Coverage stays broad even when several dimensions share one claim.
- **Bearer-test omissions:** an advisory `review-code` dimension may be omitted only by recording
  an audited `ASM-*` entry in `## 4. Assumptions & Notes` stating the missing future-activity
  bearer as a concrete fact (`../references/MANIFEST.md` → *The omission valve (bearer test)*).
  Defect-finding dimensions (`change-intent`, `code-bugs`, `contracts`, `type-safety`,
  `defect-class`) are never eligible for omission.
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
