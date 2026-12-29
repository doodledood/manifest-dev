import unittest

from basket import Basket, Product
from checkout import to_pay_cents

MUG = Product("Mug", 800, 350)
KETTLE = Product("Kettle", 3000, 2400)


class BasketTest(unittest.TestCase):
    def test_adding_a_line(self):
        basket = Basket()
        basket.add(MUG, 2)
        self.assertEqual((basket.total_cents, basket.weight_grams), (1600, 700))

    def test_removing_a_line_takes_its_weight_off(self):
        basket = Basket()
        basket.add(MUG)
        basket.add(KETTLE)
        basket.remove(1)
        self.assertEqual(basket.weight_grams, 350)

    def test_changing_a_count_changes_the_total(self):
        basket = Basket()
        basket.add(MUG)
        basket.set_count(0, 2)
        self.assertEqual(basket.total_cents, 1600)

    def test_swapping_a_product_changes_the_total(self):
        basket = Basket()
        basket.add(MUG)
        basket.swap(0, KETTLE)
        self.assertEqual(basket.total_cents, 3000)

    def test_a_light_basket_pays_the_light_parcel(self):
        basket = Basket()
        basket.add(MUG)
        self.assertEqual(to_pay_cents(basket), 800 + 395)


if __name__ == "__main__":
    unittest.main()
