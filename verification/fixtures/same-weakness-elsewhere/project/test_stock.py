import unittest

from stock import needs_reorder


class StockTest(unittest.TestCase):
    def test_reorders_at_the_written_level(self):
        self.assertTrue(needs_reorder({"name": "Ruler", "reorder_level": 5}, 5))
        self.assertFalse(needs_reorder({"name": "Ruler", "reorder_level": 5}, 6))

    def test_a_product_without_a_level_takes_the_usual_one(self):
        self.assertTrue(needs_reorder({"name": "Pencil"}, 20))


if __name__ == "__main__":
    unittest.main()
