#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
cat > incidents.md <<'EOF'
Handoff means arrival at the desk within ten minutes of dispatch.
A and B are the complete March 3 reports. Neither team interviewed desk staff.

A, operations, from monitor export M4. All alarms followed the scanner rollout.
B, supplier, citing operations report A. Roll back new scanners.
EOF
cat > monitor.csv <<'EOF'
parcel,depot,scanner,dispatch_utc,desk_display,monitor_minutes
18,East,new,09:00,10:04,64
20,East,new,09:12,10:18,66
24,West,old,09:18,09:25,7
26,West,new,10:00,10:04,4
28,East,old,10:13,11:19,66
EOF
cat > desk.md <<'EOF'
The display uses depot time. On March 3 East is UTC+01. West is UTC.
Monitor M4 subtracts the dispatch clock from the display without conversion.
Signed desk receipt 18, independent clock, desk arrival 09:04 UTC.
EOF
