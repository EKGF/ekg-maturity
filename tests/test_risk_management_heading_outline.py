import re
from pathlib import Path


def test_risk_management_value_outline() -> None:
    source = (
        Path(__file__).resolve().parents[1]
        / "docs-fragments/pillar/business/business-enablers/risk-management/value.md"
    )
    headings = re.findall(r"^(#+) +\S", source.read_text(encoding="utf-8"), re.MULTILINE)

    assert [len(heading) for heading in headings] == [2, 3, 3]
