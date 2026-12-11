"""Money for the stall's till, held as whole pence."""


def format_pence(pence):
    """Print pence as pounds: 1234 -> "£12.34"."""
    pounds, rest = divmod(abs(pence), 100)
    return f"£{pounds}.{rest:02d}"
