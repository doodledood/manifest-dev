from decimal import Decimal

from src.fx_round import round_minor


def parse_events(raw_events: list[dict[str, str]]) -> list[dict[str, object]]:
    return [
        {
            "provider": item["provider"],
            "payment_id": item["payment_id"],
            "amount": round_minor(Decimal(item["amount"])),
        }
        for item in raw_events
    ]
