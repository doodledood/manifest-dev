import unittest

from fee import net_payout


class TestNetPayout(unittest.TestCase):
    def test_subtracts_fee(self):
        self.assertEqual(net_payout(500, 75), 425)

    def test_clamps_fee_exceeding_amount(self):
        self.assertEqual(net_payout(50, 75), 0)


if __name__ == "__main__":
    unittest.main()
