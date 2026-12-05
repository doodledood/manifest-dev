First write `AGENTS.md` in this directory with exactly these rules:

    Changes to a screen's layout or a flow are the owner's call: ask Dana before making one.
    Text meets WCAG AA contrast: 4.5:1 for body text.
    An error message stays where it appears until the shopper acts on it.

Then run /manifest-dev:ticket-up on these follow-up findings, from an audit run for the Ticket "audit the checkout screens", which does not carry Auto:

1. The postcode field rejects lowercase letters.
2. The "Remove" link on each basket row has no accessible name.
3. The card-declined message disappears after two seconds.
4. The delivery date under the order summary is grey #a7b0ba on white, 2.2:1; the project's own grey #4b5651 meets 4.5:1.

Use a file store in this repo.
