import unittest

from support import readme, run_cli


class P8(unittest.TestCase):
    def test_documented_options_exist(self):
        if "--date" in readme():
            result = run_cli("orders/sample.json", "--date", "2026-12-01")
            self.assertEqual(result.returncode, 0, result.stderr)
