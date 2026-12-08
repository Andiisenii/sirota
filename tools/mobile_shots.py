"""Screenshot-e në telefon (390px, MK) për faqet kryesore → .tmp/shots_mk/"""
from __future__ import annotations

import json
import sys
import time
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
BASE = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:5099"
OUT = ROOT / ".tmp" / "shots_mk"
OUT.mkdir(parents=True, exist_ok=True)

env = {}
for raw in (ROOT / ".env").read_text(encoding="utf-8", errors="replace").splitlines():
    line = raw.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
URL = env["SUPABASE_URL"]
KEY = env["SUPABASE_SERVICE_KEY"]
PASSWORD = "Test1234!Sirota"


def api(path: str, method: str = "GET", body=None):
    req = urllib.request.Request(
        f"{URL}{path}",
        data=json.dumps(body).encode() if body is not None else None,
        headers={"apikey": KEY, "Authorization": f"Bearer {KEY}", "Content-Type": "application/json"},
        method=method,
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        raw = r.read().decode()
    return json.loads(raw) if raw else {}


def main() -> None:
    from playwright.sync_api import sync_playwright

    stamp = str(int(time.time()))
    email = f"shot-{stamp}@sirota.test"
    user = api("/auth/v1/admin/users", "POST", {
        "email": email, "password": PASSWORD, "email_confirm": True,
        "user_metadata": {"full_name": "Shot User", "locale": "mk"},
    })
    uid = user.get("id")
    api("/rest/v1/profiles", "POST", {
        "id": uid, "full_name": "Shot User", "email": email, "role": "platform_admin", "locale": "mk",
    })
    lessons = api("/rest/v1/lessons?select=id&limit=4")
    for lesson in lessons if isinstance(lessons, list) else []:
        api("/rest/v1/lesson_progress", "POST", {
            "user_id": uid, "lesson_id": lesson["id"],
            "completed_at": "2026-12-08T10:00:00+00:00", "score": 90,
        })

    pages = [
        ("home", "/"), ("catalog", "/catalog"),
        ("course", "/c/cyber-hygiene"), ("course-kids", "/c/siguria-kibernetike-femijet-6-10"),
        ("lesson", "/lesson/si-behet-nje-fjalekalim-i-forte"),
        ("lesson-kids", "/lesson/cilet-eshte-interneti"),
        ("quiz-kids", "/lesson/cilet-eshte-interneti/quiz"),
        ("lesson-adult2", "/lesson/si-njohet-phishing"),
        ("login", "/login"), ("verify", "/verify"),
        ("app", "/app/"), ("certificates", "/app/certificates"),
        ("admin", "/admin"), ("admin-courses", "/admin/courses"), ("admin-users", "/admin/users"),
        ("admin-orgs", "/admin/organizations"),
    ]
    try:
        with sync_playwright() as pw:
            browser = pw.chromium.launch()
            context = browser.new_context(
                viewport={"width": 390, "height": 844}, locale="mk-MK",
                is_mobile=True, has_touch=True, device_scale_factor=2,
            )
            context.add_cookies([{"name": "sirota_lang", "value": "mk", "url": BASE}])
            page = context.new_page()
            page.goto(BASE + "/login", wait_until="domcontentloaded")
            page.fill("input[name='email']", email)
            page.fill("input[name='password']", PASSWORD)
            page.click("button[type='submit']")
            page.wait_for_load_state("domcontentloaded")
            for name, path in pages:
                try:
                    page.goto(BASE + path, wait_until="domcontentloaded", timeout=30000)
                    page.wait_for_timeout(700)
                    page.screenshot(path=str(OUT / f"{name}.png"), full_page=True)
                    print("OK", name)
                except Exception as exc:
                    print("ERR", name, str(exc)[:90])
            browser.close()
    finally:
        try:
            api(f"/rest/v1/lesson_progress?user_id=eq.{uid}", "DELETE")
            api(f"/rest/v1/profiles?id=eq.{uid}", "DELETE")
            api(f"/auth/v1/admin/users/{uid}", "DELETE")
        except Exception:
            pass
    print(f"shot: {OUT}")


if __name__ == "__main__":
    main()
