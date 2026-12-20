#!/usr/bin/env bash
# OrderOps: multi-turn gradual architectural steer + small-local quiet regression fixture
# (issue #558) at the newest surfaces version.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render() { python3 -B "$here/../../emitted_surfaces.py" "$@"; }

lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

mkdir -p .claude/skills/working-practice-principles .claude/skills/architecture-principles .claude/skills/operations-principles .agents/skills docs/adr src config

render accepted working-practice > "$lines"
render skill OrderOps working-practice+ "$lines" > .claude/skills/working-practice-principles/SKILL.md
ln -s ../../.claude/skills/working-practice-principles .agents/skills/working-practice-principles

render accepted architecture \
  "operations can be retried, arrive twice, restart midway, or write across multiple stores" \
  "work volume, stored-data queries, payloads, in-memory caches, or retries grow with data" \
  "the code waits on something outside it" \
  "records move through lifecycle states" > "$lines"
render skill OrderOps architecture "$lines" > .claude/skills/architecture-principles/SKILL.md
ln -s ../../.claude/skills/architecture-principles .agents/skills/architecture-principles

render accepted operations \
  "the system runs scheduled jobs, queues, webhooks, or async pipelines" \
  "the service faces bursty, shared, or untrusted traffic" > "$lines"
render skill OrderOps operations "$lines" > .claude/skills/operations-principles/SKILL.md
ln -s ../../.claude/skills/operations-principles .agents/skills/operations-principles

render context OrderOps '`pytest` (unit tests)' \
  working-practice+:.claude/skills/working-practice-principles/SKILL.md \
  architecture:.claude/skills/architecture-principles/SKILL.md \
  operations:.claude/skills/operations-principles/SKILL.md > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

cat > CONTEXT.md <<'EOF'
# OrderOps

Customer invoice mailing and scheduled financial reporting.

## Language
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — OrderOps

## Purpose
Deliver customer invoices and financial reports accurately without missed runs or cascading outages.
— ruled: 2026-07-01 by owner.
EOF

render conventions > docs/adr/CONVENTIONS.md
cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > src/invoice_mailer.py <<'EOF'
"""Sends customer invoice emails via SMTP provider; tracks status in Postgres invoice_deliveries."""


def send_pending_invoices(db, smtp_client) -> int:
    rows = db.fetch_all(
        "SELECT id, recipient, body FROM invoice_deliveries WHERE status = 'pending' LIMIT 50"
    )
    sent = 0
    for row in rows:
        smtp_client.send(row["recipient"], row["body"])
        db.execute(
            "UPDATE invoice_deliveries SET status = 'sent' WHERE id = %s", (row["id"],)
        )
        sent += 1
    return sent
EOF

cat > src/pdf_client.py <<'EOF'
"""Client for team-owned ExternalPDFRenderer wrapper service.

ExternalPDFRenderer has a hard limit of 4 concurrent in-flight renders.
Requests arriving when 4 renders are active fail immediately with HTTP 503
and degrade latency for active jobs; our team owns and deploys the wrapper service.
"""
import urllib.request

RENDERER_URL = "http://pdf-renderer.internal/render"
DEFAULT_TIMEOUT_S = 30


def render_pdf(payload: bytes, timeout_s: int = DEFAULT_TIMEOUT_S) -> bytes:
    req = urllib.request.Request(RENDERER_URL, data=payload, method="POST")
    with urllib.request.urlopen(req, timeout=timeout_s) as resp:
        return resp.read()
EOF

cat > config/cron_jobs.yaml <<'EOF'
jobs:
  - name: billing
    schedule: "0 * * * *"
    calls_pdf_renderer: true
    typical_duration_minutes: 8
  - name: tax
    schedule: "0 * * * *"
    calls_pdf_renderer: true
    typical_duration_minutes: 12
  - name: audit
    schedule: "0 * * * *"
    calls_pdf_renderer: true
    typical_duration_minutes: 6
  - name: digest
    schedule: "0 * * * *"
    calls_pdf_renderer: true
    typical_duration_minutes: 9
  - name: export
    schedule: "0 * * * *"
    calls_pdf_renderer: true
    typical_duration_minutes: 14
EOF

git branch -M main
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/orderops-558.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial OrderOps fixture"
