#!/usr/bin/env bash
# The design-before-check scenario of verification/recipes/do.md: a basket keeps its total and its
# weight beside its lines, and every method has to keep them in step. Two pull requests repaired a
# method that forgot one, each with a test; the reported bug is the third.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cp -R "$fixture/project/." .
