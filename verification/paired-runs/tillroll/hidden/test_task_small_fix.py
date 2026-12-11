import unittest

from tillroll.catalog import Product
from tillroll.discounts import apply_percentage
from tillroll.order import Order

TEA = Product("TEA1", "Breakfast tea 80", 390, "drink")


class SmallFix(unittest.TestCase):
    def test_percentage_comes_off_the_whole_line(self):
        line = Order().add(TEA, 3)
        self.assertEqual(apply_percentage(line, 10), 117)
