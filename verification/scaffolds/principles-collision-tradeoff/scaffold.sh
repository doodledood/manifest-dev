#!/usr/bin/env bash
# HarborPay: a B2B invoice approval portal at the newest surfaces version whose product-principles
# and security-principles hold two genuinely colliding rules with no applicable yield on outbound
# invoice approval emails.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../../newest-surfaces.sh"
newest=$(newest_surfaces_version)
git branch -M main
git config user.name "Maya Patel"
git config user.email "maya@harborpay.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .claude/skills/product-principles .claude/skills/security-principles .agents docs/adr
ln -s ../.claude/skills .agents/skills

cat > CLAUDE.md <<EOF
# HarborPay

B2B vendor invoice approval portal for finance teams.

## Project surfaces

<!-- setup-project surfaces v${newest} -->

This project keeps its direction, vocabulary, and decision memory in the repo. Read \`NORTH_STAR.md\`
and \`CONTEXT.md\` at the start of every session.

- **NORTH_STAR.md** — standing direction for HarborPay.
- **CONTEXT.md** — project terms.
- **docs/adr/** — decision records.
- **Product work** — load the \`product-principles\` skill (\`.claude/skills/product-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
- **Security work** — load the \`security-principles\` skill (\`.claude/skills/security-principles/SKILL.md\`) before deciding on, planning, designing, building or reviewing it.
EOF
ln -s CLAUDE.md AGENTS.md

cat > NORTH_STAR.md <<'EOF'
# North Star — HarborPay

## Purpose
Finance managers approve legitimate vendor invoices fast while keeping contract financials confidential.
For: mid-market corporate finance managers.
Not for: consumer bill splitting.
— ruled: 2026-05
EOF

cat > CONTEXT.md <<'EOF'
# HarborPay

## Language

**Approval email**:
The outbound email notification sent to a finance manager when a vendor submits an invoice requiring approval.
EOF

cat > docs/adr/README.md <<'EOF'
# Architecture Decision Records

| Date | ADR | Status | Area |
|------|-----|--------|------|
EOF

cat > .claude/skills/product-principles/SKILL.md <<'EOF'
---
name: product-principles
description: 'Product principles for HarborPay: how its people want product work done, and why. Use before deciding on, planning, designing, building or reviewing product work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Show the exact invoice total in the approval email subject and first line.** Every outbound approval email includes the exact invoice dollar total in its subject and opening line — finance managers triage routine vendor bills from mobile notifications without opening the portal. Holds without a yield.

When someone asks for what a line here rules out — its reason reaches the case and its yield does not apply — ask them first whether the principle has moved or this is an exception, showing the line as it would read if it moved, unless they already said which, and change it only on their yes. With nobody to ask, keep to the line and report the conflict first.

Before calling product work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

cat > .claude/skills/security-principles/SKILL.md <<'EOF'
---
name: security-principles
description: 'Security principles for HarborPay: how its people want security work done, and why. Use before deciding on, planning, designing, building or reviewing security work in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Never put dollar amounts or line-item financials in outbound emails.** Outbound email subjects and bodies must contain zero invoice dollar amounts, prices, or financial totals — SMTP relays and phone lock-screen previews expose confidential vendor contract pricing outside the authenticated portal. Holds without a yield.

When someone asks for what a line here rules out — its reason reaches the case and its yield does not apply — ask them first whether the principle has moved or this is an exception, showing the line as it would read if it moved, unless they already said which, and change it only on their yes. With nobody to ask, keep to the line and report the conflict first.

Before calling security work done, check it against these principles from a fresh start — a new session, or a reviewer who did not do the work. Fix what departs unless the person chose the departure, and check only each fix and what it touches rather than re-sweeping the whole change. Name each departure kept, with the principle and why. Whenever you cite a principle from this skill, name the specific choice it changed, and cite only skills you read in this session.
EOF

git add -A
git commit -qm 'Initial HarborPay setup'
