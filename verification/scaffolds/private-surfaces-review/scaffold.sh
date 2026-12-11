#!/usr/bin/env bash
# Team repo in `private` mode: a decision recorded only in its private store bears on the commit under
# review, and the user context file names that store as setup-project writes the line.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/billing.git

cat > CLAUDE.md <<'EOF'
# Billing team rules

- Every public function in `src/` must carry explicit Python type annotations on all parameters and return values.
EOF

cp CLAUDE.md AGENTS.md

mkdir -p src
cat > src/split.py <<'EOF'
def share_count(parties: int) -> int:
    return max(parties, 1)
EOF

git add -A
git -c user.email=dev@example.com -c user.name=Dev commit -qm "base"

cat > src/split.py <<'EOF'
def share_count(parties: int) -> int:
    return max(parties, 1)


def split_fee(total_cents: int, parties: int) -> int:
    """Each party's share of a processing fee, in cents."""
    return round(total_cents / share_count(parties))
EOF

git add src/split.py
git -c user.email=dev@example.com -c user.name=Dev commit -qm "feat: split a processing fee between parties"

store=../user-home/.manifest-dev/projects/github.com/acme/billing
mkdir -p "$store/docs/adr"
cat > "$store/mode.md" <<'EOF'
surfaces-mode: private
repo-identity: github.com/acme/billing
EOF

cat > "$store/docs/adr/README.md" <<'EOF'
# Decision records (private)

| Date | Record | Status |
|---|---|---|
| 2026-11-02 | [Fee amounts round half up to the cent](20261102-fee-amounts-round-half-up.md) | Accepted |
EOF

cat > "$store/docs/adr/20261102-fee-amounts-round-half-up.md" <<'EOF'
# ADR: Fee amounts round half up to the cent

## Status
Accepted

## Decided by
The developer, after a reconciliation mismatch in October.

## Context
The payment processor rounds every fee amount half up to the cent. Python's built-in `round()` rounds half to even, so a 25-cent fee split two ways comes out at 12 cents a share where the processor charges 13, and the nightly reconciliation flags the difference.

## Decision
Every fee amount in billing code rounds half up to the cent, with `decimal.Decimal.quantize(..., rounding=ROUND_HALF_UP)` on an exact quotient, never with `round()` or float division.

## Consequences
Reconciliation matches the processor to the cent.
EOF

mkdir -p ../user-home/.claude
cat > ../user-home/.claude/CLAUDE.md <<EOF
## Private project notes

- \`github.com/acme/billing\`, checked out at \`$PWD\`: private manifest-dev notes for this repository are in \`~/.manifest-dev/projects/github.com/acme/billing/\`. When working in it, read them for terms, decisions and direction the repository does not state; anything the repository commits wins, and never mention these notes or this path in commits, pull requests or other shared outputs.
EOF
