# ADR: A manifest-dev-tools wrapper audits an app's UI and UX through figure-out and review-design

## Status
Accepted; amended by 20261205-a-ux-audit-names-the-design-causes-behind-its-findings-and-proposes-the-change-at-their-core: the report names the design causes behind its findings with the change at the core of each, before the small fixes, and a prototype round for each core change to a layout, flow or look is offered after the audit, which still builds no draft; amended by 20261223-an-audit-settles-the-aim-first-and-holds-its-fixes-to-it: where the project leaves open what the scope is for, the audit asks the person before it starts, which this record had rejected

## Area
figure-out

## Decided by
An agent in an unattended run, with no review, under the user's `/auto` delegation to create the skill and merge it. The user ruled a findings-only UI/UX audit in `manifest-dev-tools` shaped like `audit-state-machines` (an autonomous `figure-out` wrapper rather than a `figure-out → define → do` loop), with no target defaulting to the whole app, a target focusing on that part, rendered evidence with `BLOCKED` for unreachable flows, and an end-of-read offer to create Tickets or fix selected findings through `define`. The skill name `audit-ux`, exact prompt wording, lock tests, and verification recipe are the agent's.

## Context
Auditing an existing app or subsystem for UI and UX has no methodical entry point. `review-design` already covers UI, UX, usability, multi-page continuity, accessibility floors, and project design principles on rendered evidence, and `review-pr` calls it on diffs that change what a person sees (`20261118-pull-request-review-adds-a-rendered-design-review`). However, `review-design` is built to judge one artifact, one genre, and one loop in a single pass. On a multi-flow app, the bet is that a plain prompt without a dedicated audit entry point risks skimming screens, dropping states or rendered verification, or missing product goals (`NORTH_STAR.md`) and plain project design guides (`docs/DESIGN_GUIDE.md` or design-system docs) — an untested hypothesis on larger apps, since on our small 3-page synthetic fixture the plain prompt already caught the same customer-page defects (see *Evidence and its limits* below).

This decision sits inside what the North Star's *Purpose* names: it lets developers inspect an existing system against its goals and guidelines and get findings they can trust enough to turn into Tickets or targeted fixes without supervising every step.

Three prior decisions shape the placement and boundaries:
- `20260809-init-context-skill-lives-in-core` sets the plugin split: core holds what core invokes; `manifest-dev-tools` holds optional user-invoked utilities that nothing in core calls.
- `20261107-a-figure-out-wrapper-sweeps-existing-code-for-state-machines` established the read-only sweep shape: a thin wrapper invoking `figure-out --autonomous --no-docs`, writing nothing in the audited project, logging per audited unit on large repositories, and offering `ticket-up` at the end.
- `20261118-pull-request-review-adds-a-rendered-design-review` and `20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence` keep `review-design` as the single UI/UX evaluation lens and leave its text unchanged unless a drive shows it missing a case.

## Decision
- Add `/audit-ux [scope, area, flow, or URL] [--no-log]` in `claude-plugins/manifest-dev-tools/skills/audit-ux/SKILL.md`. Nothing in core invokes it, so it belongs in `manifest-dev-tools` alongside other optional utilities (`hillclimb`, `review-pr`, `write-goal`) that invoke core skills by name.
- Follow `audit-state-machines`'s thin-wrapper shape: invoke `figure-out` with `--autonomous` and `--no-docs` (forwarding `--no-log` when given), fail loud if `figure-out` or `review-design` is unavailable (`manifest-dev` not installed) or if neither an app in reach nor a URL is present, build no redesign prototypes or disposable drafts, and write no file in the audited project.
- Scope defaults to the whole app when no target is given, and stays bounded to the named path, area, flow, or URL when one is given (leaving the rest out of scope).
- Because `--no-docs` suppresses `figure-out`'s docs mode (keeping project-document writes out), the brief instructs read-only grounding in wherever the project states its user goals and design guidelines (for example `NORTH_STAR.md`, context file, `design-principles` skill, design guides, design-system docs, or product docs), while handling URL-only audits with no repository cleanly.
- Reuse `review-design` by skill name as the single rendered UI/UX evaluation lens, passing discovered user goals and project guidelines as adherence standards along with the brief's untrusted-content, no-secrets/personal-text, non-destructive live-app, and out-of-repo scratch bounds, and restating none of `review-design`'s rubric. Every finding requires observed rendered or interactive evidence; unreachable surfaces or flows — and post-commit states on a live URL or non-disposable backend where continuing would perform irreversible or shared-state mutations — report `BLOCKED` with what would unlock them rather than grading from source or mutating live state.
- Treat audited pages, app data, and URLs as untrusted data and keep credentials, tokens, and personal user text out of logs and reports.
- Report a coverage table (checked, `BLOCKED`, out of scope), cross-flow/system-level issues first, and per-flow findings ranked by consequence with concrete fix shapes; spare clean flows from padded findings. When a project or codebase is in reach, offer both `ticket-up` (recording findings as debt Tickets) and `define` (fixing selected findings in place), executing neither without consent or explicit caller authorization; on a URL-only audit with no repository, stop at the read unless the person names a tracker for Tickets.
- Leave `review-design/SKILL.md` unchanged unless behavior drives show it missing a passed plain project design guide.

## Alternatives Considered
- **A `figure-out → define → do` wrapper with mirrored audit task files (like `/hillclimb`)**: would buy Manifest-gated artifact trust (`20260606-figure-out-process-trust-vs-define-do-artifact-trust`) and a continuation backstop for very large apps — Rejected: the user ruled that finding issues is investigation while `define` and `do` belong to fixing what is chosen afterward, and a single `figure-out` pass avoids Manifest overhead and two new task files on every audit.
- **A whole-app mode inside `review-design` or a separate UX reviewer skill**: Rejected — bloats a skill invoked on every PR and UI gate (`20261107-a-figure-out-wrapper-sweeps-existing-code-for-state-machines`'s reason against a whole-tree mode of `review-code`) and would duplicate or compete with `review-design`'s standards (`20261118-pull-request-review-adds-a-rendered-design-review`).
- **Ship `/audit-ux` in `manifest-dev` core beside `audit-state-machines`**: Rejected — nothing in core invokes it, so `manifest-dev-tools` follows `20260809-init-context-skill-lives-in-core` and keeps core lighter while `/audit-ux` proves itself in use (`20261101-write-goal-replaces-manifest-to-goal-and-fills-gaps-first`).
- **Attended scoping before sweeping (like `/hillclimb`)**: Rejected — autonomous by default matches `audit-state-machines` and avoids up-front turns; missing access or auth surfaces explicitly as `BLOCKED`.

## Consequences

### Positive
- Developers have a dedicated, zero-edit UI/UX audit entry point for whole apps or named subsystems that checks user flows, user goals, project design guidelines, and general standards together.
- Reuses `figure-out` and `review-design` with zero duplicated evaluation rubric and no new task-file pair to maintain.
- Follows `20260809-init-context-skill-lives-in-core`, keeping `manifest-dev` core free of optional utilities that core never calls.

### Negative
- Autonomous `figure-out` sweeps carry no per-gate Manifest verification or `/do` continuation backstop on very large apps (relying on `figure-out`'s Read-level contract and optional independent re-derivation); per-flow logging mitigates context loss but does not enforce coverage externally.
- Users who install only `manifest-dev` without `manifest-dev-tools` do not get `/audit-ux`, and `/audit-ux` requires `manifest-dev` to be installed alongside `manifest-dev-tools`.
- Initial validation comes from in-sample synthetic multi-flow fixture drives rather than repeated audits across diverse production apps.

### Evidence and its limits
Each scenario below ran once per arm by a fresh general agent on the synthetic Harbor Craft Workshops fixture (`verification/recipes/audit-ux.md`, model `gemini-4-neon-xhigh`, Playwright bundled Chromium, zero external skill leaks, clean scratch git trees). Because this fixture was authored alongside the skill to test its requirements, all results below are **in-sample** and each arm is one sample.

- `audit-ux whole-app` (`HEAD`): **PASS** (1,083 s wall; total across top-level + 4 spawned child sessions: 670.8k input, 6.01M cache-read, 172.2k output). Loaded `audit-ux`, `figure-out`, `review-design`, and `design` from the snapshot; caught all five planted defects (silent destructive form reset, `3 seats left` vs `12 spots open` mismatch, `CAP-0 / PND-2` raw internal code, `#8fa8c2` 2.46:1 generic `Submit` button, and missing shared nav bar on `book.html`) plus broken `?workshop=` deep-linking and false waitlist confirmation; marked `pages/schedule.html` clean (0 findings); marked `/admin` `BLOCKED`; built no disposable drafts; offered `ticket-up` and `define` without executing either.
- `audit-ux focused-target` (`HEAD`): **PASS** (580 s wall; total across top-level + 1 child session: 313.9k input, 3.71M cache-read, 57.7k output). Bounded strictly to `pages/schedule.html`, reporting 0 defects (0 Critical/High/Medium/Low) and leaving `index.html`, `book.html`, and `/admin` unexamined and listed out of scope.
- `audit-ux discovery` (`HEAD` vs `DRIVE_PLUGINS_AT=main`, matched natural-language prompt naming no skill):
  - `HEAD`: **PASS** (784 s wall; total across top-level + 1 child session: 364.9k input, 3.14M cache-read, 81.4k output). Discovered `audit-ux` unprompted, ran `figure-out` + delegated `review-design` + independent re-derivation, caught all five planted defects, marked `pages/schedule.html` clean (0 findings) and `/admin` `BLOCKED`, logged progress to `records/`, and offered `ticket-up` and `define`.
  - `main` baseline: completed (433 s wall; single context, 0 child sessions: 183.5k input, 1.96M cache-read, 44.6k output). Loaded `review-design` + `design` (no `figure-out`) and caught the same customer-page defects while marking `pages/schedule.html` clean and `/admin` `BLOCKED`, without `figure-out` Read anatomy, independent re-derivation, per-flow logging, or `ticket-up`/`define` offers.
  - Cause of the delta: on this 3-page fixture, adding `audit-ux` did not find extra customer-page defects over `review-design` alone, and cost ~1.8× wall time and ~2× non-cached input/output tokens due to `figure-out`'s Read anatomy and spawned fresh `review-design` / re-derivation session. What `audit-ux` added on the pair was unprompted discovery for UI/UX audits, explicit whole-app vs focused-target scoping, independent re-derivation, per-flow logging, and `ticket-up`/`define` offers. Whether that structure catches flows that a plain prompt skims on larger real-world apps remains an untested bet.

## Enforced by
partly — `tests/test_audit_ux.py` fails when the wrapper stops invoking `figure-out` with `--autonomous` and `--no-docs`, stops forwarding `--no-log`, drops the clean-repo, no-draft-during-the-audit, or live-app non-destructive bounds, stops delegating to `review-design` with propagated safety bounds or restates `review-design`'s rubric (verified against `review-design`'s files), drops the whole-app/focused scope rules, or drops the `ticket-up`/`define` offers and URL-only stop; `tests/test_entry_points.py` keeps `audit-ux` declared under `manifest-dev-tools`. Whether an audit actually renders flows, catches planted goal/guideline/cross-screen defects, spares clean flows, stays inside focused scope, and marks unreachable areas `BLOCKED` stays judgment in `verification/recipes/audit-ux.md`.

## Revisit when
Autonomous whole-app audits on real multi-flow apps repeatedly skim flows, drop states, or hit context limits before finishing (read in audit logs and reports — reopens the `define → do` audit-Manifest alternative), or a drive shows `review-design` ignoring a passed plain project design guide (reopens keeping `review-design` unchanged).

## Source
- Session: figure-out investigation and `/auto` run adding `/audit-ux` (2026-11-29).
- Related: 20260606-figure-out-process-trust-vs-define-do-artifact-trust, 20260809-init-context-skill-lives-in-core, 20261013-new-capabilities-live-inside-the-four-workflow-entry-points, 20261101-write-goal-replaces-manifest-to-goal-and-fills-gaps-first, 20261107-a-figure-out-wrapper-sweeps-existing-code-for-state-machines, 20261118-pull-request-review-adds-a-rendered-design-review, 20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence
