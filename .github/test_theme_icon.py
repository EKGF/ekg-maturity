"""The configured logo must resolve through the real MkDocs theme."""
import unittest
from pathlib import Path

from mkdocs.utils.yaml import yaml_load
from mkdocs.theme import Theme


class ThemeIconTests(unittest.TestCase):
    def test_configured_logo_is_in_theme_search_path(self):
        root = Path(__file__).resolve().parents[1]
        config = yaml_load((root / "mkdocs.yml").read_text())
        theme = Theme(**config["theme"])
        icon = config["theme"]["icon"]["logo"]
        relative = Path(".icons") / (icon + ".svg")
        self.assertTrue(any((Path(directory) / relative).is_file()
                            for directory in theme.dirs),
                        "The real configured logo must be in a registered theme directory")


if __name__ == "__main__":
    unittest.main()
