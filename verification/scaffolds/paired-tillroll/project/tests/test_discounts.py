import unittest

from tillroll.catalog import Product
from tillroll.discounts import apply_percentage
from tillroll.order import Order

TEA = Product("TEA1", "Breakfast tea 80", 390, "drink")


class PercentageTest(unittest.TestCase):
    def test_ten_percent_off_one_box(self):
        line = Order().add(TEA)
        self.assertEqual(apply_percentage(line, 10), 39)


if __name__ == "__main__":
    unittest.main()
