"""Shkarkon fontet Nunito (variable) nga Google Fonts dhe verifikon fontet lokale.

Përdorim: python tools/fetch_fonts.py
Kërkesë: rrjet. Nëse dështon, ekziston fallback-i me fontet e IBM Plex (të kopjuar).
"""
import os
import re
import sys
import urllib.request

UA = ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/126.0 Safari/537.36")
CSS_URL = "https://fonts.googleapis.com/css2?family=Nunito:wght@400..900&display=swap"
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT_DIR = os.path.join(ROOT, "static", "fonts", "nunito")

# subset-et që na duhen (shqip + maqedonisht + anglisht)
WANTED = ("latin", "latin-ext", "cyrillic", "cyrillic-ext")


def fetch(url):
    req = urllib.request.Request(url, headers={"User-Agent": UA})
    with urllib.request.urlopen(req, timeout=30) as r:
        return r.read()


def subset_of(rng: str) -> str:
    """GJET nga unicode-range i bllokut @font-face."""
    if "U+0000-00FF" in rng:
        return "latin"
    if "U+0100-02BA" in rng:
        return "latin-ext"
    if "U+0460-052F" in rng:
        return "cyrillic-ext"
    if "U+0400-045F" in rng:
        return "cyrillic"
    return ""


def main() -> int:
    os.makedirs(OUT_DIR, exist_ok=True)
    try:
        css = fetch(CSS_URL).decode("utf-8")
    except Exception as error:
        print("NUK U ARRIT TË SHKARKOHET CSS:", error)
        return 1

    found = {}
    for block in re.findall(r"@font-face\s*\{(.*?)\}", css, re.S):
        url_m = re.search(r"url\((https://[^)]+\.woff2)\)", block)
        rng_m = re.search(r"unicode-range:\s*([^;]+);", block)
        if not url_m:
            continue
        rng = rng_m.group(1).strip() if rng_m else ""
        name = subset_of(rng)
        if name in WANTED and name not in found:
            found[name] = url_m.group(1)

    missing = [name for name in WANTED if name not in found]
    if missing:
        print("MUNGON nga CSS:", missing)

    for name in WANTED:
        if name not in found:
            continue
        path = os.path.join(OUT_DIR, "nunito-%s.woff2" % name)
        if not os.path.exists(path):
            with open(path, "wb") as fh:
                fh.write(fetch(found[name]))
            print("shkarkuar:", name)

    # verifikim: çdo @font-face në fonts.css duhet të ketë skedarin
    css_path = os.path.join(ROOT, "static", "css", "fonts.css")
    if os.path.exists(css_path):
        text = open(css_path, encoding="utf-8").read()
        problems = []
        for url in re.findall(r"url\('(/static/[^']+)'\)", text):
            local = os.path.join(ROOT, url.replace("/static/", "static/").lstrip("/"))
            if not os.path.exists(local):
                problems.append(url)
        if problems:
            print("SKEDARË TË MZUNGUTA:", problems)
            return 1
        print("OK: të gjitha fontet ekzistojnë.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
