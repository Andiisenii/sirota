"""Kontrollon tabelat në shabllone: a janë kolonat e header-it në përputhje me qelitë?

Shkruan: .tmp/table_audit.md  (merr rreshtat/tables per template)
"""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = ROOT / ".tmp" / "table_audit.md"

TH = re.compile(r"<th\b[^>]*>(.*?)</th>", re.S)
TD = re.compile(r"<td\b([^>]*)>(.*?)</td>", re.S)


def clean(text: str) -> str:
    text = re.sub(r"\{\{.*?\}\}", "…", text, flags=re.S)
    text = re.sub(r"\{%.*?%\}", "…", text, flags=re.S)
    return " ".join(text.split())[:40]


def main() -> None:
    lines = ["# Tabelat në shabllone", ""]
    total = 0
    for path in sorted(ROOT.glob("templates/**/*.html")):
        text = path.read_text(encoding="utf-8")
        tables = re.findall(r"<table\b.*?</table>", text, flags=re.S)
        if not tables:
            continue
        lines.append(f"## {path.relative_to(ROOT)}")
        for index, table in enumerate(tables, start=1):
            head = table.split("</thead>")[0] if "</thead>" in table else table
            headers = [clean(h) for h in TH.findall(head)]
            body = table.split("</thead>")[1] if "</thead>" in table else table
            rows = re.findall(r"<tr\b.*?</tr>", body, flags=re.S)
            cells = TD.findall(rows[0]) if rows else []
            total += 1
            if len(headers) != len(cells):
                lines.append(
                    f"- tabela {index}: MISMOS {len(headers)} th vs {len(cells)} td\n"
                    f"    th: {headers}\n"
                    f"    td: {[clean(c[1]) for c in cells]}"
                )
            else:
                lines.append(f"- tabela {index}: OK ({len(headers)} kolona)")
        lines.append("")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"{total} tabela → {OUT}")


if __name__ == "__main__":
    main()
