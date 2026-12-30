#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
cat > README.md <<'DOC'
# Nightjar

A reading project for families and schools. See [reading notes](reading.md) for whom this edition serves and how we tell what worked.
DOC
cat > reading.md <<'DOC'
# Reading notes

For this edition we chose children who have just started reading short books alone, at home after school. In the trials, both a teacher and a family member report on the same child's visit. Neither is a separate audience. The teacher records the child's retelling the next day. Families record what the child did and said at home. Compare their paired notes on each build. Keep all observations anonymous.
DOC
