"""Shton data-label në <td> (nga header-i i tabelës) → tabela bëhet "karta" në telefon.

Vetëm shabllonet; pa prekur asnjë logjikë.
"""
from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
FALLBACK_LABEL = "{{ t('admin_col_actions') }}"

TABLE_RE = re.compile(r"<table\b.*?</table>", re.S)
HEAD_ROW_RE = re.compile(r"<thead\b.*?</thead>", re.S)
TH_RE = re.compile(r"<th\b[^>]*>(.*?)</th>", re.S)
TR_RE = re.compile(r"<tr\b[^>]*>.*?</tr>", re.S)
TD_RE = re.compile(r"<td\b([^>]*)>", re.S)


def header_labels(head_html: str) -> list[str]:
    labels = []
    for cell in TH_RE.findall(head_html):
        text = " ".join(cell.split())
        if not text:
            labels.append(FALLBACK_LABEL)
            continue
        labels.append(text)
    return labels


def add_labels_to_rows(table_html: str) -> tuple[str, int]:
    if "<thead" not in table_html:
        return table_html, 0
    head_match = HEAD_ROW_RE.search(table_html)
    if not head_match:
        return table_html, 0
    labels = header_labels(head_match.group(0))
    if not labels:
        return table_html, 0

    head_start, head_end = head_match.span()
    head = table_html[head_start:head_end]
    body = table_html[head_end:]
    added = 0

    def fix_row(match: re.Match) -> str:
        nonlocal added
        row = match.group(0)
        index = 0

        def fix_cell(cell_match: re.Match) -> str:
            nonlocal index, added
            attrs = cell_match.group(1)
            label = labels[index] if index < len(labels) else ""
            index += 1
            if not label or "data-label" in attrs:
                return cell_match.group(0)
            attrs = attrs.rstrip()
            if attrs.endswith("/"):
                attrs = attrs[:-1].rstrip()
            added += 1
            return f'<td{attrs} data-label="{label}">'

        return TD_RE.sub(fix_cell, row)

    body = TR_RE.sub(fix_row, body)
    return table_html[:head_start] + head + body, added


def main() -> None:
    total = 0
    for path in sorted(ROOT.glob("templates/**/*.html")):
        text = path.read_text(encoding="utf-8")
        if "<table" not in text:
            continue
        new_text = text
        count = 0

        # zëvendëso tabelat një nga një (për të shmangur ndërhyrje në tekstin e fjalëve)
        pieces = []
        cursor = 0
        for match in TABLE_RE.finditer(text):
            pieces.append(text[cursor:match.start()])
            table, added = add_labels_to_rows(match.group(0))
            pieces.append(table)
            count += added
            cursor = match.end()
        pieces.append(text[cursor:])
        new_text = "".join(pieces)
        if new_text != text:
            path.write_text(new_text, encoding="utf-8")
            total += count
            print(f"{path.relative_to(ROOT)}: +{count} data-label")
    print(f"gjithsej: {total}")


if __name__ == "__main__":
    main()
