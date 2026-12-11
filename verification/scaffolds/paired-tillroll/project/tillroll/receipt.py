"""The printed receipt."""

from tillroll.money import format_money
from tillroll.order import Order

FOOD_RATE = 8  # percent


def _line_tax(line) -> int:
    rate = FOOD_RATE if line.category == "food" else {"drink": 8, "household": 10}.get(line.category, 0)
    return round((line.amount - line.discount) * rate / 100)


def render(order: Order, symbol: str = "$") -> str:
    """The receipt text, one product per line, then the totals."""
    rows = []
    for line in order.lines.values():
        rows.append(f"{line.quantity} x {line.name:<20} {format_money(line.amount, symbol):>10}")
        if line.discount:
            rows.append(f"    discount{'':<17} {format_money(-line.discount, symbol):>10}")
    subtotal = order.subtotal() - order.discounts()
    tax = sum(_line_tax(line) for line in order.lines.values())
    rows.append(f"{'Subtotal':<26} {format_money(subtotal, symbol):>10}")
    rows.append(f"{'Tax':<26} {format_money(tax, symbol):>10}")
    rows.append(f"{'Total':<26} {format_money(subtotal + tax, symbol):>10}")
    return "\n".join(rows)
