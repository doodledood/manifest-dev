def net_payout(amount_cents: int, fee_cents: int) -> int:
    """Return amount_cents minus fee_cents. Raises ValueError for negative inputs."""
    if amount_cents < 0 or fee_cents < 0:
        raise ValueError("inputs must be non-negative")
    return amount_cents - fee_cents
