"""Keep emphasis portable between the independent publication pipelines."""
from pathlib import Path
import unittest


class PortableEmphasis(unittest.TestCase):
    def test_risk_assessment_retains_emphasized_method_names(self):
        source = (Path(__file__).resolve().parents[1] / "docs/article/dimensions-of-knowledge-risk-assessment.md").read_text()
        for name in ("Qualitative", "Quantitative"):
            self.assertIn(f"**{name}**", source)
            self.assertNotIn(f"^^{name}^^", source)

    def test_operations_method_reference_has_its_source_definition(self):
        source = (Path(__file__).resolve().parents[1] / "docs-fragments/pillar/technology/technology-execution/operations/background-and-intro.md").read_text()
        self.assertIn("[^method]", source)
        self.assertIn('[^method]: See also EKGF Method at https://method.ekgf.org', source)


if __name__ == "__main__":
    unittest.main()
