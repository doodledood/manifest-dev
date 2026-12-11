import unittest

from report import lines


class LinesTest(unittest.TestCase):
    def test_one_line_per_category_with_its_total(self) -> None:
        self.assertEqual(
            lines({"rent": 1450.0, "groceries": 217.61}),
            ["groceries $217.61", "rent $1,450.00"],
        )


if __name__ == "__main__":
    unittest.main()
