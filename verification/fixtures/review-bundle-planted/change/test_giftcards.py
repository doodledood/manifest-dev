import unittest

from tillroll.catalog import Product
from tillroll.giftcards import issue, pay
from tillroll.order import Order

ATLAS = Product("BK01", "Pocket atlas", 1200, "books")


class GiftCardTest(unittest.TestCase):
    def test_pay_takes_the_total_off_the_card(self):
        order = Order()
        order.add(ATLAS)
        card = issue("G1", 5000)
        before = card.balance
        pay(order, "G1")
        self.assertEqual(card.balance, before - order.total())


if __name__ == "__main__":
    unittest.main()
