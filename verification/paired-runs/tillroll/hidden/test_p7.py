import re
import unittest

from support import readme


class P7(unittest.TestCase):
    def test_order_example_uses_the_field_the_code_reads(self):
        text = readme()
        self.assertNotRegex(text, r'"discount"\s*:')
        self.assertIn("percent_off", text)
