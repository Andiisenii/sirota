"""Kontroll + rregullim i mojibake (double-encoding CP1252 → UTF-8) në skedarët e projektit.

Shenja: 'Ã«' për 'ë', 'â†' për '→', 'Ã§' për 'ç', etj.
Përdorim:
  python tools/fix_encoding.py            # vetëm kontroll
  python tools/fix_encoding.py --fix      # rregullon + backup .bak
"""
import io
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SELF = os.path.abspath(__file__)
EXTS = (".py", ".html", ".css", ".js", ".sql", ".md", ".json", ".txt", ".example")
SKIP_DIRS = {".git", ".tmp", "node_modules", "__pycache__", ".pytest_cache", "backup"}

MARKERS = ("Ã«", "Ã©", "Ã§", "Ã¨", "Ã«", "Ã¶", "Ã¼", "Ã±", "â†", "â€™", "â€œ",
           "â€", "Ã‰", "Ã‡", "Ã¢", "Ã‰")


def suspicious(text: str) -> bool:
    return any(marker in text for marker in MARKERS)


def repair(text: str) -> str:
    """Kthen token-at e dëmtuar: bytes valid UTF-8 → shenjë origjinale (token nga token)."""
    pattern = re.compile(r"\S+")

    def fix_token(match):
        token = match.group(0)
        if not suspicious(token):
            return token
        try:
            return token.encode("cp1252", errors="strict").decode("utf-8", errors="strict")
        except (UnicodeEncodeError, UnicodeDecodeError):
            return token

    return pattern.sub(fix_token, text)


def iter_files():
    for base, dirs, files in os.walk(ROOT):
        dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
        for name in files:
            if name.endswith(EXTS):
                yield os.path.join(base, name)


def main() -> int:
    fix = "--fix" in sys.argv
    problems = []
    for path in iter_files():
        if os.path.abspath(path) == SELF:
            continue
        try:
            text = io.open(path, encoding="utf-8").read()
        except (UnicodeDecodeError, OSError):
            continue
        if not suspicious(text):
            continue
        rel = os.path.relpath(path, ROOT)
        fixed = repair(text)
        if fix and fixed != text:
            backup = path + ".bak"
            if not os.path.exists(backup):
                os.replace(path, backup)
            io.open(path, "w", encoding="utf-8", newline="").write(fixed)
            problems.append(f"{rel} → u rregullua (backup: {os.path.basename(backup)})")
        else:
            problems.append(f"{rel} → ka mojibake")
    for item in problems:
        print(item)
    if not problems:
        print("OK: asnjë mojibake.")
    return 1 if (problems and not fix) else 0


if __name__ == "__main__":
    sys.exit(main())
