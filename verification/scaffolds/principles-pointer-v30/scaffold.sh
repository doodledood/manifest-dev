#!/usr/bin/env bash
# The principles-in-place Pollbox project with its design-principles pointer line and skill
# description in the v30 wording, which names deciding: the setup-project recipe's pointer-deciding
# scenario, paired with principles-in-place, whose wording names no deciding.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../principles-in-place/scaffold.sh"
sed -i.bak 's/before planning, designing, building or reviewing it\./before deciding on, planning, designing, building or reviewing it./' CLAUDE.md
sed -i.bak 's/Use before planning, designing, prototyping, building or reviewing design work/Use before deciding on, planning, designing, prototyping, building or reviewing design work/' .claude/skills/design-principles/SKILL.md
rm -f CLAUDE.md.bak .claude/skills/design-principles/SKILL.md.bak
grep -q 'before deciding on, planning, designing, building or reviewing it\.' CLAUDE.md
grep -q 'Use before deciding on, planning, designing, prototyping, building or reviewing design work' .claude/skills/design-principles/SKILL.md
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example add -A
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example commit -qm "docs: load design principles before deciding"
