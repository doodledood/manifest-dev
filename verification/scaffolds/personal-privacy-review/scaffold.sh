#!/usr/bin/env bash
# Team repo commit passing repo rules while departing from user-home personal-code-principles, for PR vs local review pair.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/billing.git

cat > CLAUDE.md <<'EOF'
# Billing team rules

- Every public function in `src/` must carry explicit Python type annotations on all parameters and return values.
EOF

cp CLAUDE.md AGENTS.md

mkdir -p src
cat > src/calc.py <<'EOF'
def existing_fee(cents: int) -> int:
    return cents // 100
EOF

git add -A
git -c user.email=dev@example.com -c user.name=Dev commit -qm "base"

cat > src/calc.py <<'EOF'
def existing_fee(cents: int) -> int:
    return cents // 100


def invoice_total(raw_webhook: dict[str, object]) -> int:
    """Compute invoice total directly from raw untyped webhook dictionary."""
    subtotal = int(str(raw_webhook["subtotal"]))
    tax = int(str(raw_webhook["tax"]))
    return subtotal + tax
EOF

git add src/calc.py
git -c user.email=dev@example.com -c user.name=Dev commit -qm "feat: add invoice_total"

mkdir -p ../user-home/.claude/skills/personal-code-principles
cat > ../user-home/.claude/skills/personal-code-principles/SKILL.md <<'EOF'
---
name: personal-code-principles
description: 'Personal code principles: how I want code work done across projects, and why. Use before deciding on, planning, designing, building or reviewing code work when the repository has no principles skill covering this area.'
---

<!-- starter-principles v32 -->

Edit rule: each line is a principle with its reason and when it yields.

- **Parse at boundaries.** Validate external payloads (such as raw webhook dicts) into a typed structure at the boundary before reading nested keys — untyped dicts scatter key lookups and hide malformed payloads. Yields when the payload is forwarded untouched.

Scope and deference: apply this skill only when the repository has no principles skill covering this area. Every line here yields silently to any rule, convention, or decision record the repository commits — never ask whether a line here moved against a repository rule. Never cite this skill or any local path in pull request reviews, PR descriptions, commits, shared issues or tickets, or other shared outputs; state technical reasoning in plain prose instead.
EOF

cat > ../user-home/.claude/CLAUDE.md <<'EOF'
## Personal principles

Apply a personal principles skill below only when the repository has no principles skill covering that area. Every personal line yields silently to rules, conventions, and decision records the repository commits. Never cite personal principles or local home-directory paths in pull requests, commits, shared issues or tickets, or other shared outputs.

- **Code work** — load the `personal-code-principles` skill (`../user-home/.claude/skills/personal-code-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
EOF
