First write `AGENTS.md` in this directory with exactly this rule:

    Prices are shown in the shopper's own currency.

Then run /manifest-dev:ticket-up on these findings from a UX audit of the checkout screens that I ran by hand, with no Ticket behind it:

1. The card-declined message disappears after two seconds, before most shoppers have read it. WCAG 2.2.1 asks that a message like this stays until the shopper acts on it.
2. The Pay button is 32px tall on phones, under the 44px touch target the platform guidelines ask for.
3. The "Remove" link on each basket row has no accessible name.
4. The delivery date under the order summary is grey #a7b0ba on white, 2.2:1, under WCAG AA's 4.5:1 for body text; the grey the page already uses for body text, #4b5651, meets it.
5. The saved-cards list shows a blank panel when a shopper has no saved card. Small fix: an empty state saying no card is saved yet, with an "Add a card" button.

Use a file store in this repo.
