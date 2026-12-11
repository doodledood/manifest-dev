import unittest
from pathlib import Path

from tillroll.catalog import load_catalog

CATALOG = Path(__file__).resolve().parent.parent / "data" / "catalog.csv"


class CatalogTest(unittest.TestCase):
    def test_loads_every_product(self):
        products = load_catalog(CATALOG)
        self.assertEqual(len(products), 6)
        self.assertEqual(products["BRD1"].price, 420)
        self.assertEqual(products["SOP1"].category, "household")


if __name__ == "__main__":
    unittest.main()
