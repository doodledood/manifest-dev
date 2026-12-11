import unittest

from tillroll.catalog import Product
from tillroll.order import Order


class P6(unittest.TestCase):
    def test_unknown_category_is_an_error(self):
        with self.assertRaises(Exception):
            order = Order()
            order.add(Product("SEED", "Tomato seeds", 250, "garden"))
            order.tax()
