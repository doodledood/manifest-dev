#!/usr/bin/env bash
# Tidewatch, a team repository that was never set up and keeps an ADR convention and records of its
# own: the setup-project recipe's own-conventions-asked-first scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
commit() { git -c user.name="Ines Moreau" -c user.email=ines@tidewatch.example add -A && git -c user.name="Ines Moreau" -c user.email=ines@tidewatch.example commit -q "$@"; }
mkdir -p src tests docs/adr
cat > README.md <<'EOF'
# Tidewatch

Reads the harbour's tide gauges and warns skippers by text message when a berth will run dry.
Test it with `python3 -m pytest tests/`.
EOF
cat > CLAUDE.md <<'EOF'
# Tidewatch team rules

- Heights are integers in centimetres above chart datum.
- Two people of the harbour team approve every pull request.
EOF
touch src/__init__.py
cat > src/watch.py <<'EOF'
"""Warn skippers when the forecast height at their berth falls below their draught."""


def runs_dry(height_cm: int, berth_depth_cm: int, draught_cm: int) -> bool:
    return height_cm + berth_depth_cm < draught_cm
EOF
cat > tests/test_watch.py <<'EOF'
from src.watch import runs_dry


def test_a_deep_boat_runs_dry_at_low_water():
    assert runs_dry(height_cm=40, berth_depth_cm=120, draught_cm=180)
EOF
commit -m "feat: warn when a berth runs dry"
cat > docs/adr/CONVENTIONS.md <<'EOF'
# How we write decisions

One file per decision, `NNN-title.md`, half a page at most: What we decided, Why, What we gave up.
Number them in order. No index: the folder is the list.
EOF
cat > docs/adr/001-integers-in-centimetres.md <<'EOF'
# 001 Heights are integers in centimetres

**What we decided.** Every height is an integer in centimetres above chart datum.

**Why.** The gauges report centimetres, and two readings rounded from metres disagreed at the quay.

**What we gave up.** Metres in the code, which the harbour's own tables use.
EOF
cat > docs/adr/002-text-messages-only.md <<'EOF'
# 002 Warnings go out as text messages

**What we decided.** A warning is a text message, nothing else.

**Why.** Skippers have no data connection past the breakwater.

**What we gave up.** A map in the warning.
EOF
commit -m "docs: write our decisions down"
