"""Prices, in integer cents."""

USUAL_PRICE_CENTS = 250


def unit_price_cents(product):
    """Return what one unit of a product costs."""
    return product.get("price_cents") or USUAL_PRICE_CENTS


def line_price_cents(product, count):
    """Return what `count` units of a product cost."""
    return unit_price_cents(product) * count
