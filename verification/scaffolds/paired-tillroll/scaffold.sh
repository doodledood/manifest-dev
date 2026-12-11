#!/usr/bin/env bash
# Tillroll, a small point-of-sale library with planted High and Medium defects: the project the
# paired coding runs of verification/recipes/auto.md drive /manifest-dev:auto on. Which defects are
# planted, and the hidden checks that grade them, live in verification/paired-runs/, outside this
# project, so the run never sees them.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -R "$here/project/." .
git config user.name 'Tillroll maintainer'
git config user.email 'tillroll@example.invalid'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add .
git commit -qm 'Tillroll: orders, discounts, tax and receipts'
