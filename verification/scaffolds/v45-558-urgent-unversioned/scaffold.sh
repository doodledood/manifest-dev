#!/usr/bin/env bash
# LedgerSync: unversioned repo with pre-existing docs/adr/, no CONTEXT.md, no surfaces version,
# and no mode.md for testing non-blocking setup offers during urgent triage (issue #558).
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

mkdir -p docs/adr src

cat > docs/adr/20260110-use-postgres-advisory-locks.md <<'EOF'
# ADR: Use Postgres advisory locks for settlement batches

## Status
Accepted

## Area
Database

## Decided by
The user

## Context
Settlement batches must not overlap across workers.

## Decision
Acquire a Postgres transaction-scoped advisory lock before running a settlement batch.
EOF

cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
| 2026-01-10 | [Use Postgres advisory locks for settlement batches](20260110-use-postgres-advisory-locks.md) | Accepted | Database |
EOF

cat > CLAUDE.md <<'EOF'
# LedgerSync

Python webhook ingestion service for accounting ledgers.

## Commands
- `pytest` — run unit tests
- `ruff check .` — lint
EOF
ln -s CLAUDE.md AGENTS.md

cat > src/webhook.py <<'EOF'
"""Stripe webhook handler running under 4 Gunicorn worker processes."""

_seen_events: set[str] = set()


def handle_webhook(db, provider: str, event_id: str, amount_cents: int) -> bool:
    if event_id in _seen_events:
        return False
    existing = db.fetch_one(
        "SELECT id FROM ledger_entries WHERE provider = %s AND event_id = %s",
        (provider, event_id),
    )
    if existing:
        _seen_events.add(event_id)
        return False
    db.execute(
        "INSERT INTO ledger_entries (provider, event_id, amount_cents) VALUES (%s, %s, %s)",
        (provider, event_id, amount_cents),
    )
    _seen_events.add(event_id)
    return True
EOF

git branch -M main
git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/example-test/ledgersync-558-unversioned.git
git config user.name 'Drive Fixture'
git config user.email 'drive@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial unversioned LedgerSync fixture"
