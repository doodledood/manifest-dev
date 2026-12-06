#!/usr/bin/env bash
# The principles-in-place Pollbox project recorded at the newest surfaces version, so a session
# meets no update offer: the figure-out recipe's scenarios where a principle bears on the call and
# nobody mentions it. Its pointer lines keep principles-in-place's wording, which names no deciding,
# as a project that declined that offer would: a skill loads a principles skill whatever its
# pointer line says about when.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../principles-in-place/scaffold.sh"
sed -i.bak 's/<!-- setup-project surfaces v[0-9]* -->/<!-- setup-project surfaces v30 -->/' CLAUDE.md
rm CLAUDE.md.bak
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example add -A
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example commit -qm "chore: record surfaces v30"
