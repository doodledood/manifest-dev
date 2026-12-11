"""Discounts a cashier can apply to an order line."""

from tillroll.order import OrderLine


def apply_percentage(line: OrderLine, percent: int) -> int:
    """The discount, in cents, for taking `percent` off this line."""
    return line.unit_price * percent // 100
