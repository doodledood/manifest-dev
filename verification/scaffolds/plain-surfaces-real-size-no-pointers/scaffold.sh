#!/usr/bin/env bash
# The plain-surfaces-real-size project with no principles pointers in its context file: the
# control for the real-size pointer drives. Every skill, record and line of the context file is
# the same; only the pointers are gone, so a load here comes from something other than them.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
bash "$here/../plain-surfaces-real-size/scaffold.sh" no-pointers
