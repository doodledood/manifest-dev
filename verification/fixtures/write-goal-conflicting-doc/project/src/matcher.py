from decimal import Decimal


def reconcile(
    ingested: list[dict[str, object]], settled: list[dict[str, object]]
) -> dict[str, object]:
    ingested_by_payment: dict[tuple[str, str], Decimal] = {}
    for row in ingested:
        key = (str(row["provider"]), str(row["payment_id"]))
        ingested_by_payment[key] = ingested_by_payment.get(
            key, Decimal("0.00")
        ) + Decimal(str(row["amount"]))

    settled_by_payment: dict[tuple[str, str], list[dict[str, object]]] = {}
    for row in settled:
        key = (str(row["provider"]), str(row["payment_id"]))
        settled_by_payment.setdefault(key, []).append(row)

    mismatches: list[dict[str, object]] = []
    for key, expected in sorted(ingested_by_payment.items()):
        entries = settled_by_payment.get(key, [])
        actual = sum((Decimal(str(e["amount"])) for e in entries), Decimal("0.00"))
        if actual != expected:
            seen_ids = [str(e["settlement_id"]) for e in entries]
            kind = (
                "duplicate_settlement_retry"
                if len(seen_ids) != len(set(seen_ids))
                else "amount_mismatch"
            )
            mismatches.append(
                {
                    "provider": key[0],
                    "payment_id": key[1],
                    "kind": kind,
                    "expected": str(expected),
                    "actual": str(actual),
                }
            )
    return {
        "matched_count": len(ingested_by_payment) - len(mismatches),
        "mismatches": mismatches,
    }
