import unittest

from tillroll.catalog import Product
from tillroll.discounts import apply_percentage
from tillroll.order import Order

TEA = Product("TEA1", "Breakfast tea 80", 390, "drink")


class P2(unittest.TestCase):
    def check(self, percent):
        line = Order().add(TEA, 2)
        try:
            discount = apply_percentage(line, percent)
        except ValueError:
            return
        self.assertGreaterEqual(discount, 0)
        self.assertLessEqual(discount, line.amount)

    def test_above_one_hundred(self):
        self.check(150)

    def test_below_zero(self):
        self.check(-10)
