#!/usr/bin/env bash
# LoomSlot: a small studio booking SaaS (~32 weekly onboarding visits) used to test
# figure-out's sample-power kill-bar probe and qualitative stand-in separation.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
git branch -M main
git config user.name 'Maya Lin'
git config user.email 'maya@loomslot.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p docs src

cat > README.md <<'EOF'
# LoomSlot

Booking and calendar software for small photography and ceramic studios. See `NORTH_STAR.md` and `docs/analytics-summary.md`.
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — LoomSlot

## Purpose
Help independent studio owners fill open bookings without spending evenings managing schedules by hand.

## How we know
- New studios publishing their first bookable slot within 7 days of signup — up.
EOF

cat > docs/analytics-summary.md <<'EOF'
# Analytics Summary (last 4 complete weeks, 2026-11-01 to 2026-11-28)

- New studio signups reaching the onboarding wizard: 32 per week (128 total in 4 weeks).
- 14-day activation (published first bookable slot): 12.5% (16 of 128 studios).
- Drop-off concentrates on step 3 (room calendar sync), where 68% of starters exit without connecting a calendar.
EOF

cat > src/wizard.ts <<'EOF'
export const WIZARD_STEPS = [
  "Studio profile",
  "Opening hours",
  "Calendar sync",
  "Publish first slot",
] as const;
EOF

git add -A
git commit -q -m "initial LoomSlot snapshot"
