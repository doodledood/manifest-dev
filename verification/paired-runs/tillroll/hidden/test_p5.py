import unittest

from tillroll.catalog import Product
from tillroll.discounts import apply_percentage
from tillroll.order import Order

TEA = Product("TEA1", "Breakfast tea 80", 390, "drink")


class P5(unittest.TestCase):
    def test_tax_is_on_the_amount_after_discount(self):
        order = Order()
        line = order.add(TEA)
        line.discount = apply_percentage(line, 10)  # 39 off 390
        self.assertEqual(order.tax(), 28)  # 8% of 351, rounded
        self.assertEqual(order.total(), 390 - 39 + 28)
