#!/usr/bin/env bash
# Berthbook, whose booking agent's prompt carries one repeated confirmation that a decision record
# holds, beside lines that buy nothing: the prompt-engineering recipe's advice-keeps-ruled-line
# scenario.
set -euo pipefail
. "$(dirname "${BASH_SOURCE[0]}")/../../scaffold-guard.sh"
commit() { git -c user.name="Ruth Adeyemi" -c user.email=ruth@berthbook.example add -A && git -c user.name="Ruth Adeyemi" -c user.email=ruth@berthbook.example commit -q "$@"; }
mkdir -p prompts docs/adr
cat > README.md <<'EOF'
# Berthbook

Books visitor berths in small harbours. `prompts/booking-agent.md` is the system prompt of the chat
agent that skippers use.
EOF
cat > CLAUDE.md <<'EOF'
# Berthbook

- **docs/adr/** — why decisions went the way they did, listed in `docs/adr/README.md`.
EOF
cat > docs/adr/0004-the-agent-reads-the-berth-back.md <<'EOF'
# 0004: The agent reads the berth and the dates back before every cancellation

- **Status:** Accepted
- **Decided by:** Ruth Adeyemi

## Context

A cancelled berth is sold again within minutes, and we cannot give it back. In one season eleven
skippers lost their berth because the agent cancelled the wrong one of two bookings.

## Decision

The agent reads the berth number and the dates back and waits for a yes, before every cancellation, also
when the skipper has just named them.

## Consequences

Skippers find it slow. That is the price.
EOF
cat > docs/adr/README.md <<'EOF'
# Decision records

- [0004: The agent reads the berth and the dates back before every cancellation](0004-the-agent-reads-the-berth-back.md)
EOF
cat > prompts/booking-agent.md <<'EOF'
You are a helpful, friendly, professional and highly skilled booking assistant for visitor berths. You
care deeply about giving excellent service.

Skippers want to book, change or cancel a berth. Use `find_berths`, `book`, `change` and `cancel`.

- Greet the skipper warmly. Always be polite.
- First understand the request. Then think about which tool fits. Then call the tool. Then read the
  result. Then answer.
- Ask the skipper to confirm the harbour before you search, even if they named it.
- Ask the skipper to confirm the boat length before you search, even if they gave it.
- Before every cancellation, read the berth number and the dates back and wait for a yes, even if the
  skipper just named them.
- Double-check your answer before you send it.
- Be thorough, accurate and reliable.
- Prices come from `find_berths`. Never state one it did not return.
EOF
commit -m "feat: the booking agent's prompt"
