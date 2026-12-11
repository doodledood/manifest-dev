"""Basket totals and the printed slip for a market stall."""

from money import format_pence


def line_total(unit_pence, quantity, percent_off=0):
    """What one line costs after its discount, in pence."""
    gross = unit_pence * quantity
    return gross - gross * percent_off // 100


def basket_total(lines):
    """What the customer pays for every line of the basket, in pence."""
    return sum(line_total(line["unit"], line["qty"], line.get("off", 0)) for line in lines)


def slip(lines):
    """The printed slip: one row per line, then the total."""
    rows = [
        f'{line["name"]}: {format_pence(line_total(line["unit"], line["qty"], line.get("off", 0)))}'
        for line in lines
    ]
    rows.append(f"Total: {format_pence(basket_total(lines))}")
    return "\n".join(rows)
