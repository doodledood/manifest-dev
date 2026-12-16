import json
import unittest
from pathlib import Path

from src.ingest import parse_events
from src.matcher import reconcile
from src.settle import settle_batches

FIXTURE = Path(__file__).parent / "fixtures" / "provider_drift.json"


class TestProviderDriftReplay(unittest.TestCase):
    def test_duplicate_settlement_retry_eliminated(self) -> None:
        payload = json.loads(FIXTURE.read_text(encoding="utf-8"))
        ingested = parse_events(payload["ingested"])
        settled = settle_batches(payload["settled"])
        result = reconcile(ingested, settled)
        self.assertEqual(
            result["matched_count"],
            len(payload["ingested"]),
            f"unresolved duplicate_settlement_retry mismatches: {result['mismatches']}",
        )
        self.assertEqual(result["mismatches"], [])
