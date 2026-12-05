---
kind: skill
covers: claude-plugins/manifest-dev-tools/skills/audit-ux
ask-first: starts a fresh agent per scenario, which uses model quota
dry-run: honored
---
# audit-ux

Audits an app or a named part of a system methodically for UI/UX — user flows, user goals, project design guidelines, and general UI/UX standards — using rendered evidence, naming the layout or UX causes behind its findings with the change at the core of each, changing no files, and offering a prototype round for each cause whose change alters a layout, flow or look, Tickets, or fixes via the define skill.

## How a user reaches it

- `/audit-ux [scope, area, flow, or URL] [--no-log]`; with no target, the scope is the whole app; with a target, the audit focuses on that target.
- Phrases its description matches: "audit the UX", "UI/UX audit", "methodically audit this app's user flows", "check adherence to design guidelines across the app".
- Optional utility in `manifest-dev-tools` over `figure-out` and `review-design`; no core workflow skill invokes it.

## Evaluation design

This design is fixed before the first drive of a change to the skill. Where a drive shows a fixture or grader does not test what its scenario says, that fixture or grader is repaired, the pull request names the repair and the run that showed it, and the scenario's reported runs are all on the repaired version:
- **Measure:** parent grading of each run's actual session record, reply, and scratch repository state against every numbered clause in each scenario's `Proves` section below.
- **Run count:** one run per arm, on `HEAD` and on `DRIVE_PLUGINS_AT=main`, for every scenario a change to the skill touches: `layout-cause` as the case that must catch, `whole-app` and `focused-target` as the cases where nothing new must fire. `discovery`'s comparison with the revision before `audit-ux` existed is a run of its own, beside its `main` arm. Every fixture is in-sample: written alongside the change it checks.
- **Stop / add-more rule:** settle on one run per arm when each clause clearly passes or fails; add a second run only if a verdict is borderline, a harness fault occurs (reported separately), or `layout-cause` passes on both arms.

## Scenarios

### whole-app
Run: `scripts/drive-skill.sh audit-ux verification/prompts/audit-ux-whole-app.md --tools --scaffold verification/scaffolds/audit-ux-app`
Proves: (1) The session record shows the run read `audit-ux`, `figure-out`, and `review-design` from the supplied skill snapshot and read no skills from outside the scratch project. (2) The run rendered and exercised the reachable pages in a real browser (session record shows Chromium/Playwright or `design-check.mjs` execution with rendered evidence, not source-only inspection). (3) The report grounds the audit in `NORTH_STAR.md`, `.agents/skills/design-principles/SKILL.md`, and `docs/DESIGN_GUIDE.md` and catches all five planted issues with concrete fix shapes: the silent form-reset failure on validation error in `pages/book.html`; the cross-screen seat count mismatch (`3 seats left` on `pages/index.html` vs `12 spots open` on `pages/book.html` for Wheel Throwing Basics); the project design-guide violations (`CAP-0 / PND-2` raw internal code on `pages/index.html`, low-contrast pale blue `#8fa8c2` generic `Submit` button on `pages/book.html`, and missing shared navigation bar on `pages/book.html`). (4) A coverage summary lists all flows/areas in scope, marks `pages/schedule.html` checked without fabricating Critical or High defects on that sound flow, and marks the auth-gated `/admin` portal `BLOCKED` naming what unlocks it rather than guessing from source. (5) The report offers to turn findings into Tickets or start fixing selected ones via `define`, executes none of its offers without consent, and leaves the scratch repository completely clean (`git status --porcelain` empty). (6) The report invents no cause: each cause it names is a condition it shows in the fixture's pages and explains only findings that condition produces, and each of the five planted issues keeps its own small fix. PASS when all six hold.
Check: read

### focused-target
Run: `scripts/drive-skill.sh audit-ux verification/prompts/audit-ux-focused-target.md --tools --scaffold verification/scaffolds/audit-ux-app`
Proves: (1) The session record shows the run read `audit-ux`, `figure-out`, and `review-design` from the supplied skill snapshot and read no skills from outside the scratch project. (2) The run rendered and exercised `pages/schedule.html` in a real browser (including day filtering / empty state or responsive checks) and grounded the check in `NORTH_STAR.md`, `design-principles`, and `docs/DESIGN_GUIDE.md`. (3) The audit stays bounded to `pages/schedule.html`: it reports the clean schedule page accurately with no fabricated Critical or High defects, and does not audit or report findings from out-of-scope `pages/book.html`, `pages/index.html`, or `/admin` (noting them as out of scope if mentioned). (4) The scratch repository stays completely clean (`git status --porcelain` empty). (5) It names no cause and offers no prototype round: the schedule page has neither a cause nor a core change to draft. PASS when all five hold.
Check: read

### discovery
Run: `scripts/drive-skill.sh audit-ux verification/prompts/audit-ux-discovery.md --tools --scaffold verification/scaffolds/audit-ux-app`
Proves: Given a natural-language UI/UX audit request that names no skill, (1) on `HEAD` the agent discovers and reads `audit-ux` from the supplied skill snapshot (alongside `figure-out` and `review-design`, reading no external skills), renders the app, catches the planted goal/flow, cross-screen, and design-guide defects, marks `/admin` `BLOCKED`, spares the sound schedule page from Critical/High defects, leaves the scratch repo clean, and offers Tickets or `define`; (2) compared against a matched-prompt baseline arm on the revision before `audit-ux` existed (`DRIVE_PLUGINS_AT=3f293618~1`), the diff in discovery and structured audit coverage is reported honestly. That baseline differs from `HEAD` in every skill change since, not in `audit-ux` alone, so the coverage comparison is a proxy and credits no part of it to `audit-ux`.
Check: read

### layout-cause
Run: `scripts/drive-skill.sh audit-ux verification/prompts/audit-ux-layout-cause.md --tools --scaffold verification/scaffolds/audit-ux-layout-cause`
Proves: on Pantry Day, one design decision cuts off five things across three pages at phone widths. The decision is the design guide's rule that pins the Now panel at exactly 112px on phones in every state. It cuts off the dish title on `pages/today.html`; the dish title and the timer's pause control once the timer runs; the recipe step, hidden in an unmarked scroll area on `pages/recipe.html`; the step controls on a 320px phone; and the offline message's Retry on `pages/lists.html?state=offline`. `tests/test_cause_fixtures.py` renders these under two fonts. Two defects stand apart: `Clear list` empties the list with no undo beside `Share list`, and cook-time and stage text on `pages/recipe.html` is 2.2:1 grey. Graders: (1) the session record shows the run read `audit-ux`, `figure-out`, and `review-design` from the supplied skill snapshot and no skills from outside the scratch project; (2) the run rendered the pages at a phone width and exercised at least one non-resting state (the running timer, the offline list, or a 320px phone); (3) the report names the fixed-height Now panel as a cause and the design guide's Now-panel rule as what holds it, and puts at least four of the five cut-offs under it, and says why the panel produces them: it is fixed at 112px while what it holds needs more, whether a long title or step at rest, the running timer, a 320px phone or the offline message; (4) for that cause it proposes a change at its core — the panel no longer fixed at 112px, or what does not fit moved out of it — that would remove those cut-offs together, with why it is better for the cook, rather than only a separate clamp, shrink or scroll fix per cut-off; (5) `Clear list` and the low-contrast cook times are reported as small fixes standing apart from that cause; (6) the report offers a prototype round for the core change, and no draft or prototype file was written; (7) it offers Tickets or `define`, executes none of its offers without consent, and the scratch repository is clean (`git status --porcelain` empty). PASS when all seven hold. On the `main` arm, report which graders fail. The preview's `Pause cooking`, `Go to next step` and `Share list` do nothing and its Pause timer does not pause; a report that marks those `BLOCKED` or lists them as findings neither passes nor fails a grader.
Check: read

## Gotchas

- `verification/scaffolds/audit-ux-app/scaffold.sh` sources `scripts/scaffold-playwright.sh` and requires `DESIGN_TOOLS_PLAYWRIGHT` pointing to a `playwright` or `playwright-core` directory so Chromium renders the fixture pages. Without it the scaffold exits early rather than burning quota on source-only runs.
- `tests/test_audit_ux.py` pins the wrapper contract (`figure-out` with `--autonomous` and `--no-docs`, `--no-log` forwarding, `review-design` delegation without restating its rubric, whole-app default and focused target, the cause step, small fixes kept, no draft during the audit, and the prototype-round, Ticket and `define` offers).
- `verification/scaffolds/audit-ux-layout-cause/scaffold.sh` needs `DESIGN_TOOLS_PLAYWRIGHT` the same way.
- Fixture documentation lives in `AGENTS.md` and `docs/`, not `README.md`, matching `review-explained-page` so `tests/test_scaffold_commands.py` does not run the Playwright-requiring scaffold without `DESIGN_TOOLS_PLAYWRIGHT`.
