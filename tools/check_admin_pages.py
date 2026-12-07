"""Kontroll live: faqet e adminit (sidomos /admin/audit) + regjistrimi i një veprimi.

Krijon një përdorues test me rol platform_admin, hyn, kontrollon faqet, pastron.
"""
from __future__ import annotations

import json
import os
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
sys.path.insert(0, str(ROOT))

BASE = sys.argv[1] if len(sys.argv) > 1 else "https://sirota.vercel.app"

env = {}
for raw in (ROOT / ".env").read_text(encoding="utf-8", errors="replace").splitlines():
    line = raw.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
URL = env["SUPABASE_URL"]
KEY = env["SUPABASE_SERVICE_KEY"]

EMAIL = f"admin-check-{int(time.time())}@sirota.test"
PASSWORD = "Test1234!Sirota"


def api(path: str, method: str = "GET", body=None):
    req = urllib.request.Request(
        f"{URL}{path}",
        data=json.dumps(body).encode() if body is not None else None,
        headers={
            "apikey": KEY,
            "Authorization": f"Bearer {KEY}",
            "Content-Type": "application/json",
        },
        method=method,
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        raw = r.read().decode()
    return json.loads(raw) if raw else {}


def make_client():
    jar = urllib.request.HTTPCookieProcessor()
    return urllib.request.build_opener(jar)


def get(opener, path: str) -> tuple[int, str]:
    req = urllib.request.Request(BASE + path, headers={"User-Agent": "admin-check/1.0"})
    try:
        with opener.open(req, timeout=60) as r:
            return r.status, r.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read().decode("utf-8", "replace")


def post(opener, path: str, data: dict) -> tuple[int, str]:
    payload = urllib.parse.urlencode(data).encode()
    req = urllib.request.Request(BASE + path, data=payload,
                                 headers={"User-Agent": "admin-check/1.0"})
    try:
        with opener.open(req, timeout=60) as r:
            return r.status, r.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read().decode("utf-8", "replace")


def main() -> None:
    user = api("/auth/v1/admin/users", "POST", {
        "email": EMAIL, "password": PASSWORD, "email_confirm": True,
        "user_metadata": {"full_name": "Admin Check", "locale": "sq"},
    })
    uid = user.get("id")
    print("përdorues test:", uid)
    # profili (trigger-i e krijon vetëm për rolin e para; roli admin duhet vendosur)
    api("/rest/v1/profiles", "POST", {
        "id": uid, "full_name": "Admin Check", "email": EMAIL,
        "role": "platform_admin", "locale": "sq",
    })
    api(f"/rest/v1/profiles?id=eq.{uid}", "PATCH", {"role": "platform_admin"})

    opener = make_client()
    status, html = get(opener, "/login")
    import re
    match = re.search(r'name="csrf-token" content="([^"]+)"', html)
    token = match.group(1) if match else ""
    status, _ = post(opener, "/login", {"_csrf": token, "email": EMAIL,
                                       "password": PASSWORD, "next": "/admin"})
    print("login ->", status)

    for path in ("/admin", "/admin/audit", "/admin/certificates", "/admin/users",
                 "/admin/organizations", "/admin/exams", "/admin/messages",
                 "/admin/password-resets"):
        status, html = get(opener, path)
        bad = [marker for marker in ("Internal Server Error", "Traceback", "TemplateNotFound")
               if marker in html]
        print(f"{path:28s} -> {status} {'OK' if status == 200 and not bad else 'PROBLEM ' + str(bad)}")

    # një veprim i adminit → duhet të shfaqet në audit
    status, _ = post(opener, f"/admin/users/{uid}/activate", {"_csrf": token})
    status, html = get(opener, "/admin/audit")
    print("audit ka 'user.activate':", "user.activate" in html)
    print("audit ka 'Zinxhiri i hash-eve OK':", "Zinxhiri i hash-eve OK" in html)

    # pastrimi
    api(f"/rest/v1/profiles?id=eq.{uid}", "DELETE")
    api(f"/auth/v1/admin/users/{uid}", "DELETE")
    print("pastruar:", uid)


if __name__ == "__main__":
    main()
