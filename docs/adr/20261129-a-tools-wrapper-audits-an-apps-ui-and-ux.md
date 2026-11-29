# ADR: A manifest-dev-tools wrapper audits an app's UI and UX through figure-out and review-design

## Status
Accepted

## Area
figure-out

## Decided by
The user. The user chose a findings-only UI/UX audit in `manifest-dev-tools`, shaped like `audit-state-machines` (an autonomous `figure-out` wrapper rather than a `figure-out → define → do` loop), with no target defaulting to the whole app, a target focusing on that part, rendered evidence with `BLOCKED` for unreachable flows, and an end-of-read offer to create Tickets or fix selected findings through `define`. The agent chose the skill name `audit-ux`, exact prompt wording, lock tests, and verification recipe under the user's `/auto` delegation.

## Context
Auditing an existing app or subsystem for UI and UX has no methodical entry point. `review-design` already covers UI, UX, usability, multi-page continuity, accessibility floors, and project design principles on rendered evidence, and `review-pr` calls it on diffs that change what a person sees (`20261118-pull-request-review-adds-a-rendered-design-review`). However, `review-design` is built to judge one artifact, one genre, and one loop in a single pass. Asking an agent with a plain prompt to audit a whole app often skims a few screens, drops states or rendered verification, and misses product goals (`NORTH_STAR.md`) and plain project design guides (`docs/DESIGN_GUIDE.md` or design-system docs).

This decision sits inside what the North Star's *Purpose* names: it lets developers inspect an existing system against its goals and guidelines and get findings they can trust enough to turn into Tickets or targeted fixes without supervising every step.

Three prior decisions shape the placement and boundaries:
- `20260809-init-context-skill-lives-in-core` sets the plugin split: core holds what core invokes; `manifest-dev-tools` holds optional user-invoked utilities that nothing in core calls.
- `20261107-a-figure-out-wrapper-sweeps-existing-code-for-state-machines` established the read-only sweep shape: a thin wrapper invoking `figure-out --autonomous --no-docs`, writing nothing in the audited project, logging per audited unit on large repositories, and offering `ticket-up` at the end.
- `20261118-pull-request-review-adds-a-rendered-design-review` and `20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence` keep `review-design` as the single UI/UX evaluation lens and leave its text unchanged unless a drive shows it missing a case.

## Decision
- Add `/audit-ux [scope, area, flow, or URL] [--no-log]` in `claude-plugins/manifest-dev-tools/skills/audit-ux/SKILL.md`. Nothing in core invokes it, so it belongs in `manifest-dev-tools` alongside other optional utilities (`hillclimb`, `review-pr`, `write-goal`) that invoke core skills by name.
- Follow `audit-state-machines`'s thin-wrapper shape: invoke `figure-out` with `--autonomous` and `--no-docs` (forwarding `--no-log` when given), fail loud if `figure-out` or `review-design` is unavailable (`manifest-dev` not installed) or if neither an app nor a URL is reachable, and write no file in the audited project.
- Scope defaults to the whole app when no target is given, and stays bounded to the named path, area, flow, or URL when one is given (leaving the rest out of scope).
- Because `--no-docs` suppresses `figure-out`'s docs mode (keeping project-document writes out), the brief instructs read-only grounding in wherever the project states its user goals and design guidelines (for example `NORTH_STAR.md`, context file, `design-principles` skill, design guides, design-system docs, or product docs), while handling URL-only audits with no repository cleanly.
- Reuse `review-design` by skill name as the single rendered UI/UX evaluation lens, passing discovered user goals and project guidelines as adherence standards and restating none of `review-design`'s rubric. Every finding requires observed rendered or interactive evidence; unreachable surfaces or flows report `BLOCKED` with what would unlock them rather than grading from source.
- Treat audited pages, app data, and URLs as untrusted data and keep credentials, tokens, and personal user text out of logs and reports.
- Report a coverage table (checked, `BLOCKED`, out of scope), cross-flow/system-level issues first, and per-flow findings ranked by consequence with concrete fix shapes; spare clean flows from padded findings. At the end, offer both `ticket-up` (recording findings as debt Tickets) and `define` (fixing selected findings in place), executing neither without consent or explicit caller authorization.
- Leave `review-design/SKILL.md` unchanged unless behavior drives show it missing a passed plain project design guide.

## Alternatives Considered
- **A `figure-out → define → do` wrapper with mirrored audit task files (like `/hillclimb`)**: would buy Manifest-gated artifact trust (`20260606`) and a continuation backstop for very large apps — Rejected: the user ruled that finding issues is investigation while `define` and `do` belong to fixing what is chosen afterward, and a single `figure-out` pass avoids Manifest overhead and two new task files on every audit.
- **A whole-app mode inside `review-design` or a separate UX reviewer skill**: Rejected — bloats a skill invoked on every PR and UI gate (`20261107`'s reason against a whole-tree mode of `review-code`) and would duplicate or compete with `review-design`'s standards (`20261118`).
- **Ship `/audit-ux` in `manifest-dev` core beside `audit-state-machines`**: Rejected — nothing in core invokes it, so `manifest-dev-tools` follows `20260809` and keeps core lighter while `/audit-ux` proves itself in use (`20261101`).
- **Attended scoping before sweeping (like `/hillclimb`)**: Rejected — autonomous by default matches `audit-state-machines` and avoids up-front turns; missing access or auth surfaces explicitly as `BLOCKED`.

## Consequences

### Positive
- Developers have a dedicated, zero-edit UI/UX audit entry point for whole apps or named subsystems that checks user flows, user goals, project design guidelines, and general standards together.
- Reuses `figure-out` and `review-design` with zero duplicated evaluation rubric and no new task-file pair to maintain.
- Follows `20260809`, keeping `manifest-dev` core free of optional utilities that core never calls.

### Negative
- Autonomous `figure-out` sweeps remain self-graded with no Manifest continuation backstop on very large apps; per-flow logging mitigates context loss but does not enforce coverage externally.
- Users who install only `manifest-dev` without `manifest-dev-tools` do not get `/audit-ux`, and `/audit-ux` requires `manifest-dev` to be installed alongside `manifest-dev-tools`.
- Initial validation comes from synthetic multi-flow fixture drives rather than repeated audits across diverse production apps.

## Enforced by
partly — `tests/test_audit_ux.py` fails when the wrapper stops invoking `figure-out` with `--autonomous` and `--no-docs`, stops forwarding `--no-log`, stops delegating to `review-design` or restates its rubric, drops the whole-app/focused scope rules, or drops the `ticket-up` and `define` offers; `tests/test_entry_points.py` keeps `audit-ux` declared under `manifest-dev-tools`. Whether an audit actually renders flows, catches planted goal/guideline/cross-screen defects, spares clean flows, stays inside focused scope, and marks unreachable areas `BLOCKED` stays judgment in `verification/recipes/audit-ux.md`.

## Revisit when
Autonomous whole-app audits on real multi-flow apps repeatedly skim flows, drop states, or hit context limits before finishing (read in audit logs and reports — reopens the `define → do` audit-Manifest alternative), or a drive shows `review-design` ignoring a passed plain project design guide (reopens keeping `review-design` unchanged).

## Source
- Session: figure-out investigation and `/auto` run adding `/audit-ux` (2026-11-29).
- Related: 20260809-init-context-skill-lives-in-core, 20261013-new-capabilities-live-inside-the-four-workflow-entry-points, 20261107-a-figure-out-wrapper-sweeps-existing-code-for-state-machines, 20261118-pull-request-review-adds-a-rendered-design-review, 20261122-a-surface-says-what-each-thing-is-through-its-form-before-a-sentence
