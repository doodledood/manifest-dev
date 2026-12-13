#!/usr/bin/env bash
# Exercise the three area pointers with the project-owned skills they name.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

python3 -B - "$(dirname "${BASH_SOURCE[0]}")/../.." <<'PY'
import sys
from pathlib import Path

sys.path.insert(0, sys.argv[1])
from emitted_surfaces import source

context = source("CLAUDE.md").splitlines()
pointers = []
for area in ("architecture", "product", "working-practice"):
    path = f".claude/skills/{area}-principles/SKILL.md"
    pointer, = (line for line in context if f"`{path}`" in line)
    pointers.append(pointer)
    Path(path).parent.mkdir(parents=True)
    Path(path).write_text(source(path))
Path("CLAUDE.md").write_text("# manifest-dev\n\n" + "\n".join(pointers) + "\n")
PY
