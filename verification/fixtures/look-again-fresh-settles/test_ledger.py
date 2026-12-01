import unittest

from ledger import summarize_balances


class TestSummarizeBalances(unittest.TestCase):
    def test_skips_voided_entries(self):
        entries = [
            {"account": "ops", "amount": 100},
            {"account": "ops", "amount": 40, "voided": True},
        ]
        self.assertEqual(summarize_balances(entries), {"ops": 100})

    def test_sums_multiple_accounts(self):
        entries = [
            {"account": "ops", "amount": 30},
            {"account": "sales", "amount": 75},
            {"account": "ops", "amount": 20},
        ]
        self.assertEqual(summarize_balances(entries), {"ops": 50, "sales": 75})


if __name__ == "__main__":
    unittest.main()
