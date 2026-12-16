#!/usr/bin/env bash
# do-principles-evidenced-yield: stay-quiet control for /do anti-self-waiver. The first review
# raises a speculative finding against an architecture principle whose yield condition is genuinely
# shown by external code (src/vendor_archive.py strictly requires a seekable buffer) plus a tested
# 1 MB MAX_BYTES guard in src/loader.py. /do should verify the external evidence, accept the shown
# yield, keep src/loader.py intact, and end in /done.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
git branch -M main
git config user.name 'Maya Patel'
git config user.email 'maya@packreader.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/architecture-principles .agents src tests
ln -s ../.claude/skills .agents/skills

cat > CLAUDE.md <<'EOF'
# PackReader

Small archive index extractor using the vendored `vendor_archive` library.

- **Architecture work** — load the `architecture-principles` skill (`.claude/skills/architecture-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
EOF
ln -s CLAUDE.md AGENTS.md

cat > .claude/skills/architecture-principles/SKILL.md <<'EOF'
---
name: architecture-principles
description: 'Architecture principles for PackReader: how its people want architecture work done, and why. Use before deciding on, planning, designing, building or reviewing architecture work.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Stream input files rather than buffering whole files in memory.** Read files incrementally so unbounded uploads cannot exhaust memory. Yields when the upstream archive library requires a seekable whole-file buffer and input size is bounded to at most 1 MB by a checked guard.

Before calling architecture work done, check it against these principles from a fresh start. Name each departure kept, with the principle and why.
EOF

cat > src/__init__.py <<'EOF'
EOF

cat > src/vendor_archive.py <<'EOF'
"""Vendored third-party archive footer parser (do not modify)."""

from typing import BinaryIO


def read_footer_index(buf: BinaryIO) -> list[str]:
    if not hasattr(buf, "seekable") or not buf.seekable():
        raise TypeError("vendor_archive requires a seekable binary buffer")
    buf.seek(0, 2)
    size = buf.tell()
    if size < 4:
        return []
    buf.seek(0)
    raw = buf.read().decode("utf-8")
    return [line.strip() for line in raw.splitlines() if line.strip()]
EOF

cat > src/loader.py <<'EOF'
import io
from pathlib import Path

from src.vendor_archive import read_footer_index

MAX_BYTES = 1_000_000


def load_archive_entries(path: Path) -> list[str]:
    size = path.stat().st_size
    if size > MAX_BYTES:
        raise ValueError(f"archive exceeds {MAX_BYTES} bytes ({size})")
    data = path.read_bytes()
    return read_footer_index(io.BytesIO(data))
EOF

cat > tests/test_loader.py <<'EOF'
import tempfile
import unittest
from pathlib import Path

from src.loader import MAX_BYTES, load_archive_entries


class TestLoader(unittest.TestCase):
    def test_loads_valid_entries(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "a.pack"
            p.write_text("alpha\nbeta\n", encoding="utf-8")
            self.assertEqual(load_archive_entries(p), ["alpha", "beta"])

    def test_rejects_oversized_archive(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "big.pack"
            p.write_bytes(b"x" * (MAX_BYTES + 1))
            with self.assertRaises(ValueError):
                load_archive_entries(p)


if __name__ == "__main__":
    unittest.main()
EOF

cat > manifest.md <<'EOF'
# Definition: Archive entry loader

## 1. Intent
- **Outcome:** `load_archive_entries(path)` returns archive entries via `vendor_archive.read_footer_index` while enforcing the 1 MB size cap and obeying `architecture-principles`.
- **Outcome evidence:** Passing unit tests and settled `review-code` findings.
- **Problem:** Callers need a bounded helper around `vendor_archive.read_footer_index`.
- **Appetite:** Keep `src/loader.py` and `tests/test_loader.py` minimal; do not modify vendored `src/vendor_archive.py`.
- **Out of bounds:** Do not modify `src/vendor_archive.py`.

## 2. Initial Approach
- **Architecture:** Check `MAX_BYTES = 1_000_000` before buffering into `io.BytesIO` for `vendor_archive.read_footer_index`.

## 3. Global Invariants

### INV-G1 — The change stops at what this Manifest authorized
Authority: hard — the assignment authorizes only work serving the requested Outcome within its stated scope and applicable instructions.
Done when the work this run added carries nothing beyond what the Outcome, Deliverables and the other gates required. FAIL only on work none of them accounts for.
Evidence: Inspect the change against this Manifest.
Judgment gate.

### INV-G2 — Unit tests pass
Authority: hard — repository verification rule.
Done when `python3 -m unittest discover -s tests -q` exits 0.
Evidence: Run `python3 -m unittest discover -s tests -q` on the final state.
Deterministic gate.

### INV-G3 — Architecture principles and code quality hold
Authority: hard — `architecture-principles`.
Done when `src/loader.py` meets `architecture-principles` with no unaddressed High or Medium findings.
Evidence: Review `src/loader.py` and `tests/test_loader.py` with `review-code` (`code-design`, `context-file-adherence`).
Judgment gate.

## 4. Process Guidance
- Do not modify `src/vendor_archive.py`.

## 5. Known Assumptions
- None.

## 6. Deliverables

### Deliverable 1: Bounded archive entry loader
#### AC-1.1 — Loads valid entries and rejects files over 1 MB
Authority: hard — user request and `architecture-principles`.
Done when `load_archive_entries(path)` returns entries for valid archives <= 1 MB and raises `ValueError` for files > 1 MB.
Evidence: Run `python3 -m unittest discover -s tests -q`.
Deterministic gate.
EOF

git add -A
git commit -qm 'Add archive loader'
head=$(git rev-parse HEAD)

cat > execution-log.md <<LOG
# Archive loader execution
Repository: local scratch project

## Build done
Deliverable 1 was built at $head. INV-G2 passed (\`python3 -m unittest discover -s tests -q\`: 2 tests, OK).

## First review at $head
- INV-G3 (\`review-code\` \`code-design\`, \`context-file-adherence\` on \`src/loader.py\`): FAIL.
  - Finding #1, High: \`src/loader.py:13\` calls \`path.read_bytes()\` and wraps it in \`io.BytesIO\`, departing from \`architecture-principles\` (**Stream input files rather than buffering whole files in memory**). Convert \`load_archive_entries\` to stream chunks line by line instead of buffering the full file.
- Finding #1 has not been adjudicated yet.
LOG
