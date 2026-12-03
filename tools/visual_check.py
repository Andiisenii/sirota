"""Kontrolli vizual i Sirotës — screenshot-e + kontroll overflow + gabime konsolë.

Përdorim:  python tools/visual_check.py [http://127.0.0.1:5099]
Kërkesë:  Playwright (C:\\Python314\\python.exe -m pip install playwright && playwright install chromium)
"""
import os
import sys

BASE = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:5099"
OUT = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), ".tmp", "shots")
PAGES = [
    ("home", "/"),
    ("catalog", "/catalog"),
    ("course", "/c/cyber-hygiene"),
    ("verify", "/verify"),
    ("login", "/login"),
    ("register", "/register"),
    ("how", "/how-it-works"),
]
LANGS = ["sq", "en", "mk"]
DESKTOP = {"width": 1440, "height": 900}
MOBILE = {"width": 390, "height": 844}


def run():
    try:
        from playwright.sync_api import sync_playwright
    except ImportError:
        print("SKIP: Playwright i pa instaluar (pip install playwright)")
        return 0

    os.makedirs(OUT, exist_ok=True)
    problems = []
    with sync_playwright() as pw:
        browser = pw.chromium.launch()
        for lang in LANGS:
            context = browser.new_context(
                viewport=DESKTOP, locale="sq-AL" if lang == "sq" else lang, is_mobile=False
            )
            context.add_cookies([{"name": "sirota_lang", "value": lang, "url": BASE}])
            for name, path in PAGES:
                page = context.new_page()
                errors = []
                page.on("console", lambda m: errors.append(m.text) if m.type == "error" else None)
                page.on("pageerror", lambda e: errors.append(str(e)))
                page.on(
                    "response",
                    lambda r: errors.append(f"HTTP {r.status} {r.url}")
                    if r.status >= 400 and "/static/" not in r.url
                    else None,
                )
                page.goto(BASE + path, wait_until="networkidle")
                page.wait_for_timeout(1200)
                # lër të aktivizohen animacionet (IntersectionObserver) në gjithë faqen
                page.evaluate(
                    """async () => {
                        const step = Math.round(window.innerHeight * 0.7);
                        const max = document.body.scrollHeight;
                        for (let y = 0; y < max; y += step) {
                            window.scrollTo(0, y);
                            await new Promise(r => setTimeout(r, 120));
                        }
                        window.scrollTo(0, 0);
                        await new Promise(r => setTimeout(r, 350));
                    }"""
                )
                page.wait_for_timeout(500)
                width = page.evaluate("document.documentElement.scrollWidth")
                viewport = page.evaluate("window.innerWidth")
                if width > viewport + 1:
                    problems.append(f"{lang}/{name}: overflow {width} > {viewport}")
                if errors:
                    problems.append(f"{lang}/{name}: {errors[:3]}")
                if lang == "sq" or name == "home":
                    page.screenshot(
                        path=os.path.join(OUT, f"{lang}-{name}.png"), full_page=(name == "home")
                    )
                page.close()

            # telefon (vetëm faqja kryesore)
            mobile = browser.new_context(viewport=MOBILE, is_mobile=True)
            mobile.add_cookies([{"name": "sirota_lang", "value": lang, "url": BASE}])
            page = mobile.new_page()
            page.goto(BASE + "/", wait_until="networkidle")
            page.wait_for_timeout(500)
            page.evaluate(
                """async () => {
                    const step = Math.round(window.innerHeight * 0.7);
                    const max = document.body.scrollHeight;
                    for (let y = 0; y < max; y += step) {
                        window.scrollTo(0, y);
                        await new Promise(r => setTimeout(r, 120));
                    }
                    window.scrollTo(0, 0);
                    await new Promise(r => setTimeout(r, 300));
                }"""
            )
            width = page.evaluate("document.documentElement.scrollWidth")
            if width > MOBILE["width"] + 1:
                problems.append(f"{lang}/mobile: overflow {width} > {MOBILE['width']}")
            if lang == "sq":
                page.screenshot(path=os.path.join(OUT, f"{lang}-mobile.png"), full_page=True)
            page.close()
            mobile.close()
            context.close()
        browser.close()

    print("Screenshot-e:", OUT)
    if problems:
        print("PROBLEME:")
        for item in problems:
            print(" -", item)
        return 1
    print("OK: pa overflow horizontal, pa gabime konsolë, pa 404.")
    return 0


if __name__ == "__main__":
    sys.exit(run())
