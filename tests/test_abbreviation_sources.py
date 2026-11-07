"""Keep each authored abbreviation unambiguous across publication targets."""

import re
import unittest
from pathlib import Path


class AbbreviationSourceTest(unittest.TestCase):
    def test_notations_have_one_authored_definition(self):
        source = Path(__file__).resolve().parents[1] / "abbreviations.md"
        definitions = {}
        for number, line in enumerate(source.read_text().splitlines(), 1):
            match = re.fullmatch(r"\*\[([^]]+)\]:\s*(.+)", line)
            if match is None:
                continue
            term, meaning = match.groups()
            self.assertNotIn(term, definitions, f"duplicate {term} at line {number}")
            definitions[term] = meaning
        self.assertEqual(definitions["SDD"], "Self-describing dataset, an EKGF standard")
        self.assertEqual(definitions["W3C"], "World Wide Web Consortium")


if __name__ == "__main__":
    unittest.main()
