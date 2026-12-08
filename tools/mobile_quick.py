"""Kontroll i shpejtë i mobilit: mbivendosje horizontale + elemente jashtë ekrani.

Përdorim: python tools/mobile_quick.py [base] [lang]
"""
from __future__ import annotations

import os
import sys

BASE = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:5099"
LANG = sys.argv[2] if len(sys.argv) > 2 else "mk"

PAGES = [
    ("home", "/"),
    ("catalog", "/catalog"),
    ("course-adults", "/c/cyber-hygiene"),
    ("course-kids", "/c/siguria-kibernetike-femijet-6-10"),
    ("how", "/how-it-works"),
    ("for-org", "/for-organizations"),
    ("legal", "/legal"),
    ("privacy", "/privacy"),
    ("terms", "/terms"),
    ("contact", "/contact"),
    ("verify", "/verify"),
    ("login", "/login"),
    ("register", "/register"),
    ("forgot", "/forgot-password"),
]

JS = """
() => {
  const vw = window.innerWidth;
  const docW = document.documentElement.scrollWidth;
  const over = docW - vw;
  const bad = [];
  document.querySelectorAll('body *').forEach((el) => {
    const r = el.getBoundingClientRect();
    if (r.width === 0 || r.height === 0) { return; }
    if (r.right > vw + 2) {
      const cs = getComputedStyle(el);
      if (cs.overflowX === 'auto' || cs.overflowX === 'scroll' || cs.overflowX === 'hidden') { return; }
      let parent = el.parentElement, scrollable = false;
      while (parent && parent !== document.body) {
        const pcs = getComputedStyle(parent);
        if (pcs.overflowX === 'auto' || pcs.overflowX === 'scroll') { scrollable = true; break; }
        parent = parent.parentElement;
      }
      if (scrollable) { return; }
      bad.push({
        tag: el.tagName.toLowerCase(),
        cls: (el.className || '').toString().slice(0, 60),
        right: Math.round(r.right),
        text: (el.textContent || '').trim().slice(0, 50)
      });
    }
  });
  return { over, vw, docW, bad: bad.slice(0, 6) };
}
"""


def main() -> None:
    from playwright.sync_api import sync_playwright

    problems = 0
    with sync_playwright() as pw:
        browser = pw.chromium.launch()
        context = browser.new_context(
            viewport={"width": 390, "height": 844},
            locale="mk-MK",
            is_mobile=True,
            has_touch=True,
        )
        context.add_cookies([{"name": "sirota_lang", "value": LANG, "url": BASE}])
        page = context.new_page()
        for name, path in PAGES:
            try:
                page.goto(BASE + path, wait_until="domcontentloaded", timeout=20000)
                page.wait_for_timeout(400)
                data = page.evaluate(JS)
            except Exception as exc:
                print(f"{name:14s} ERR {str(exc)[:80]}")
                continue
            if data["over"] > 2:
                problems += 1
                print(f"{name:14s} OVERFLOW +{data['over']}px (doc {data['docW']} > vw {data['vw']})")
                for bad in data["bad"]:
                    print(f"    - <{bad['tag']} class=\"{bad['cls']}\"> right={bad['right']} :: {bad['text']}")
            else:
                print(f"{name:14s} OK")
        browser.close()
    print(f"\nfaqe me overflow: {problems}/{len(PAGES)}")


if __name__ == "__main__":
    main()
