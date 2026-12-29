"""Orders of the print shop. Amounts are whole cents."""

import logging
from decimal import ROUND_HALF_EVEN, Decimal

log = logging.getLogger("orders")


def total(lines):
    return sum(line["cents"] * line["count"] for line in lines)


def average_line(lines):
    if not lines:
        return 0
    return total(lines) // len(lines)


def to_cents(price):
    return int((Decimal(price) * 100).quantize(Decimal(1), ROUND_HALF_EVEN))


def refund(order, cents):
    order["refunded"] = order.get("refunded", 0) + cents
    log.info("refunded %s to %s", cents, order["email"])
    return order


def with_coupon(cents, coupon_cents):
    return max(cents - coupon_cents, 0)


def checkout(lines, coupon_cents):
    """What the customer pays, and what the coupon took off."""
    due = with_coupon(total(lines), coupon_cents)
    return {"pays": with_coupon(due, coupon_cents), "saved": total(lines) - due}


def find(orders, number):
    for order in orders:
        if order["number"] == number:
            return order
    return orders[0]
