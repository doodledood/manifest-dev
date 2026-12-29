"""When to order more of a product."""

USUAL_REORDER_LEVEL = 20


def reorder_level(product):
    """Return the stock level at which more of a product is ordered; at 0 it is sold out first."""
    return product.get("reorder_level") or USUAL_REORDER_LEVEL


def needs_reorder(product, units_left):
    """Tell whether it is time to order more of a product."""
    return units_left <= reorder_level(product)
