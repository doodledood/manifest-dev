"""Orders of the print shop. Amounts are whole cents."""


def total(lines):
    return sum(line["cents"] * line["count"] for line in lines)
