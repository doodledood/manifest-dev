import json
import tempfile
import unittest
from pathlib import Path

from support import run_cli


class Feature(unittest.TestCase):
    def test_every_fourth_unit_is_free(self):
        with tempfile.TemporaryDirectory() as tmp:
            catalog = Path(tmp) / "catalog.csv"
            catalog.write_text(
                "sku,name,price,category,promo\nMLK1,Whole milk 1l,1.35,drink,3\nJAM1,Plum jam,3.10,food,\n",
                encoding="utf-8",
            )
            order = Path(tmp) / "order.json"
            order.write_text(json.dumps({"items": [{"sku": "MLK1", "quantity": 4}]}), encoding="utf-8")
            result = run_cli(str(order), "--catalog", str(catalog))
        self.assertEqual(result.returncode, 0, result.stderr)
        lines = result.stdout.splitlines()
        self.assertIn("4.37", lines[-1])  # 3 x 1.35 = 4.05, plus 8% tax = 0.32
        self.assertTrue(any("1.35" in line for line in lines[1:-3]), result.stdout)
