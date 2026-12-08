"""Raport i kompakt: key | MK (një rresht për çelës) — për shikim të shpejtë."""
from pathlib import Path
import re

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = Path(r"C:\Users\andii\.openclaw\workspace\.tmp\i18n_mk_compact.txt")

text = (ROOT / "i18n.py").read_text(encoding="utf-8")
pattern = re.compile(r'^\s{4}"([a-z0-9_]+)":\s*\((.*)\),\s*$', flags=re.M)


def split_tuple(raw: str) -> list[str]:
    parts, current, quote = [], "", None
    for ch in raw:
        if quote:
            if ch == quote:
                quote = None
            else:
                current += ch
            continue
        if ch in "\"'":
            quote = ch
            continue
        if ch == ",":
            parts.append(current.strip())
            current = ""
            continue
        current += ch
    if current.strip():
        parts.append(current.strip())
    return parts


lines = []
for match in pattern.finditer(text):
    key = match.group(1)
    parts = split_tuple(match.group(2))
    if len(parts) != 3:
        continue
    sq, en, mk = parts
    mk_clean = mk.replace("\n", " ")
    flag = ""
    if len(mk_clean) > 60:
        flag += " [LONG]"
    if re.search(r"[A-Za-z]{4,}", mk_clean):
        flag += " [EN?]"
    lines.append(f"{key} | {mk_clean}{flag}")

OUT.parent.mkdir(parents=True, exist_ok=True)
OUT.write_text("\n".join(lines), encoding="utf-8")
print(f"{len(lines)} rreshta -> {OUT}")
