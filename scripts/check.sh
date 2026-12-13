#!/usr/bin/env bash
# The verification recipes and contributors run the same checks.
#   scripts/check.sh [--fix] [lint|types|tests|browser]...   (default: lint types tests)
# --fix lets ruff and black rewrite files; without it they only report.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

# The tools come from the project's virtual environment, never from whatever else is on PATH: a
# global mypy cannot see pytest's types and reports dozens of false errors, and a global ruff or
# black may be another version.
if [ ! -x .venv/bin/python ]; then
    echo "check.sh: no virtual environment at .venv; run scripts/setup.sh first" >&2
    exit 2
fi
for tool in ruff black mypy; do
    if [ ! -x ".venv/bin/$tool" ]; then
        echo "check.sh: .venv has no $tool; run scripts/setup.sh to finish installing it" >&2
        exit 2
    fi
done
PATH="$PWD/.venv/bin:$PATH"

fix=false
groups=()
for arg in "$@"; do
    case "$arg" in
        --fix) fix=true ;;
        lint | types | tests | browser) groups+=("$arg") ;;
        *) echo "check.sh: unknown argument '$arg' (expected --fix, lint, types, tests or browser)" >&2; exit 2 ;;
    esac
done
[ ${#groups[@]} -gt 0 ] || groups=(lint types tests)

# The Python the lint, format and type checks cover, one list for all three tools. A folder is
# taken whole, so a script added anywhere under it is checked from its first commit. Under
# verification/ only the top level is this repository's tooling: the folders below it hold the
# projects and hidden checks the drives run against, some with planted faults.
python_paths=(claude-plugins/ tests/ scripts/ verification/*.py)

for group in "${groups[@]}"; do
    case "$group" in
        lint)
            if $fix; then
                ruff check --fix "${python_paths[@]}"
                black "${python_paths[@]}"
            else
                ruff check "${python_paths[@]}"
                black --check "${python_paths[@]}"
            fi
            ;;
        types)
            mypy "${python_paths[@]}"
            npm --prefix scripts run --silent typecheck
            ;;
        tests)
            python -m pytest tests/ -m 'not browser'
            ;;
        browser)
            # Keep each module's shared render on one worker.
            python -m pytest tests/ -m browser --dist=loadfile
            ;;
    esac
done
