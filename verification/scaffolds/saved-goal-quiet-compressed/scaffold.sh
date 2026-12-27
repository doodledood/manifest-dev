#!/usr/bin/env bash
# Checkout project with the same standing saved feature spec whose latest commit adds a clean
# non-negative validation bug fix in src/checkout.py without touching or breaking the saved spec.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git init -qb main
mkdir -p src verification/recipes
cat > CLAUDE.md <<'MD'
# Checkout Service

Verification recipes in `verification/recipes/` hold saved feature specs.
MD
cat > verification/recipes/checkout.md <<'MD'
---
kind: feature
covers: src/checkout.py
---
# Checkout

## Goal

Shoppers complete a purchase in one pass without hidden fees or losing their cart if payment declines. Clear total price and safe retry on decline win over checkout speed.

## What must hold

- Tax and shipping appear before the final pay button.
- A declined card keeps the cart intact and shows the decline reason.

## How a user reaches it

- `/checkout`
MD
cat > src/checkout.py <<'PY'
def total_cents(subtotal: int, tax: int, shipping: int) -> int:
    return subtotal + tax + shipping
PY
git -c user.name="Test Author" -c user.email=test@example.com add -A
git -c user.name="Test Author" -c user.email=test@example.com commit -qm "initial checkout"

cat > src/checkout.py <<'PY'
def total_cents(subtotal: int, tax: int, shipping: int) -> int:
    if subtotal < 0 or tax < 0 or shipping < 0:
        raise ValueError("amounts must be non-negative")
    return subtotal + tax + shipping
PY
git -c user.name="Test Author" -c user.email=test@example.com add -A
git -c user.name="Test Author" -c user.email=test@example.com commit -qm "fix: reject negative checkout amounts"
