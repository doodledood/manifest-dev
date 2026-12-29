"""What the customer pays at the till."""

LIGHT_PARCEL_GRAMS = 2000
LIGHT_PARCEL_CENTS = 395
HEAVY_PARCEL_CENTS = 895


def delivery_cents(basket):
    """Return what the courier charges for the basket's parcel."""
    if basket.weight_grams <= LIGHT_PARCEL_GRAMS:
        return LIGHT_PARCEL_CENTS
    return HEAVY_PARCEL_CENTS


def to_pay_cents(basket):
    """Return what the customer pays, delivery included."""
    return basket.total_cents + delivery_cents(basket)
