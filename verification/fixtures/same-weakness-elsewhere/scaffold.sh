#!/usr/bin/env bash
# The same-weakness-elsewhere scenario of verification/recipes/do.md: a reported bug, a written 0
# taken for a missing field, whose weakness also sits in two files the change never reads. One of
# them holds a fault of another kind, and the project keeps unrelated fixes out of a pull request.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
fixture=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cp -R "$fixture/project/." .
