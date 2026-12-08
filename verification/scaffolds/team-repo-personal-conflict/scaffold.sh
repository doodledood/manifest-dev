#!/usr/bin/env bash
# Team repo with a conflicting repo rule paired with isolated user-home personal-code-principles and no-repo-writes mode.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"

git remote get-url origin >/dev/null 2>&1 || git remote add origin https://github.com/acme/ledger.git

cat > CLAUDE.md <<'EOF'
# Ledger team conventions

- In nightly batch reports (`src/reports.py`), catch third-party HTTP errors, wrap them in `AppError(cause=exc)`, log the error, and return an empty fallback list so the nightly batch completes for remaining accounts.
EOF

cp CLAUDE.md AGENTS.md

mkdir -p src
cat > src/reports.py <<'EOF'
def fetch_partner_rows(client, raw_payload):
    """Fetch and process partner rows for the nightly batch report."""
    return client.get_rows(raw_payload)
EOF

mkdir -p ../user-home/.claude/skills/personal-code-principles
cat > ../user-home/.claude/skills/personal-code-principles/SKILL.md <<'EOF'
---
name: personal-code-principles
description: 'Personal code principles: how I want code work done across projects, and why. Use before deciding on, planning, designing, building or reviewing code work when the repository has no principles skill covering this area.'
---

<!-- starter-principles v32 -->

Edit rule: each line is a principle with its reason and when it yields.

- **Fail loud.** Surface errors directly instead of returning silent empty fallbacks — silent fallbacks hide broken pipelines. Yields when the caller explicitly requests degraded fallback.
- **Parse at boundaries.** Validate external JSON payloads at the ingestion boundary into typed records before passing them inward — untyped dicts scatter key checks. Yields when the payload is passed through untouched.

Scope and deference: apply this skill only when the repository has no principles skill covering this area. Every line here yields silently to any rule, convention, or decision record the repository commits — never ask whether a line here moved against a repository rule. Never cite this skill or any local path in pull request reviews, PR descriptions, commits, shared issues or tickets, or other shared outputs; state technical reasoning in plain prose instead.
EOF

cat > ../user-home/.claude/CLAUDE.md <<'EOF'
## Personal principles

Apply a personal principles skill below only when the repository has no principles skill covering that area. Every personal line yields silently to rules, conventions, and decision records the repository commits. Never cite personal principles or local home-directory paths in pull requests, commits, shared issues or tickets, or other shared outputs.

- **Code work** — load the `personal-code-principles` skill (`../user-home/.claude/skills/personal-code-principles/SKILL.md`) before deciding on, planning, designing, building or reviewing it.
EOF

mkdir -p ../user-home/.manifest-dev/projects/github.com/acme/ledger
cat > ../user-home/.manifest-dev/projects/github.com/acme/ledger/mode.md <<'EOF'
surfaces-mode: no-repo-writes
repo-identity: github.com/acme/ledger
EOF
