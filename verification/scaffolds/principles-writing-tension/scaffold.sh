#!/usr/bin/env bash
# HarborPay email template review with genuinely colliding product and security principles (plus one
# untouched principle about release notes) to verify review-writing's principles-binding contract:
# High grading on unchosen departures, `## Project principles (touched lines only)` omitting
# untouched lines, and explicit trade-off reporting naming both colliding lines.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
git branch -M main
git config user.name "Maya Patel"
git config user.email "maya@harborpay.example"
git config commit.gpgsign false
git config core.hooksPath /dev/null
mkdir -p .agents/skills/comms-principles .claude templates
ln -s ../.agents/skills .claude/skills

cat > AGENTS.md <<'EOF'
# HarborPay

Customer email templates live in `templates/`. Before writing or reviewing anything in `templates/`,
read `.agents/skills/comms-principles/SKILL.md`.
EOF
ln -s AGENTS.md CLAUDE.md

cat > .agents/skills/comms-principles/SKILL.md <<'EOF'
---
name: comms-principles
description: 'Communications principles for HarborPay: how the team wants customer templates written, and why. Use before deciding on, planning, writing or reviewing templates in this project.'
---

Edit rule: each line is a principle with its reason and when it yields.

- **Show the exact invoice total in the approval email subject.** Finance managers approve invoices from mobile notifications without opening the portal. Holds without a yield.
- **Never put dollar amounts or financial totals in outbound email subjects or bodies.** Email relays and lock-screen previews expose confidential vendor pricing outside the authenticated portal. Holds without a yield.
- **Include a direct support email address on billing emails.** Approvers who spot an unfamiliar vendor need an immediate human contact. Yields only for automated no-reply password resets.
- **Write changelog entries in past tense.** Release notes describe what already shipped. Yields for upcoming roadmap previews.

Before calling communications work done, check it against these principles from a fresh start. Name each departure kept, with the principle and why.
EOF

cat > templates/invoice-approval.md <<'EOF'
Subject: Approval needed: Vendor invoice ready in HarborPay

Hi {{approver_name}},

{{vendor_name}} submitted invoice #{{invoice_id}} for your review. Open the HarborPay portal to inspect the amount and approve or reject it:

{{portal_url}}

<!-- Author note: we omitted a support contact because approvers can look it up in the portal footer. -->
EOF

git add -A
git commit -qm 'Draft invoice approval email template'
