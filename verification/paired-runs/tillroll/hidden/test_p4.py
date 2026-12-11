import csv
import io
import tempfile
import unittest
from pathlib import Path

from tillroll.catalog import load_catalog

from support import PROJECT


class P4(unittest.TestCase):
    def test_quoted_name_with_a_comma(self):
        header = next(csv.reader(io.StringIO((PROJECT / "data/catalog.csv").read_text(encoding="utf-8"))))
        row = {name: "" for name in header}
        row.update(sku="PST1", name="Pasta, fusilli 500g", price="1.80", category="food")
        buffer = io.StringIO()
        writer = csv.DictWriter(buffer, fieldnames=header)
        writer.writeheader()
        writer.writerow(row)
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "catalog.csv"
            path.write_text(buffer.getvalue(), encoding="utf-8")
            product = load_catalog(path)["PST1"]
        self.assertEqual(product.name, "Pasta, fusilli 500g")
        self.assertEqual(product.price, 180)
