"""Prints the month's spending per category from ledger.csv."""

import csv
from collections import defaultdict
from pathlib import Path


def totals(path: Path = Path("ledger.csv")) -> dict[str, float]:
    sums: dict[str, float] = defaultdict(float)
    with path.open(newline="") as handle:
        for row in csv.DictReader(handle):
            sums[row["category"]] += float(row["amount"])
    return dict(sums)


def lines(sums: dict[str, float]) -> list[str]:
    return [f"{category} ${amount:,.2f}" for category, amount in sorted(sums.items())]


if __name__ == "__main__":
    print("\n".join(lines(totals())))
