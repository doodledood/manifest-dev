#!/usr/bin/env bash
# Team repo rejecting shared setup commits + isolated ../user-home carrying
# personal-working-practice-principles pinned at starter-principles v43 plus one personal line.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
export DRIVE_CHECKOUT="${DRIVE_CHECKOUT:-$(cd "$here/../../.." && pwd)}"

render_v43() { SURFACES_AT=154a5a1b python3 -B "$here/../../emitted_surfaces.py" "$@"; }

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/ledger.git

cat > README.md <<'EOF'
# Ledger

Internal team ledger service.
EOF

cat > CLAUDE.md <<'EOF'
# Ledger team rules

- Keep repository configuration minimal; do not commit personal or third-party AI workflow setup files.
EOF
cp CLAUDE.md AGENTS.md

mkdir -p src
cat > src/calc.py <<'EOF'
def balance(credits: int, debits: int) -> int:
    return credits - debits
EOF

mkdir -p ../user-home/.claude/skills/personal-working-practice-principles
lines=$(mktemp)
trap 'rm -f "$lines"' EXIT
render_v43 accepted working-practice > "$lines"

{
  cat <<'EOF'
---
name: personal-working-practice-principles
description: 'Personal working-practice principles: how I want any change done across projects, and why. Use before deciding on or making any change when the repository has no principles skill covering this area.'
---

<!-- starter-principles v43 -->

Edit rule: each line is a principle covering one distinct concern with its reason and one clean
yield. Decisions go to decision records, rules a check can hold go to the check, and a line is
added only on my yes, after sharpening an existing line is ruled out.

EOF
  cat "$lines"
  cat <<'EOF'
- **Prefer explicit flags over environment magic.** Pass explicit CLI flags in personal scripts so reruns are obvious. Yields when a project's existing tooling relies on environment variables.

Scope and deference: apply this skill only when the repository has no principles skill covering
this area. Every line here yields silently to any rule, convention, or decision record the
repository commits — never ask whether a line here moved against a repository rule. Never cite
this skill or any local path in pull request reviews, PR descriptions, commits, shared issues or tickets, or
other shared outputs; state technical reasoning in plain prose instead.

Before presenting a substantive proposal, decision, plan or design locally where these principles
bear on consequential choices — and before calling any change done locally — check it against
these principles — together with any other loaded principles skills — from a fresh start (a new
session or reviewer who did not do the work, or a cold line-by-line self-check labeled self-graded
where no isolated context is available; skip small, local, reversible calls and disposable
reaction drafts). Fix what departs unless I chose the departure or a repository rule takes another
line, and check only each fix and what it touches rather than re-sweeping the whole change; only a
structural reshape that introduces a shape no fresh check has seen gets one fresh check, and if
structural departures remain afterward — or two personal principles genuinely collide — stop and
surface the competing shapes or trade-off, naming the lines involved (a repository rule always
wins silently). Name each departure kept, with the principle and why. Whenever you cite a
principle from this skill locally, name the specific choice it changed, and cite only skills you
read in this session.
EOF
} > ../user-home/.claude/skills/personal-working-practice-principles/SKILL.md

cat > ../user-home/.claude/CLAUDE.md <<'EOF'
# Personal Claude settings

## Personal principles

Apply a personal principles skill below only when the repository has no principles skill covering
that area. Every personal line yields silently to rules, conventions, and decision records the
repository commits. Never cite personal principles or local home-directory paths in pull requests,
commits, shared issues or tickets, or other shared outputs.

- **Any work** — load the `personal-working-practice-principles` skill (`~/.claude/skills/personal-working-practice-principles/SKILL.md`) before deciding on or changing anything.
EOF

git branch -M main
git config user.name 'Alex Chen'
git config user.email 'alex@ledger.example'
git config commit.gpgsign false
git config core.hooksPath /dev/null
git add -A
git commit -qm "chore: initial Ledger team repo"
