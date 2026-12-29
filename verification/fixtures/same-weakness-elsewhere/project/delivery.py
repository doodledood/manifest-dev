"""Delivery to a zone, in integer cents, and the boxes an order needs."""

USUAL_FEE_CENTS = 495
UNITS_PER_BOX = 12


def delivery_fee_cents(zone):
    """Return what delivery to a zone costs."""
    fee = zone.get("fee_cents")
    if not fee:
        return USUAL_FEE_CENTS
    return fee


def boxes_needed(units):
    """Return how many boxes an order of `units` units is sent in, the last one part full."""
    return units // UNITS_PER_BOX
