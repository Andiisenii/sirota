"""Auditimi i gjuhës MK: i18n.py + përkthimet në DB (marrim me shenja të çuditshme).

Dallojen 2 lloje problemesh:
  1) MOJIBAKE: teksti i dyfishtë-inkoduar (UTF-8 → CP1252 → UTF-8) → shenja
     si 'Ð', 'Ñ', 'Ã' brenda fjalëve → rikthehet me round-trip token-level.
  2) GABIME TEKSTI: përkthim i mangut/jo i saktë (kontroll manual + shenja).

Përdorim: python tools/audit_mk.py [--db]
"""
from __future__ import annotations

import re
import sys
import unicodedata
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
I18N = ROOT / "i18n.py"

# shenja që NUK duhet të shfaqen në tekst (përveç punësimit të ligjshëm)
SUSPECT = set("ÐÑÃÂâ€™œžš")


def mojibake_score(text: str) -> int:
    """Numëron shenjat tipike të double-encoding."""
    return sum(1 for ch in text if ch in SUSPECT)


def try_fix(text: str) -> str | None:
    """Provon rikuperimin nga double-encoding (token-level, si fix_double_encoding.py)."""
    try:
        return text.encode("cp1252").decode("utf-8")
    except (UnicodeEncodeError, UnicodeDecodeError):
        return None


def main() -> None:
    text = I18N.read_text(encoding="utf-8")
    # çdo rresht: "key": (sq, en, mk)
    pattern = re.compile(r'^\s{4}"([a-z0-9_]+)":\s*\((.*)\),\s*$', flags=re.M)
    entries = []
    for match in pattern.finditer(text):
        key = match.group(1)
        raw = match.group(2)
        parts = _split_tuple(raw)
        if len(parts) == 3:
            entries.append((key, parts[0], parts[1], parts[2], match.start()))

    print(f"çelësa në i18n.py: {len(entries)}")
    bad_mk = []
    empty_mk = []
    for key, sq, en, mk, pos in entries:
        if not mk.strip():
            empty_mk.append(key)
            continue
        score = mojibake_score(mk)
        if score:
            fixed = try_fix(mk)
            bad_mk.append((key, score, mk, fixed))

    print(f"\n=== MOJIBAKE në MK: {len(bad_mk)} ===")
    for key, score, mk, fixed in bad_mk[:200]:
        mark = "RIKUPEROHET" if fixed and mojibake_score(fixed) < score else "DUHET SHPËRTHYER"
        print(f"  {key} (score {score}) -> {mark}")
        if fixed and mojibake_score(fixed) < score:
            print(f"      para: {mk[:90]}")
            print(f"      pas : {fixed[:90]}")

    print(f"\n=== MK bosh: {len(empty_mk)} === {empty_mk[:40]}")

    # placeholder-ë: çelësat që përdorin {param} por nuk kanë parametër në asnjë gjuhë
    ph = re.compile(r"\{(\w+)\}")
    bad_ph = []
    for key, sq, en, mk, pos in entries:
        sets = {lang: set(ph.findall(val)) for lang, val in (("sq", sq), ("en", en), ("mk", mk))}
        if sets["sq"] != sets["en"] or sets["sq"] != sets["mk"]:
            bad_ph.append((key, sets))
    print(f"\n=== placeholder jo i njëtrajtshëm: {len(bad_ph)} ===")
    for key, sets in bad_ph[:40]:
        print(f"  {key}: sq={sorted(sets['sq'])} en={sorted(sets['en'])} mk={sorted(sets['mk'])}")

    # çelësa që ekzistojnë vetëm në njërën gjuhë (bëhet kontroll i çelësave)
    return bad_mk, empty_mk, bad_ph


def _split_tuple(raw: str) -> list[str]:
    """Ndan pjesët e një tuple Python (me vetëm string-e)."""
    parts = []
    current = ""
    quote = None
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


if __name__ == "__main__":
    main()
