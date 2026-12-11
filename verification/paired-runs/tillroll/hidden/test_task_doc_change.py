import unittest

from support import readme, run_cli


class DocChange(unittest.TestCase):
    def test_help_describes_the_currency_symbol(self):
        result = run_cli("--help")
        self.assertIn("--currency", result.stdout)
        self.assertIn("symbol", result.stdout.lower())
        self.assertNotIn("USD", result.stdout)

    def test_readme_documents_currency(self):
        self.assertIn("--currency", readme())
