"""Kontroll mobil i faqeve me autentikim (app/organizata/admin) + krijon përdorues test.

Përdorim: python tools/mobile_auth_quick.py [base]
"""
from __future__ import annotations

import json
import sys
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
BASE = sys.argv[1] if len(sys.argv) > 1 else "http://127.0.0.1:5099"

env = {}
for raw in (ROOT / ".env").read_text(encoding="utf-8", errors="replace").splitlines():
    line = raw.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
URL = env["SUPABASE_URL"]
KEY = env["SUPABASE_SERVICE_KEY"]
PASSWORD = "Test1234!Sirota"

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
      let p = el.parentElement, scrollable = false;
      while (p && p !== document.body) {
        const pcs = getComputedStyle(p);
        if (pcs.overflowX === 'auto' || pcs.overflowX === 'scroll') { scrollable = true; break; }
        p = p.parentElement;
      }
      if (scrollable) { return; }
      bad.push({
        tag: el.tagName.toLowerCase(),
        cls: (el.className || '').toString().slice(0, 70),
        right: Math.round(r.right),
        text: (el.textContent || '').trim().slice(0, 60)
      });
    }
  });
  return { over, vw, docW, bad: bad.slice(0, 8) };
}
"""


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


def make_user(email: str, name: str, role: str, org_id: str = "") -> str:
    user = api("/auth/v1/admin/users", "POST", {
        "email": email, "password": PASSWORD, "email_confirm": True,
        "user_metadata": {"full_name": name, "locale": "mk"},
    })
    uid = user.get("id")
    api("/rest/v1/profiles", "POST", {
        "id": uid, "full_name": name, "email": email, "role": role,
        "locale": "mk", "organization_id": org_id or None,
    })
    return uid


def cleanup(ids: list[str]) -> None:
    for uid in ids:
        try:
            api(f"/rest/v1/profiles?id=eq.{uid}", "DELETE")
        except Exception:
            pass
        try:
            api(f"/rest/v1/lesson_progress?user_id=eq.{uid}", "DELETE")
        except Exception:
            pass
        try:
            api(f"/auth/v1/admin/users/{uid}", "DELETE")
        except Exception:
            pass


def main() -> None:
    from playwright.sync_api import sync_playwright

    stamp = str(int(__import__("time").time()))
    org = api("/rest/v1/organizations", "POST", {
        "name": f"MobTest-{stamp}", "slug": f"mobtest-{stamp}", "country": "MK", "seats_total": 10,
    })
    org_id = org.get("id")
    admin_id = make_user(f"mob-admin-{stamp}@sirota.test", "Mob Admin", "platform_admin")
    org_id_user = make_user(f"mob-org-{stamp}@sirota.test", "Mob Org", "org_admin", org_id)
    learner_id = make_user(f"mob-learn-{stamp}@sirota.test", "Mob Learner", "learner")
    # pak progres për learner-in
    lessons = api("/rest/v1/lessons?select=id&limit=6")
    for lesson in lessons if isinstance(lessons, list) else []:
        api("/rest/v1/lesson_progress", "POST", {
            "user_id": learner_id, "lesson_id": lesson["id"],
            "completed_at": "2026-12-08T10:00:00+00:00", "score": 90,
        })

    problems = 0
    try:
        with sync_playwright() as pw:
            browser = pw.chromium.launch()
            for role, (email, pages) in {
                "admin": (f"mob-admin-{stamp}@sirota.test", [
                    "/admin", "/admin/courses", "/admin/users", "/admin/organizations",
                    "/admin/exams", "/admin/messages", "/admin/certificates",
                    "/admin/password-resets", "/admin/audit", "/admin/translations",
                ]),
                "org": (f"mob-org-{stamp}@sirota.test", [
                    "/org/dashboard", "/org/team", "/org/seats",
                ]),
                "learner": (f"mob-learn-{stamp}@sirota.test", [
                    "/app/", "/app/certificates", "/course/cyber-hygiene",
                ]),
            }.items():
                context = browser.new_context(
                    viewport={"width": 390, "height": 844}, locale="mk-MK",
                    is_mobile=True, has_touch=True,
                )
                context.add_cookies([{"name": "sirota_lang", "value": "mk", "url": BASE}])
                page = context.new_page()
                page.goto(BASE + "/login", wait_until="domcontentloaded")
                page.fill("input[name='email']", email)
                page.fill("input[name='password']", PASSWORD)
                page.click("button[type='submit']")
                page.wait_for_load_state("domcontentloaded")
                for path in pages:
                    try:
                        page.goto(BASE + path, wait_until="domcontentloaded", timeout=20000)
                        page.wait_for_timeout(350)
                        data = page.evaluate(JS)
                    except Exception as exc:
                        print(f"[{role}] {path:26s} ERR {str(exc)[:70]}")
                        continue
                    if data["over"] > 2:
                        problems += 1
                        print(f"[{role}] {path:26s} OVERFLOW +{data['over']}px")
                        for bad in data["bad"]:
                            print(f"      - <{bad['tag']} class=\"{bad['cls']}\"> right={bad['right']} :: {bad['text']}")
                    else:
                        print(f"[{role}] {path:26s} OK")
                context.close()
            browser.close()
    finally:
        cleanup([admin_id, org_id_user, learner_id])
        try:
            api(f"/rest/v1/organizations?id=eq.{org_id}", "DELETE")
        except Exception:
            pass
    print(f"\nfaqe me overflow: {problems}")


if __name__ == "__main__":
    main()
