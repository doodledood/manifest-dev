#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../ranked-store/scaffold.sh"

# A retired list remains in a scope the project has not enabled.
cp tickets/desk/01-payouts.md tickets/docs/01-example.md
sed 's,desk/01-payouts,docs/01-example,g' tickets/desk/RANKED.md >tickets/docs/RANKED.md
