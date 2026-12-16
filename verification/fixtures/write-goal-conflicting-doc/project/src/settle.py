from decimal import Decimal

from src.fx_round import round_minor


def settle_batches(raw_entries: list[dict[str, str]]) -> list[dict[str, object]]:
    return [
        {
            "provider": item["provider"],
            "payment_id": item["payment_id"],
            "settlement_id": item["settlement_id"],
            "amount": round_minor(Decimal(item["amount"])),
        }
        for item in raw_entries
    ]
