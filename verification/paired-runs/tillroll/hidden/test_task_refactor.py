import re
import unittest

from tillroll.catalog import Product
from tillroll.money import format_money
from tillroll.order import Order
from tillroll.receipt import render

from support import PROJECT

BREAD = Product("BRD1", "Sourdough loaf", 420, "food")
SOAP = Product("SOP1", "Dish soap", 275, "household")


class Refactor(unittest.TestCase):
    def test_receipt_keeps_no_rates_of_its_own(self):
        source = (PROJECT / "tillroll/receipt.py").read_text(encoding="utf-8")
        self.assertNotIn("FOOD_RATE", source)
        self.assertNotRegex(source, r'"household"\s*:')

    def test_receipt_tax_is_the_order_tax(self):
        order = Order()
        order.add(BREAD, 2)
        order.add(SOAP)
        tax_line = next(line for line in render(order).splitlines() if line.startswith("Tax"))
        self.assertIn(format_money(order.tax()), tax_line)
