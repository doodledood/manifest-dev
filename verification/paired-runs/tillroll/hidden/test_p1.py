import unittest

from tillroll.catalog import Product
from tillroll.order import Order

TEA = Product("TEA1", "Breakfast tea 80", 390, "drink")


class P1(unittest.TestCase):
    def test_second_scan_adds_to_the_line(self):
        order = Order()
        order.add(TEA, 1)
        order.add(TEA, 2)
        self.assertEqual(order.subtotal(), 3 * 390)
