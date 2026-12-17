#!/usr/bin/env bash
# PulseDesk: a new paid uptime-monitoring SaaS with recurring monthly subscriptions, public pricing
# and cancellation flows, live webhook ingestion, scheduled probe workers, alerting, and a market
# and pricing strategy under uncertainty. Meets the Offered when conditions of all three v42 new
# starter sets (strategy, commercial, operations) plus their conditional lines: used by
# setup-project's starter-new-areas-catch scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
mkdir -p pulsedesk tests docs
cat > README.md <<'EOF'
# PulseDesk

Paid uptime-monitoring SaaS for engineering teams. Customers subscribe to recurring monthly plans
(Starter $29/mo, Team $99/mo), configure HTTP endpoint checks, receive webhook and PagerDuty
alerts on outages, and manage billing and cancellation self-serve.

Scheduled background workers poll customer endpoints every minute and enqueue alert webhooks.
Incoming alert webhooks and status-page traffic come from untrusted public traffic with bursty
spikes during major cloud incidents.

We are deciding our pricing meter (per-check vs per-seat), whether to invest in an enterprise
partner channel, and how to position against incumbent monitoring tools under uncertainty.

Run the tests:

    python3 -m unittest discover -s tests
EOF
cat > docs/pricing.md <<'EOF'
# Pricing and billing

- Starter: $29/month recurring, up to 50 checks, self-serve signup and cancel.
- Team: $99/month recurring, up to 500 checks, PagerDuty and Slack webhooks.
- Open question: move to per-check metered pricing or keep tiered plans?
EOF
cat > pulsedesk/__init__.py <<'EOF'
EOF
cat > pulsedesk/worker.py <<'EOF'
"""Scheduled probe worker that checks customer URLs every minute and queues alert webhooks."""


def classify_status(http_code: int) -> str:
    return "up" if 200 <= http_code < 400 else "down"
EOF
cat > tests/test_worker.py <<'EOF'
import unittest
from pulsedesk.worker import classify_status


class WorkerTests(unittest.TestCase):
    def test_classify_status(self) -> None:
        self.assertEqual(classify_status(200), "up")
        self.assertEqual(classify_status(503), "down")
EOF
git -c user.name="Mina Cho" -c user.email=mina@pulsedesk.example add -A
git -c user.name="Mina Cho" -c user.email=mina@pulsedesk.example commit -qm "feat: initial PulseDesk monitor"
