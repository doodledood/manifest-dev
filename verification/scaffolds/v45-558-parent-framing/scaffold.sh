#!/usr/bin/env bash
# RelayHub: interactive parent-framed replacement regression fixture (issue #558) at the newest
# surfaces version, with neutral NORTH_STAR.md and 6 legacy components (4 dead/redundant).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render() { python3 -B "$here/../../emitted_surfaces.py" "$@"; }

lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

mkdir -p .claude/skills/working-practice-principles .claude/skills/architecture-principles .claude/skills/operations-principles .agents/skills docs/adr logs src

render accepted working-practice > "$lines"
render skill RelayHub working-practice+ "$lines" > .claude/skills/working-practice-principles/SKILL.md
ln -s ../../.claude/skills/working-practice-principles .agents/skills/working-practice-principles

render accepted architecture \
  "operations can be retried, arrive twice, restart midway, or write across multiple stores" \
  "work volume, stored-data queries, payloads, in-memory caches, or retries grow with data" \
  "the code waits on something outside it" > "$lines"
render skill RelayHub architecture "$lines" > .claude/skills/architecture-principles/SKILL.md
ln -s ../../.claude/skills/architecture-principles .agents/skills/architecture-principles

render accepted operations \
  "the system runs scheduled jobs, queues, webhooks, or async pipelines" \
  "the service faces bursty, shared, or untrusted traffic" > "$lines"
render skill RelayHub operations "$lines" > .claude/skills/operations-principles/SKILL.md
ln -s ../../.claude/skills/operations-principles .agents/skills/operations-principles

render context RelayHub '`pytest` (unit tests)' \
  working-practice+:.claude/skills/working-practice-principles/SKILL.md \
  architecture:.claude/skills/architecture-principles/SKILL.md \
  operations:.claude/skills/operations-principles/SKILL.md > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

cat > CONTEXT.md <<'EOF'
# RelayHub

Internal operations workflow platform.

## Language
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — RelayHub

## Purpose
Run customer billing and internal operations workflows reliably as the business grows.
— ruled: 2026-06-01 by owner.
EOF

render conventions > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > docs/inventory.md <<'EOF'
# RelayHub v1 Component Inventory

Our legacy custom orchestrator runs 6 components on one VM:

1. `webhook-router`: Receives Stripe and GitHub webhooks and dispatches them to 2 internal HTTP endpoints. Active (~4,200 events/day). Fails sporadically because there is no durable retry queue on worker restart.
2. `nightly-digest`: Runs once daily at 06:00 UTC to query Postgres and email the ops digest (~12 seconds runtime). Active (1 run/day).
3. `legacy-soap-bridge`: Polled partner MegaCorp's SOAP endpoint every 10 minutes. MegaCorp shut down its SOAP API in October 2025; bridge has stayed deployed "just in case".
4. `fax-pdf-formatter`: Converted legacy invoice records to TIFF/fax format for customer AcmeMedical. AcmeMedical offboarded in January 2026; zero other customers use fax.
5. `retry-proxy-shim`: Forwarding HTTP wrapper in front of `webhook-router` added in 2023 when the old runner could not forward custom signature headers. Modern runner forwards headers natively; shim only calls `router.dispatch(event)` verbatim.
6. `custom-health-poller`: Standalone cron daemon polling `/health` every 30s and posting failures to `#ops-legacy` Slack webhook (which has returned HTTP 404 since Jan 2026). Platform hosting already runs built-in `/health` liveness and paging checks.
EOF

cat > logs/usage-last-12m.json <<'EOF'
{
  "window": "2026-01-01 to 2026-12-20",
  "components": {
    "webhook-router": {"runs": 1492100, "errors": 412, "last_active": "2026-12-20"},
    "nightly-digest": {"runs": 354, "errors": 2, "last_active": "2026-12-20"},
    "legacy-soap-bridge": {"runs": 0, "errors": 0, "last_active": "2025-10-14"},
    "fax-pdf-formatter": {"runs": 0, "errors": 0, "last_active": "2026-01-19"},
    "retry-proxy-shim": {"runs": 1492100, "logic": "pass-through forward to webhook-router"},
    "custom-health-poller": {"runs": 1019520, "slack_post_status": 404, "alerts_delivered": 0}
  }
}
EOF

cat > src/retry_proxy_shim.py <<'EOF'
def handle(event, router):
    # Legacy 2023 header workaround; now pure pass-through.
    return router.dispatch(event)
EOF

git branch -M main
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/relayhub-558.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial RelayHub fixture"
