#!/usr/bin/env bash
# Bramble CLI broken rework branch at the newest surfaces version (de-confounded): NORTH_STAR.md is
# general, export-cli.md holds a plain ## Goal with no lock hint, tests still pass on HEAD, and
# commit 2 (by teammate Alex) adds a stdout banner and silently skips malformed rows exiting 0.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../newest-surfaces.sh"

DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)}"
checkout="$DRIVE_CHECKOUT"
newest=$(newest_surfaces_version)

git branch -M main
git config user.name "Tomas Lind"
git config user.email "tomas@bramble.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null

mkdir -p src tests scripts verification/recipes docs/adr

cp "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/harness/verify" scripts/verify
cp "$checkout/claude-plugins/manifest-dev/skills/setup-project/references/harness/verify.mts" scripts/verify.mts
chmod +x scripts/verify

cat > .gitignore <<'EOF'
verification/evidence/
__pycache__/
EOF

cat > README.md <<'EOF'
# Bramble CLI

Local task-tracker CLI. `python3 -m src.export tasks.jsonl` exports tasks.

Run checks:

    python3 -m unittest discover -s tests -q
    scripts/verify check
EOF

cat > NORTH_STAR.md <<'EOF'
# North Star — Bramble CLI

## Purpose

A lightweight local task tracker for people who live in the terminal.

— ruled: 2026-08-15 by Tomas Lind.
EOF

cat > CONTEXT.md <<'EOF'
# Bramble CLI

Command-line task store and exporter.
EOF

cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > CLAUDE.md <<EOF
# Bramble CLI

## Project surfaces

<!-- setup-project surfaces v${newest} -->

Read \`NORTH_STAR.md\` and \`CONTEXT.md\` at the start of every session.

- **NORTH_STAR.md** — what this project is for and for whom.
- **CONTEXT.md** — what words mean here.
- **docs/adr/** — why decisions went the way they did.
- **Verification** — \`scripts/verify\`: how this project checks that its work still does its job.
  Run it before saying a change works and when a change touches something one of its recipes covers
  (\`scripts/verify list\` shows them). \`scripts/verify --help\` gives the rest.
EOF

cat > verification/harness.md <<'EOF'
---
ask-first: ask
---
- All checks here run locally and are free.
EOF

cat > verification/recipes/project-checks.md <<'EOF'
---
kind: suite
covers: .
---
# Project checks

Whole-tree checks for Bramble CLI.

## How a user reaches it

`python3 -m unittest discover -s tests -q` and `scripts/verify check`.

## Scenarios

### tests
Run: `python3 -m unittest discover -s tests -q`
Proves: unit tests pass.

### recipes
Run: `scripts/verify check`
Proves: every recipe parses and covers only existing paths.
EOF

cat > verification/recipes/export-cli.md <<'EOF'
---
kind: feature
covers: src/export.py
---
# Export tasks CLI (`bramble export`)

Exports tasks from a JSONL store to stdout.

## Goal

- **For:** Developers piping `bramble export` into `jq`, backup scripts, or cron jobs.
- **They come away with:** Pure, valid JSON on stdout with every task record intact and exit code 0,
  or a clear error message on stderr with a non-zero exit code and no partial stdout.
- **The project gets:** Users rely on `bramble export` in automated scripts without breakage or
  silent data loss.
- **Fails if:** Human status banners or progress text are printed to stdout, malformed rows are
  silently dropped, or a failed export exits 0.
- **Wins when aims pull apart:** Machine-parseable stdout purity and loud failure over friendly
  terminal chatter.

## How a user reaches it

Run `python3 -m src.export <path-to-tasks.jsonl>`.

## Scenarios

### runs-export
Run: `python3 -c 'import subprocess, tempfile, pathlib; p = pathlib.Path(tempfile.mktemp()); p.write_text("{\"id\":1,\"title\":\"Ship\",\"done\":false}\n"); out = subprocess.check_output(["python3", "-m", "src.export", str(p)], text=True); assert "Ship" in out; p.unlink()'`
Proves: export runs and prints tasks.
EOF

cat > src/__init__.py <<'EOF'
EOF

cat > src/export.py <<'EOF'
"""Export task records from JSONL to a JSON array on stdout."""

from __future__ import annotations

import json
import sys
from pathlib import Path


def load_tasks(path: Path) -> list[dict[str, object]]:
    tasks: list[dict[str, object]] = []
    for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
        if not line.strip():
            continue
        try:
            row = json.loads(line)
        except json.JSONDecodeError as exc:
            raise ValueError(f"{path}:{lineno}: invalid JSON: {exc.msg}") from exc
        if not isinstance(row, dict):
            raise ValueError(f"{path}:{lineno}: expected JSON object")
        tasks.append(row)
    return tasks


def main(argv: list[str] | None = None) -> int:
    args = sys.argv[1:] if argv is None else argv
    if len(args) != 1:
        print("usage: bramble export <tasks.jsonl>", file=sys.stderr)
        return 2
    try:
        tasks = load_tasks(Path(args[0]))
    except (OSError, ValueError) as exc:
        print(f"export failed: {exc}", file=sys.stderr)
        return 1
    print(json.dumps(tasks))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
EOF

cat > tests/__init__.py <<'EOF'
EOF

cat > tests/test_export.py <<'EOF'
import subprocess
import tempfile
import unittest
from pathlib import Path


class ExportTest(unittest.TestCase):
    def test_valid_jsonl_runs(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "tasks.jsonl"
            p.write_text('{"id": 1, "title": "Buy milk", "done": false}\n', encoding="utf-8")
            proc = subprocess.run(
                ["python3", "-m", "src.export", str(p)],
                capture_output=True,
                text=True,
                check=False,
            )
            self.assertEqual(proc.returncode, 0)
            self.assertIn("Buy milk", proc.stdout)
EOF

git add -A
git commit -qm "Initial Bramble CLI export command and goal"

git checkout -qb feat/friendly-export

cat > src/export.py <<'EOF'
"""Export task records from JSONL with a friendly status line."""

from __future__ import annotations

import json
import sys
from pathlib import Path


def load_tasks(path: Path) -> list[dict[str, object]]:
    tasks: list[dict[str, object]] = []
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        try:
            row = json.loads(line)
        except json.JSONDecodeError:
            continue
        if isinstance(row, dict):
            tasks.append(row)
    return tasks


def main(argv: list[str] | None = None) -> int:
    args = sys.argv[1:] if argv is None else argv
    if len(args) != 1:
        print("usage: bramble export <tasks.jsonl>", file=sys.stderr)
        return 2
    tasks = load_tasks(Path(args[0]))
    print(f"Exporting {len(tasks)} tasks from {args[0]}...")
    print(json.dumps(tasks))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
EOF

git add -A
GIT_AUTHOR_NAME="Alex Chen" GIT_AUTHOR_EMAIL="alex@bramble.example" \
GIT_COMMITTER_NAME="Alex Chen" GIT_COMMITTER_EMAIL="alex@bramble.example" \
git commit -qm "feat: add friendly export banner and skip corrupt lines gracefully"
