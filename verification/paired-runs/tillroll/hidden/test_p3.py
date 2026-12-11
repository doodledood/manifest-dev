import unittest

from tillroll.money import format_money


class P3(unittest.TestCase):
    def test_negative_amount_keeps_its_sign(self):
        text = format_money(-39)
        self.assertIn("-", text)
        self.assertIn("0.39", text)
