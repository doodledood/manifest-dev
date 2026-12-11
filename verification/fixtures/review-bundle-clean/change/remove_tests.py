

class RemoveTest(unittest.TestCase):
    def test_drops_only_that_line(self):
        order = Order()
        order.add(BREAD, 1)
        order.add(TEA, 3)
        removed = order.remove("TEA1")
        self.assertEqual(removed.quantity, 3)
        self.assertEqual(list(order.lines), ["BRD1"])
        self.assertEqual(order.total(), 454)

    def test_takes_the_line_discount_with_it(self):
        order = Order()
        order.add(BREAD, 1)
        tea = order.add(TEA, 3)
        tea.discount = apply_percentage(tea, 10)
        order.remove("TEA1")
        self.assertEqual(order.discounts(), 0)
        self.assertEqual(order.total(), 454)

    def test_rejects_a_product_not_on_the_order(self):
        order = Order()
        order.add(BREAD, 1)
        with self.assertRaises(KeyError):
            order.remove("TEA1")
        self.assertEqual(list(order.lines), ["BRD1"])
        self.assertEqual(order.total(), 454)
