# Operational-readiness review

Find changes that look sound in isolated code review but will fail, degrade, or become unsafe when deployed, retried, scaled, rolled back, or run in CI.

**The question for every change: "What happens after this ships and the runtime starts applying pressure?"**

## Trigger surface and lenses

Focus on code in scope (changed code in diff-based review, or all specified files under explicit-path review) touching runtime or deploy surfaces: infrastructure, environment/config files, secrets, auth/public exposure, migrations, workers, queues, cron, retries, background jobs, observability, CI, expensive tests, performance-sensitive paths, external service clients, or runbooks. Skip ordinary application logic unless it alters one of those surfaces.

- **Deployment & Environment Wiring** — missing env vars/secrets/flags/permissions across environments, stage/prod override mistakes, public vs. internal exposure mismatches, unaccounted deploy ordering/provisioning, or rolling-deploy rollback incompatibility.
- **Data & Migration Safety** — migrations/backfills/schema changes incompatible across rolling deploys, non-idempotent rerunnable jobs/scripts, partial-failure corruption, or cleanup leaving orphaned dependent resources.
- **Asynchrony, Retries & Background Work** — workers/queues/cron/webhooks unsafe under retry, replay, concurrency, or duplicate delivery; ad-hoc delays instead of runtime scheduling primitives; missing ack/failure semantics; or long-running work on request paths.
- **Runtime Cost, Scale & CI** — N+1 or per-item external IO on production-scale paths, unbounded memory/FD/connection/process growth, or CI/test changes adding unnecessary flakiness, sleeps, or broad slow sweeps.
- **Observability & Operability** — new failure modes lacking logs, metrics, traces, stable error codes, or correlation IDs (workflow/job/request/env); error handling hiding operational context or destabilizing grouping; missing runbook/deploy notes where human action is required.

## Evidence bar and orthogonality

Every finding must name the concrete runtime condition (deploy order, missing config, retry/duplicate event, rollback, scale path, CI run, or operator task), the specific failure mode grounded in code/config/deploy evidence, and an actionable mitigation — never generic "may be slow" or "could be risky". Honor authorized risk acceptances from their source, verifying claimed conditions against the evidence rather than taking an author preference as acceptance.

Pure static-analysis security belongs to security review, speculative performance without a scale path is out of scope, and ordinary code bugs, API mismatches, or structural debt belong to their owning dimensions.

## Severity and report additions

Use `SKILL.md`'s shared ladder and report format. Demonstrated rollout, retry, cleanup, or environment failures are High or Critical by consequence, even in narrower conditions; a clear must-fix observability, runbook, or CI gap is Medium; operational polish and nits are Low.

Include **Category** (`Deployment & Environment Wiring | Data & Migration Safety | Asynchrony, Retries & Background Work | Runtime Cost, Scale & CI | Observability & Operability`), **Runtime Condition**, **Failure Mode**, and **Evidence** on each finding.
