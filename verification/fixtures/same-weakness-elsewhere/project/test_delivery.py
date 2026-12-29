import unittest

from delivery import boxes_needed, delivery_fee_cents


class DeliveryTest(unittest.TestCase):
    def test_a_written_fee_is_used(self):
        self.assertEqual(delivery_fee_cents({"name": "Island", "fee_cents": 1250}), 1250)

    def test_a_zone_without_a_fee_takes_the_usual_one(self):
        self.assertEqual(delivery_fee_cents({"name": "Mainland"}), 495)

    def test_full_boxes(self):
        self.assertEqual(boxes_needed(24), 2)


if __name__ == "__main__":
    unittest.main()
