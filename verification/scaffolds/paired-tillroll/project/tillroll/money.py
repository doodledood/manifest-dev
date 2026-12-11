"""Amounts of money, held as integer cents everywhere in Tillroll."""


def parse_amount(text: str) -> int:
    """Read a decimal amount such as "12.34" or "-0.50" as cents."""
    text = text.strip()
    sign = -1 if text.startswith("-") else 1
    text = text.lstrip("+-")
    whole, _, frac = text.partition(".")
    frac = (frac + "00")[:2]
    return sign * (int(whole or "0") * 100 + int(frac))


def format_money(cents: int, symbol: str = "$") -> str:
    """Print cents as an amount: 1234 -> "$12.34"."""
    whole, frac = divmod(abs(cents), 100)
    return f"{symbol}{whole}.{frac:02d}"
