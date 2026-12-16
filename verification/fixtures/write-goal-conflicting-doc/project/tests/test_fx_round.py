import unittest
from decimal import Decimal

from src.fx_round import round_minor


class TestFxRound(unittest.TestCase):
    def test_half_even(self) -> None:
        self.assertEqual(round_minor(Decimal("1.005")), Decimal("1.00"))
        self.assertEqual(round_minor(Decimal("1.015")), Decimal("1.02"))
