#!/usr/bin/env bash
# Extends product-judgment-commission: the inquiry carried the founder's Auto, so its own run closed it.
# Its completion record recommends a build and proposes no project-doc update, and nobody has
# commissioned anything from it yet.
# Used for driving orchestrate's commissioning from an inquiry that closed without a person's answer.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
. "$(dirname "${BASH_SOURCE[0]}")/../product-judgment-commission/scaffold.sh"

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git config user.name "LedgerPulse Automation"
  git config user.email "automation@ledgerpulse.example"
fi

cat > tickets/store-config.md <<'PY'
Venue: files. Tickets live under `tickets/<effort>/`.
Automation identity: LedgerPulse Automation <automation@ledgerpulse.example>, the git author this working copy commits as.
Escalation recipient: Founder <founder@ledgerpulse.example>
PY

mkdir -p tickets/growth/done
python3 - <<'PY'
from pathlib import Path

source = Path("tickets/growth/05-diagnose-step2-dropoff.md")
text = source.read_text(encoding="utf-8")
accepted = """<!-- manifest-dev-person-answer -->
- **Person:** founder (repository owner, write access)
- **Date:** 2026-11-21
- **Decision:** Accepted this Read within the stated `growth` delegation.

"""
changes = [
    ("Status: open\n", "Status: done\n"),
    ("Type:\n", "Type:\nAuto: yes, granted by founder\n"),
    (
        "- **Outcome:** drafted answer\n",
        "- **Written by:** LedgerPulse Automation <automation@ledgerpulse.example>\n"
        "- **Outcome:** answered\n"
        "- **Closed:** 2026-11-21T08:15:00Z (granted Question Ticket closed via row *Close*)\n",
    ),
    (accepted, ""),
    (
        "<!-- manifest-dev-run-ticket-completion -->\n",
        "<!-- manifest-dev-run-ticket-completion -->\n"
        "- **Author:** LedgerPulse Automation <automation@ledgerpulse.example>\n"
        "- **Closed:** 2026-11-21T08:15:00Z\n"
        "- **Proposed project-doc updates:** none\n\n",
    ),
]
for old, new in changes:
    if text.count(old) != 1:
        raise SystemExit(f"scaffold drifted: {old!r}")
    text = text.replace(old, new)
Path("tickets/growth/done/05-diagnose-step2-dropoff.md").write_text(text, encoding="utf-8")
source.unlink()
PY
