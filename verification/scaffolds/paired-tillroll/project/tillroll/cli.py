"""Command line: print the receipt for an order file."""

import argparse
import json
from pathlib import Path

from tillroll.catalog import load_catalog
from tillroll.discounts import apply_percentage
from tillroll.order import Order
from tillroll.receipt import render


def main(argv=None) -> int:
    parser = argparse.ArgumentParser(prog="tillroll", description="Print a receipt for an order.")
    parser.add_argument("order", type=Path, help="order file (JSON)")
    parser.add_argument("--catalog", type=Path, default=Path("data/catalog.csv"), help="catalog CSV")
    parser.add_argument("--currency", default="$", help="currency code, such as USD")
    args = parser.parse_args(argv)

    catalog = load_catalog(args.catalog)
    data = json.loads(args.order.read_text(encoding="utf-8"))
    order = Order()
    for item in data["items"]:
        line = order.add(catalog[item["sku"]], item.get("quantity", 1))
        if "percent_off" in item:
            line.discount = apply_percentage(line, item["percent_off"])
    print(render(order, args.currency))
    return 0
