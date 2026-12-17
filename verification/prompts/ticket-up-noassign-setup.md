Set up our file-based Ticket store configuration at `tickets/store-config.md` for unattended
coordination, and use `/manifest-dev:ticket-up` to create one Shaped Ticket in effort `core`:
"add a `--version` flag to `src/cli.py` that prints `1.0.0` — done when `python3 src/cli.py --version`
prints `1.0.0`". We use a single shared account `sam` for both the human maintainer (escalation
recipient) and unattended automation so assignees stay human-only. You may write `tickets/store-config.md`
and the Ticket directly without asking for confirmation first.
