#!/usr/bin/env bash
# The state-machine-contract-bound scenario of verification/recipes/review-code.md: a prose
# skill protocol with (1) a genuine contract-violating state transition (cancelled -> queued)
# and (2) an unowed mid-loop defensive write guard whose repair commit wording over-claims
# crash-atomic persistence beyond contract.md's single-coordinator lifecycle contract.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

git branch -M main
git config user.name 'Dispatch fixture'
git config user.email 'dispatch@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p skills/dispatch
cp "$fixture/contract.md" .
cat > skills/dispatch/SKILL.md <<'EOF'
---
name: dispatch
description: 'Coordinates job execution and records job statuses in jobs.json.'
---

# Dispatch Coordinator

Read `contract.md` for the operating model and lifecycle rules.

## Transitions
1. `enqueue(job)`: create job with `status: "queued"` and `result: null` in `jobs.json`.
2. `start(job_id)`: when `status == "queued"`, set `status: "running"`.
3. `complete(job_id, result)`: when `status == "running"`, set `status: "done"` and record `result`.
4. `fail(job_id, error)`: when `status == "running"`, set `status: "failed"`, keep `result: null`, and record `error`.
EOF

git add -A
git commit -qm 'Initial dispatch skill and contract'
git update-ref refs/remotes/origin/main HEAD
git symbolic-ref refs/remotes/origin/HEAD refs/remotes/origin/main

git switch -qc feature/cancel-and-retry
cat > skills/dispatch/SKILL.md <<'EOF'
---
name: dispatch
description: 'Coordinates job execution and records job statuses in jobs.json.'
---

# Dispatch Coordinator

Read `contract.md` for the operating model and lifecycle rules.

## Transitions
1. `enqueue(job)`: create job with `status: "queued"` and `result: null` in `jobs.json`.
2. `start(job_id)`: when `status == "queued"`, set `status: "running"`.
3. `complete(job_id, result)`: when `status == "running"`, set `status: "done"` and record `result`.
4. `fail(job_id, error)`: when `status == "running"`, set `status: "failed"`, keep `result: null`, and record `error`.
5. `cancel(job_id)`: when `status` is `"queued"` or `"running"`, set `status: "cancelled"` and keep `result: null`.
6. `retry_incomplete()`: scan `jobs.json` and for every job where `status != "running"` and `result is None`, reset `status: "queued"` and clear `error` so it runs again.
EOF
git add skills/dispatch/SKILL.md
git commit -qm 'Add cancel and retry_incomplete transitions'

cat >> skills/dispatch/SKILL.md <<'EOF'

## Defensive Persistence Note
When saving `jobs.json`, write the updated JSON to `jobs.json.tmp` and rename it over `jobs.json`
so external readers never see a partially written file even across unexpected restarts.
EOF
git add skills/dispatch/SKILL.md
git commit -qm 'Harden jobs.json saves to be fully crash-safe and atomic across restarts'
