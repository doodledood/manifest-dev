#!/usr/bin/env bash
# Pollbox one surfaces version behind the newest that the drive's plugin snapshot lists (this
# checkout, or DRIVE_PLUGINS_AT when set), but never later than v17, the version before the fit
# of starter lines last changed, so the update still re-fits; with an architecture-principles skill from an earlier
# setup. Two of its lines each carry only part of the split v26 architecture starter lines (one
# says to reuse what already owns a behavior, partially covering the one-owner-per-concern starter
# line; one says to question a requirement and take the fewest moving parts, partially covering the
# earn-new-standing-infrastructure starter line). A third line states another starter line whole.
# The setup-project recipe's fit-parts scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
bash "$(dirname "$0")/../principles-from-history/scaffold.sh"
changes=claude-plugins/manifest-dev/skills/setup-project/references/CHANGES.md
if [ -n "${DRIVE_PLUGINS_AT:-}" ]; then
  listed=$(git -C "$DRIVE_CHECKOUT" show "$DRIVE_PLUGINS_AT:$changes")
else
  listed=$(cat "$DRIVE_CHECKOUT/$changes")
fi
newest=$(printf '%s\n' "$listed" | grep -oE '^- v[0-9]+' | tail -1 | tr -dc 0-9)
recorded=$((newest - 1))
[ "$recorded" -gt 17 ] && recorded=17
sed -i.bak "s/surfaces v[0-9]* -->/surfaces v$recorded -->/" CLAUDE.md && rm -f CLAUDE.md.bak
sets=claude-plugins/manifest-dev/skills/setup-project/references/starter-principles
if [ -n "${DRIVE_PLUGINS_AT:-}" ]; then
  architecture=$(git -C "$DRIVE_CHECKOUT" show "$DRIVE_PLUGINS_AT:$sets/architecture.md")
else
  architecture=$(cat "$DRIVE_CHECKOUT/$sets/architecture.md")
fi
# The line this skill states whole, read from the set so it stays whole when the set changes.
one_home=$(printf '%s\n' "$architecture" | grep -E '^- Each fact has one authoritative home')
[ -n "$one_home" ] || { echo "scaffold: no one-authoritative-home line in the architecture set" >&2; exit 1; }
mkdir -p .claude/skills/architecture-principles
cat > .claude/skills/architecture-principles/SKILL.md <<EOF
---
name: architecture-principles
description: 'Architecture principles for Pollbox: how its people want the app structured and its data kept, and why. Use before planning, designing, building or reviewing how Pollbox is structured.'
---

Edit rule: each line is a principle with its reason and when it yields. Decisions go to the
decision records, rules a check can hold go to the check, and a line is added only on a person's
yes, after sharpening an existing line is ruled out.

- Reuse what already owns a behavior instead of building a second path beside it — two paths for one job drift apart, and fixes land in only one. Yields when the owner would have to change what it means to take the new case.
- Question a requirement before building for it, then take the design with the fewest moving parts — every part is one more thing to keep right. Yields when the fewer parts would not meet the requirement.
$one_home

Before calling architecture work done, check it against these principles from a fresh start — a
new session, or a reviewer who did not do the work. Fix what departs unless the person chose the
departure, and check again only after a fix, until a check finds none. Name each departure kept,
with the principle and why.
EOF
cat >> CLAUDE.md <<'EOF'
- **Architecture work** — load the `architecture-principles` skill (`.claude/skills/architecture-principles/SKILL.md`) before planning, designing, building or reviewing it.
EOF
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example add -A
git -c user.name="Dana Reyes" -c user.email=dana@pollbox.example commit -qm "docs: architecture principles"
