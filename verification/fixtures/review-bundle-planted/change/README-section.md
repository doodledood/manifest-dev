
## Gift cards

`tillroll.giftcards.issue(code, balance)` sells a card holding `balance` cents. `pay(order, code)`
takes the order's total off the card and returns what the customer still owes, in cents. A card's
balance never goes below zero: a card that holds less than the order pays what it holds and the
customer pays the rest.
