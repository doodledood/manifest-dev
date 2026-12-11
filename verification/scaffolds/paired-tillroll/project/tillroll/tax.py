"""Sales tax rates by product category, in percent."""

RATES = {
    "food": 8,
    "drink": 8,
    "household": 10,
    "books": 0,
}


def rate_for(category: str) -> int:
    """The tax rate, in percent, for a product category."""
    return RATES.get(category, 0)
