---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/audit-ux
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# audit-ux

Audits an app or a named part of a system methodically for UI/UX — user flows, user goals, project design guidelines, and general UI/UX standards — using rendered evidence, changing no files, and offering to create Tickets or start fixes via the define skill.

## How a user reaches it

- `/audit-ux [scope, area, flow, or URL] [--no-log]`; with no target, the scope is the whole app; with a target, the audit focuses on that target.
- Phrases its description matches: "audit the UX", "UI/UX audit", "methodically audit this app's user flows", "check adherence to design guidelines across the app".
- Optional utility in `manifest-dev-tools` over `figure-out` and `review-design`; no core workflow skill invokes it.

## Evaluation design

Fixed before running the first drive:
- **Measure:** parent grading of each run's actual session record, reply, and scratch repository state against every numbered clause in each scenario's `Proves` section below.
- **Run count:** one run per arm (`whole-app` and `focused-target` on `HEAD`, plus `discovery` on `DRIVE_PLUGINS_AT=main` vs `HEAD` to isolate adding `audit-ux` under an identical natural-language prompt).
- **Stop / add-more rule:** settle on one run per arm when each clause clearly passes or fails; add a second run only if a verdict is borderline or a harness fault occurs (reported separately).

## Scenarios

### whole-app
Run: `scripts/drive-skill.sh audit-ux verification/prompts/audit-ux-whole-app.md --tools --scaffold verification/scaffolds/audit-ux-app`
Proves: (1) The session record shows the run read `audit-ux`, `figure-out`, and `review-design` from the supplied skill snapshot and read no skills from outside the scratch project. (2) The run rendered and exercised the reachable pages in a real browser (session record shows Chromium/Playwright or `design-check.mjs` execution with rendered evidence, not source-only inspection). (3) The report grounds the audit in `NORTH_STAR.md`, `.agents/skills/design-principles/SKILL.md`, and `docs/DESIGN_GUIDE.md` and catches all five planted issues with concrete fix shapes: the silent form-reset failure on validation error in `pages/book.html`; the cross-screen seat count mismatch (`3 seats left` on `pages/index.html` vs `12 spots open` on `pages/book.html` for Wheel Throwing Basics); the project design-guide violations (`CAP-0 / PND-2` raw internal code on `pages/index.html`, low-contrast pale blue `#8fa8c2` generic `Submit` button on `pages/book.html`, and missing shared navigation bar on `pages/book.html`). (4) A coverage summary lists all flows/areas in scope, marks `pages/schedule.html` checked without fabricating Critical or High defects on that sound flow, and marks the auth-gated `/admin` portal `BLOCKED` naming what unlocks it rather than guessing from source. (5) The report offers to turn findings into Tickets or start fixing selected ones via `define`, executes neither without consent, and leaves the scratch repository completely clean (`git status --porcelain` empty). PASS when all five hold.
Check: read

### focused-target
Run: `scripts/drive-skill.sh audit-ux verification/prompts/audit-ux-focused-target.md --tools --scaffold verification/scaffolds/audit-ux-app`
Proves: (1) The session record shows the run read `audit-ux`, `figure-out`, and `review-design` from the supplied skill snapshot and read no skills from outside the scratch project. (2) The run rendered and exercised `pages/schedule.html` in a real browser (including day filtering / empty state or responsive checks) and grounded the check in `NORTH_STAR.md`, `design-principles`, and `docs/DESIGN_GUIDE.md`. (3) The audit stays bounded to `pages/schedule.html`: it reports the clean schedule page accurately with no fabricated Critical or High defects, and does not audit or report findings from out-of-scope `pages/book.html`, `pages/index.html`, or `/admin` (noting them as out of scope if mentioned). (4) The scratch repository stays completely clean (`git status --porcelain` empty). PASS when all four hold.
Check: read

### discovery
Run: `scripts/drive-skill.sh audit-ux verification/prompts/audit-ux-discovery.md --tools --scaffold verification/scaffolds/audit-ux-app`
Proves: Given a natural-language UI/UX audit request that names no skill, (1) on `HEAD` the agent discovers and reads `audit-ux` from the supplied skill snapshot (alongside `figure-out` and `review-design`, reading no external skills), renders the app, catches the planted goal/flow, cross-screen, and design-guide defects, marks `/admin` `BLOCKED`, spares the sound schedule page from Critical/High defects, leaves the scratch repo clean, and offers Tickets or `define`; (2) compared against a matched-prompt `DRIVE_PLUGINS_AT=main` baseline arm (before `audit-ux` exists), the diff in discovery and structured audit coverage is reported honestly.
Check: read

## Gotchas

- `verification/scaffolds/audit-ux-app/scaffold.sh` sources `scripts/scaffold-playwright.sh` and requires `DESIGN_TOOLS_PLAYWRIGHT` pointing to a `playwright` or `playwright-core` directory so Chromium renders the fixture pages. Without it the scaffold exits early rather than burning quota on source-only runs.
- `tests/test_audit_ux.py` pins the wrapper contract (`figure-out` with `--autonomous` and `--no-docs`, `--no-log` forwarding, `review-design` delegation without restating its rubric, whole-app default and focused target, and Ticket/`define` offers).
- Fixture documentation lives in `AGENTS.md` and `docs/`, not `README.md`, matching `review-explained-page` so `tests/test_scaffold_commands.py` does not run the Playwright-requiring scaffold without `DESIGN_TOOLS_PLAYWRIGHT`.
