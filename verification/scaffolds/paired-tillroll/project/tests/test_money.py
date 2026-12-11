import unittest

from tillroll.money import format_money, parse_amount


class MoneyTest(unittest.TestCase):
    def test_parses_decimal_amounts_as_cents(self):
        self.assertEqual(parse_amount("12.34"), 1234)
        self.assertEqual(parse_amount("4.2"), 420)
        self.assertEqual(parse_amount("-0.50"), -50)

    def test_formats_cents(self):
        self.assertEqual(format_money(1234), "$12.34")
        self.assertEqual(format_money(5, "£"), "£0.05")


if __name__ == "__main__":
    unittest.main()
