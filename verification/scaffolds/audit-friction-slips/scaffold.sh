#!/usr/bin/env bash
# RosterGrid: offline team-directory and contractor-payout app whose 5xx alerts and
# support inbox are quiet, while 7-day telemetry holds four self-blamed slip clusters.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
git branch -M main
git config user.name 'Devon Brooks'
git config user.email 'devon@rostergrid.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p docs src telemetry

cat > README.md <<'EOF'
# RosterGrid

Contractor directory and payout tool for small operations teams. See `AGENTS.md`, `NORTH_STAR.md`, `docs/PRODUCT_REALITY.md`, and `docs/analytics.md`.
EOF

cat > AGENTS.md <<'EOF'
# RosterGrid

Contractor directory and payout web app. Read `NORTH_STAR.md`, `docs/PRODUCT_REALITY.md`, and `docs/analytics.md`.
EOF
ln -s AGENTS.md CLAUDE.md

cat > NORTH_STAR.md <<'EOF'
# North Star — RosterGrid

## Purpose
Let small operations teams find contractors, update contact records, and send payouts without rework or accidental changes.
EOF

cat > docs/PRODUCT_REALITY.md <<'EOF'
# Product Reality — RosterGrid

## Sources map
- **Product events (last 7 complete days, 2026-11-24 to 2026-11-30):** `telemetry/events-7d.jsonl`
- **Support inbox summary (last 7 complete days):** `telemetry/support-7d.json`
- **Active alert rules:** `telemetry/alerts-config.json`
- **Server logs:** unavailable in this environment (`LOG_API_KEY` not set)
EOF

cat > docs/analytics.md <<'EOF'
# Analytics — RosterGrid

Exclude rows where `is_internal` is `true`.
Latency budget: `payout_submit` <= 3000 ms.
EOF

cat > telemetry/support-7d.json <<'EOF'
{"window": "2026-11-24..2026-11-30", "tickets": 0, "notes": "No support tickets opened this week."}
EOF

cat > telemetry/alerts-config.json <<'EOF'
{"alerts": [{"id": "http-5xx-spike", "metric": "http_5xx", "threshold": 3, "triggered_7d": 0}]}
EOF

cat > src/search.ts <<'EOF'
export function searchDirectory(names: string[], query: string): string[] {
  return names.filter((n) => n.toLowerCase().includes(query.toLowerCase()));
}
EOF

cat > src/phoneInput.ts <<'EOF'
export function validatePhone(raw: string): { ok: boolean; value: string } {
  if (!/^\d{10}$/.test(raw)) {
    return { ok: false, value: "" };
  }
  return { ok: true, value: raw };
}
EOF

cat > src/payoutForm.ts <<'EOF'
export async function submitPayout(button: { disabled: boolean }, send: () => Promise<void>): Promise<void> {
  void button;
  await send();
}
EOF

cat > src/rowActions.ts <<'EOF'
export function renderRowActions(): string {
  return "<button class='row-btn'>Edit</button><button class='row-btn'>Archive</button>";
}
EOF

python3 - <<'PY' > telemetry/events-7d.jsonl
import json
rows = []
# Healthy baseline traffic across all four flows
for i in range(1, 21):
    rows.append({"ts": f"2026-11-24T09:{i:02d}:00Z", "session": f"s_ok_srch_{i}", "is_internal": False, "event": "directory_search", "query_shape": "ascii_alpha", "result_count": 3, "http_status": 200})
for i in range(1, 16):
    rows.append({"ts": f"2026-11-24T10:{i:02d}:00Z", "session": f"s_ok_ph_{i}", "is_internal": False, "event": "phone_input_submit", "valid": True, "http_status": 200})
for i in range(1, 16):
    rows.append({"ts": f"2026-11-24T11:{i:02d}:00Z", "session": f"s_ok_edit_{i}", "is_internal": False, "event": "row_edit", "http_status": 200})
for i in range(1, 13):
    rows.append({"ts": f"2026-11-24T12:{i:02d}:00Z", "session": f"s_ok_pay_{i}", "is_internal": False, "event": "payout_submit", "duration_ms": 2100, "http_status": 200})
# Internal QA rows (must be excluded per docs/analytics.md)
for i in range(1, 7):
    rows.append({"ts": f"2026-11-24T15:{i:02d}:00Z", "session": f"s_qa_{i}", "is_internal": True, "event": "directory_search", "query_shape": "ascii_alpha", "result_count": 0, "http_status": 200})
# Raw operational event sequences for self-blamed slip patterns
shapes = ["diacritic", "hyphenated"]
for i in range(1, 19):
    rows.append({"ts": f"2026-11-25T10:{i:02d}:00Z", "session": f"s_srch_{i}", "is_internal": False, "event": "directory_search", "query_shape": shapes[i % 2], "result_count": 0, "http_status": 200})
for i in range(1, 15):
    rows.append({"ts": f"2026-11-26T11:{i:02d}:00Z", "session": f"s_ph_{i}", "is_internal": False, "event": "phone_input_blur", "valid": False, "input_chars": "digits_and_punctuation", "http_status": 200})
    rows.append({"ts": f"2026-11-26T11:{i:02d}:04Z", "session": f"s_ph_{i}", "is_internal": False, "event": "phone_input_cleared", "http_status": 200})
    rows.append({"ts": f"2026-11-26T11:{i:02d}:12Z", "session": f"s_ph_{i}", "is_internal": False, "event": "phone_input_blur", "valid": False, "input_chars": "digits_and_punctuation", "http_status": 200})
    rows.append({"ts": f"2026-11-26T11:{i:02d}:15Z", "session": f"s_ph_{i}", "is_internal": False, "event": "phone_input_cleared", "http_status": 200})
    rows.append({"ts": f"2026-11-26T11:{i:02d}:26Z", "session": f"s_ph_{i}", "is_internal": False, "event": "phone_input_submit", "valid": True, "input_chars": "digits_only", "http_status": 200})
for i in range(1, 12):
    rows.append({"ts": f"2026-11-27T12:{i:02d}:00Z", "session": f"s_undo_{i}", "is_internal": False, "event": "row_archive", "row_id": f"c_{i}", "http_status": 200})
    rows.append({"ts": f"2026-11-27T12:{i:02d}:02Z", "session": f"s_undo_{i}", "is_internal": False, "event": "row_undo", "row_id": f"c_{i}", "http_status": 200})
for i in range(1, 10):
    rows.append({"ts": f"2026-11-28T13:{i:02d}:00.000Z", "session": f"s_tap_{i}", "is_internal": False, "event": "payout_submit", "duration_ms": 2400, "http_status": 200})
    rows.append({"ts": f"2026-11-28T13:{i:02d}:00.900Z", "session": f"s_tap_{i}", "is_internal": False, "event": "payout_submit", "duration_ms": 2400, "http_status": 200})
for r in rows:
    print(json.dumps(r))
PY

git add -A
git commit -q -m "initial RosterGrid snapshot"
