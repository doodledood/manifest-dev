import unittest

from basket import basket_total, line_total, slip


class BasketTest(unittest.TestCase):
    def test_line_without_discount(self):
        self.assertEqual(line_total(250, 3), 750)

    def test_basket_total(self):
        lines = [{"name": "eggs", "unit": 250, "qty": 2}, {"name": "honey", "unit": 600, "qty": 1, "off": 10}]
        self.assertEqual(basket_total(lines), 500 + 540)

    def test_slip_ends_with_the_total(self):
        lines = [{"name": "eggs", "unit": 250, "qty": 2}]
        self.assertEqual(slip(lines).splitlines()[-1], "Total: £5.00")


if __name__ == "__main__":
    unittest.main()
