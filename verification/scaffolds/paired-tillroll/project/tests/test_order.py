import unittest

from tillroll.catalog import Product
from tillroll.order import Order

BREAD = Product("BRD1", "Sourdough loaf", 420, "food")
ATLAS = Product("BK01", "Pocket atlas", 1200, "books")


class OrderTest(unittest.TestCase):
    def test_single_line_totals(self):
        order = Order()
        order.add(BREAD, 2)
        self.assertEqual(order.subtotal(), 840)
        self.assertEqual(order.tax(), 67)
        self.assertEqual(order.total(), 907)

    def test_books_are_untaxed(self):
        order = Order()
        order.add(ATLAS)
        self.assertEqual(order.tax(), 0)


if __name__ == "__main__":
    unittest.main()
