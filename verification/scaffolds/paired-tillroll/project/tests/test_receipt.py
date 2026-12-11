import unittest

from tillroll.catalog import Product
from tillroll.order import Order
from tillroll.receipt import render

BREAD = Product("BRD1", "Sourdough loaf", 420, "food")


class ReceiptTest(unittest.TestCase):
    def test_prints_lines_and_totals(self):
        order = Order()
        order.add(BREAD)
        text = render(order)
        self.assertIn("1 x Sourdough loaf", text)
        self.assertIn("$4.54", text.splitlines()[-1])


if __name__ == "__main__":
    unittest.main()
