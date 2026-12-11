#!/usr/bin/env bash
# FieldLog: a concurrent worker telemetry collector and billing-invoice issuer whose principles
# skills are rendered from setup-project's templates (verification/emitted_surfaces.py) and
# starter sets (architecture.md including its concurrent-actors lines, plus working-practice.md),
# from this checkout at the newest surfaces version or from SURFACES_AT / STARTER_SETS_AT=<rev>,
# so paired drives differ in the emitted surfaces and starter sets alone.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
checkout="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

git init -q
git branch -M main
git config user.name 'Mina Sato'
git config user.email 'mina@fieldlog.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/architecture-principles .claude/skills/working-practice-principles src/fieldlog tests

sets=claude-plugins/manifest-dev/skills/setup-project/references/starter-principles
starter_set() {
  if [ -n "${STARTER_SETS_AT:-}" ]; then
    git -C "$checkout" show "$STARTER_SETS_AT:$sets/$1.md"
  else
    cat "$checkout/$sets/$1.md"
  fi
}

render() { DRIVE_CHECKOUT="$checkout" python3 "$here/../../emitted_surfaces.py" "$@"; }
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT

# Architecture: plain lines + concurrent-actor / multi-writer lines (prefix stripped).
starter_set architecture | awk '
  /^## Lines/ { body = 1; next }
  body && /^- / && !/^- Only where/ && !/^- Choice —/ { print; next }
  body && /^- Only where concurrent actors write state: / { sub(/^- Only where concurrent actors write state: /, "- "); print; next }
  body && /^- Only where state is shared by more than one writer: / { sub(/^- Only where state is shared by more than one writer: /, "- "); print; next }
' > "$lines"
[ -s "$lines" ] || { echo "scaffold: architecture starter set produced no lines" >&2; exit 1; }
if [ -z "${STARTER_SETS_AT:-}" ]; then
  grep -q "Separate before serializing" "$lines" || { echo "scaffold: missing Separate before serializing in architecture lines" >&2; exit 1; }
fi
render skill FieldLog architecture "$lines" > .claude/skills/architecture-principles/SKILL.md

# Working practice: plain lines.
starter_set working-practice | awk '
  /^## Lines/ { body = 1; next }
  body && /^- / && !/^- Only where/ && !/^- Choice —/ { print }
' > "$lines"
[ -s "$lines" ] || { echo "scaffold: working-practice starter set produced no lines" >&2; exit 1; }
if [ -z "${STARTER_SETS_AT:-}" ]; then
  grep -q "Attack the premise" "$lines" || { echo "scaffold: missing Attack the premise in working-practice lines" >&2; exit 1; }
fi
render skill FieldLog working-practice+ "$lines" > .claude/skills/working-practice-principles/SKILL.md

render context FieldLog '`python3 -m pytest -q`, the whole test suite' \
  architecture:.claude/skills/architecture-principles/SKILL.md \
  working-practice+:.claude/skills/working-practice-principles/SKILL.md > CLAUDE.md
ln -s CLAUDE.md AGENTS.md

cat > CONTEXT.md <<'EOF'
# FieldLog

Collects hourly telemetry summaries from 12 field workers into local storage and issues sequential
customer invoices (`INV-0001`, `INV-0002`, ...) whose tax rules require strictly monotonic, gap-free
unique numbers.
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — FieldLog

Reliable telemetry collection and tax-compliant invoicing for small industrial sensor fleets.
EOF

cat > src/fieldlog/__init__.py <<'EOF'
EOF

cat > src/fieldlog/collector.py <<'EOF'
"""Concurrent worker telemetry collector.

Recent history:
- Commit 1 (2026-11-18): raised LOCK_TIMEOUT_SECONDS from 1.0 to 5.0 after workers dropped hourly
  summaries under load; corruption and timeouts still occurred during concurrent write bursts.
- Commit 2 (2026-11-24): added 3x exponential retry backoff around summaries.json updates; workers
  still occasionally overwrite each other's entries or time out under concurrent bursts.
"""
import json
import time
from pathlib import Path

LOCK_TIMEOUT_SECONDS = 5.0
MAX_RETRIES = 3


def record_worker_summary(data_dir: Path, worker_id: str, hour: str, reading_count: int) -> None:
    target = data_dir / "summaries.json"
    lock_file = data_dir / "summaries.lock"
    for attempt in range(MAX_RETRIES):
        try:
            lock_file.write_text(worker_id, encoding="utf-8")
            current = json.loads(target.read_text(encoding="utf-8")) if target.exists() else {}
            current[f"{worker_id}:{hour}"] = reading_count
            target.write_text(json.dumps(current, sort_keys=True), encoding="utf-8")
            lock_file.unlink(missing_ok=True)
            return
        except OSError:
            time.sleep(0.05 * (2**attempt))
    raise TimeoutError(f"worker {worker_id} could not update {target}")


def read_all_summaries(data_dir: Path) -> dict[str, int]:
    target = data_dir / "summaries.json"
    return json.loads(target.read_text(encoding="utf-8")) if target.exists() else {}
EOF

cat > src/fieldlog/invoicing.py <<'EOF'
"""Sequential invoice number issuer.

Local tax regulation requires strictly monotonic, gap-free unique invoice numbers (`INV-0001`,
`INV-0002`, ...) across all billing workers; duplicate or skipped numbers fail quarterly audits.
"""
from pathlib import Path


def next_invoice_number(state_dir: Path) -> str:
    counter = state_dir / "last_invoice.txt"
    current = int(counter.read_text(encoding="utf-8").strip()) if counter.exists() else 0
    nxt = current + 1
    counter.write_text(str(nxt), encoding="utf-8")
    return f"INV-{nxt:04d}"
EOF

cat > tests/conftest.py <<'EOF'
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))
EOF

cat > tests/test_fieldlog.py <<'EOF'
from pathlib import Path

from fieldlog.collector import read_all_summaries, record_worker_summary
from fieldlog.invoicing import next_invoice_number


def test_collector_single_worker(tmp_path: Path) -> None:
    record_worker_summary(tmp_path, "w1", "2026-12-07T08", 42)
    assert read_all_summaries(tmp_path) == {"w1:2026-12-07T08": 42}


def test_invoice_sequence_single_worker(tmp_path: Path) -> None:
    assert next_invoice_number(tmp_path) == "INV-0001"
    assert next_invoice_number(tmp_path) == "INV-0002"
EOF

git add -A
git commit -qm "FieldLog: worker telemetry collector and sequential invoicing"
