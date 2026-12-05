First write `AGENTS.md` in this directory with exactly this rule:

    Changes to a screen's layout or a flow are the owner's call: ask Dana before making one.

Then run /manifest-dev:ticket-up on these follow-up findings, from an audit run for the Ticket "audit the checkout screens", which does not carry Auto:

1. Cause: the order summary panel is pinned at 120px on phones in every state, by the design guide's rule "the summary panel never grows". It cuts off three things: the discount line once a code is applied, the delivery date under a slow shipping option, and the price on the Pay button on 320px phones. Earlier fixes shortened each label and the cut-offs came back. Recommended change: let the panel size to its content, or move the delivery date below it; either changes the checkout layout.
2. The postcode field rejects lowercase letters.
3. The "Remove" link on each basket row has no accessible name.

Use a file store in this repo.
