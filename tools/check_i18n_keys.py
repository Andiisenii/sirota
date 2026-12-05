"""Kontrollon çelësat i18n që përdoren në templates kundrejt atyre në i18n.py."""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
import i18n  # noqa: E402

TPL = ROOT / "templates"
PATTERN = re.compile(r"""\bt\(\s*['"]([a-z0-9_]+)['"]""")

used: dict[str, set[str]] = {}
for path in TPL.rglob("*.html"):
    text = path.read_text(encoding="utf-8", errors="replace")
    for key in PATTERN.findall(text):
        used.setdefault(key, set()).add(str(path.relative_to(ROOT)))

missing = []
for key in sorted(used):
    values = []
    for lang in ("sq", "en", "mk"):
        try:
            values.append(i18n.t(key, lang=lang))
        except Exception:
            values.append(None)
    if any(v is None for v in values) or any(v == key for v in values):
        missing.append((key, values, sorted(used[key])))

if not missing:
    print("OK: të gjitha çelësat e përdorura në templates ekzistojnë dhe janë të përkthyer.")
else:
    print(f"MUNGESËN {len(missing)} çelësa:")
    for key, values, files in missing:
        print(f"  - {key}: {values}")
        for f in files[:3]:
            print(f"      {f}")
