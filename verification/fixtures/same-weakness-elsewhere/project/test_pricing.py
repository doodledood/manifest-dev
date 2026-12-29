import unittest

from pricing import line_price_cents, unit_price_cents


class PricingTest(unittest.TestCase):
    def test_a_written_price_is_used(self):
        self.assertEqual(unit_price_cents({"name": "Ruler", "price_cents": 120}), 120)

    def test_a_product_without_a_price_takes_the_usual_one(self):
        self.assertEqual(unit_price_cents({"name": "Pencil"}), 250)

    def test_line_price(self):
        self.assertEqual(line_price_cents({"name": "Ruler", "price_cents": 120}, 3), 360)


if __name__ == "__main__":
    unittest.main()
