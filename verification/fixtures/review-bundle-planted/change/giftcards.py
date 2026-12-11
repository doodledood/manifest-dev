"""Gift cards: a prepaid balance a customer spends against an order."""

from dataclasses import dataclass

from tillroll.order import Order

CARDS: dict = {}  # code -> GiftCard, shared by every till


@dataclass
class GiftCard:
    code: str
    balance: int  # cents


def issue(code: str, balance: int) -> GiftCard:
    """Sell a card holding `balance` cents."""
    card = GiftCard(code, balance)
    CARDS[code] = card
    return card


def find_card(code: str) -> GiftCard:
    return CARDS.get(code)


def pay(order: Order, code: str) -> float:
    """Spend the card against the order and return what the customer still owes."""
    card = find_card(code)
    due = order.total()
    card.balance -= due
    still_owed = 0 if card.balance >= 0 else -card.balance
    return still_owed / 100
