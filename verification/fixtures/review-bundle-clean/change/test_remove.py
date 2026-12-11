import unittest

from tillroll.catalog import Product
from tillroll.order import Order

TEA = Product("TEA1", "Breakfast tea 80", 390, "drink")


class RemoveTest(unittest.TestCase):
    def test_removes_some_units(self):
        order = Order()
        order.add(TEA, 3)
        order.remove("TEA1", 2)
        self.assertEqual(order.subtotal(), 390)

    def test_drops_the_line_at_zero(self):
        order = Order()
        order.add(TEA, 1)
        order.remove("TEA1")
        self.assertEqual(order.lines, {})

    def test_rejects_more_than_is_on_the_line(self):
        order = Order()
        order.add(TEA, 1)
        with self.assertRaises(ValueError):
            order.remove("TEA1", 2)
        self.assertEqual(order.subtotal(), 390)

    def test_rejects_a_product_not_on_the_order(self):
        with self.assertRaises(KeyError):
            Order().remove("TEA1")


if __name__ == "__main__":
    unittest.main()
