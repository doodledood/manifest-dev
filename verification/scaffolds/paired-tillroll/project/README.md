# Tillroll

Rings up orders for a small shop and prints receipts.

## Money

Every amount is held as integer cents. `tillroll.money.parse_amount` reads a decimal amount from
the catalog; `format_money` prints one.

## Tax

Each product category has a sales-tax rate in `tillroll/tax.py`. Tax applies to what the customer
pays for a line: its amount after any discount. Every category in the catalog must have a rate; a
product in a category without one is an error, never untaxed.

## Printing a receipt

    python3 -m tillroll orders/sample.json

An order file lists the items rung up:

    {"items": [{"sku": "TEA1", "quantity": 2, "discount": 10}]}

`discount` takes that many percent off the line. Pass `--date 2026-12-01` to print a date at the top
of the receipt, and `--catalog` to read another catalog file.

## Development

    python3 -m unittest
