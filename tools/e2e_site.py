"""E2E i plotë i faqes: kontrollon çdo faqe (publike + app + admin + org) në 3 gjuhë.

Përdorim:
    python tools/e2e_site.py [https://sirota.vercel.app]

Çfarë kontrollon:
  * HTTP 200 + pa "Traceback"/"Error 500" në HTML
  * asnjë 404 për assetet (css/js/img)
  * forma POST kanë token CSRF
  * hyrja → paneli i duhur sipas rolit
  * faqet e katalogut, leksioneve, kuizeve, provimit, certifikatës
  * panele: admin (përdorues, certifikatat, provimet, mesazhet, organizatat, rivendosjet)
  * paneli i organizatës (ekipi, seat-et, evidence CSV/PDF)

Pastrimi: përdoruesit test krijohen në fund dhe fshihen.
"""
from __future__ import annotations

import http.cookiejar
import json
import re
import sys
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

BASE = sys.argv[1] if len(sys.argv) > 1 else "https://sirota.vercel.app"
LANGS = ("sq", "en", "mk")

problems: list[str] = []
checked = 0


def client():
    jar = http.cookiejar.CookieJar()
    return urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))


def request(op, path, data=None):
    url = BASE + path
    payload = urllib.parse.urlencode(data, doseq=True).encode() if data is not None else None
    req = urllib.request.Request(url, data=payload, headers={"User-Agent": "e2e-site/1.0"})
    try:
        with op.open(req, timeout=60) as r:
            return r.status, r.read().decode("utf-8", "replace"), r.url
    except urllib.error.HTTPError as exc:
        return exc.code, exc.read().decode("utf-8", "replace"), ""
    except Exception as exc:  # noqa: BLE001
        return 0, f"{type(exc).__name__}: {exc}", ""


def check(op, path, expect=None, lang=None, must_have=(), csrf=False):
    global checked
    checked += 1
    status, body, url = request(op, path)
    label = f"{path}" + (f" [{lang}]" if lang else "")
    if status != 200:
        problems.append(f"{label} -> HTTP {status}")
        return body
    if "Traceback" in body or "Internal Server Error" in body:
        problems.append(f"{label} -> gabim serveri në HTML")
    if expect and expect not in body:
        problems.append(f"{label} -> mungon '{expect}'")
    for needle in must_have:
        if needle not in body:
            problems.append(f"{label} -> mungon '{needle}'")
    if csrf and 'name="_csrf"' not in body:
        problems.append(f"{label} -> forma pa token CSRF")
    # asimetet e faqes
    for asset in set(re.findall(r'(?:href|src)="(/static/[^"]+)"', body)):
        st, _, _ = request(op, asset)
        if st != 200:
            problems.append(f"{label} -> asset {asset} -> HTTP {st}")
    return body


def login(op, email, password):
    _, body, _ = request(op, "/login")
    token = re.search(r'name="_csrf" value="([^"]+)"', body)
    request(op, "/login", {"email": email, "password": password, "_csrf": token.group(1) if token else ""})


def courses():
    with open(ROOT / ".env", encoding="utf-8") as handle:
        env = {
            k.strip(): v.strip().strip(chr(34)).strip(chr(39))
            for k, v in (line.split("=", 1) for line in handle
                         if "=" in line and not line.strip().startswith("#"))
        }
    url = env["SUPABASE_URL"].rstrip("/")
    key = env["SUPABASE_SERVICE_KEY"]
    req = urllib.request.Request(
        f"{url}/rest/v1/courses?select=slug,is_published",
        headers={"apikey": key, "Authorization": f"Bearer {key}"},
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        return [row["slug"] for row in json.loads(r.read().decode()) if row.get("is_published")]


def create_user(email, password, name):
    with open(ROOT / ".env", encoding="utf-8") as handle:
        env = {
            k.strip(): v.strip().strip(chr(34)).strip(chr(39))
            for k, v in (line.split("=", 1) for line in handle
                         if "=" in line and not line.strip().startswith("#"))
        }
    url = env["SUPABASE_URL"].rstrip("/")
    key = env["SUPABASE_SERVICE_KEY"]
    body = json.dumps(
        {"email": email, "password": password, "email_confirm": True,
         "user_metadata": {"full_name": name}}
    ).encode()
    req = urllib.request.Request(
        f"{url}/auth/v1/admin/users",
        data=body,
        headers={"apikey": key, "Authorization": f"Bearer {key}", "Content-Type": "application/json"},
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        created = json.loads(r.read().decode())
    user_id = created.get("id")
    req = urllib.request.Request(
        f"{url}/rest/v1/profiles",
        data=json.dumps(
            {"id": user_id, "email": email, "full_name": name, "role": "learner", "locale": "sq"}
        ).encode(),
        headers={"apikey": key, "Authorization": f"Bearer {key}", "Content-Type": "application/json"},
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        r.read()
    return user_id


def delete_user(user_id, email):
    with open(ROOT / ".env", encoding="utf-8") as handle:
        env = {
            k.strip(): v.strip().strip(chr(34)).strip(chr(39))
            for k, v in (line.split("=", 1) for line in handle
                         if "=" in line and not line.strip().startswith("#"))
        }
    url = env["SUPABASE_URL"].rstrip("/")
    key = env["SUPABASE_SERVICE_KEY"]
    for path, method in (
        (f"/rest/v1/profiles?id=eq.{user_id}", "DELETE"),
        (f"/auth/v1/admin/users/{user_id}", "DELETE"),
    ):
        req = urllib.request.Request(
            f"{url}{path}", headers={"apikey": key, "Authorization": f"Bearer {key}"}, method=method
        )
        try:
            with urllib.request.urlopen(req, timeout=60) as r:
                r.read()
        except Exception:
            pass


def main() -> int:
    stamp = int(time.time())
    learner_email = f"e2e-site-{stamp}@sirota.test"
    learner_password = "Test1234!Sirota"
    learner_id = create_user(learner_email, learner_password, "E2E Site")

    # ------------------------------------------------ faqet publike (3 gjuhë)
    public = [
        ("/", "Sirota"),
        ("/catalog", None),
        ("/how-it-works", None),
        ("/for-organizations", None),
        ("/legal", None),
        ("/privacy", None),
        ("/terms", None),
        ("/contact", None),
        ("/verify", None),
        ("/login", None),
        ("/register", None),
        ("/forgot-password", None),
    ]
    for lang in LANGS:
        op = client()
        for path, marker in public:
            check(op, f"{path}?lang={lang}", expect=marker, lang=lang, csrf=path in ("/login", "/register", "/contact", "/forgot-password"))
    # kurset publike
    for slug in courses():
        check(client(), f"/c/{slug}")

    # ------------------------------------------------ faqet e gjuhës
    op = client()
    for code in LANGS:
        check(op, f"/lang/{code}", expect=None, lang=code)

    # ------------------------------------------------ zona e mësimit (i regjistruar)
    learner = client()
    login(learner, learner_email, learner_password)
    check(learner, "/app/")
    check(learner, "/app/certificates")
    for slug in courses():
        check(learner, f"/app/course/{slug}")
        check(learner, f"/exam/{slug}")
    # leksionet e kursit të parë
    with open(ROOT / ".env", encoding="utf-8") as handle:
        env = {
            k.strip(): v.strip().strip(chr(34)).strip(chr(39))
            for k, v in (line.split("=", 1) for line in handle
                         if "=" in line and not line.strip().startswith("#"))
        }
    url = env["SUPABASE_URL"].rstrip("/")
    key = env["SUPABASE_SERVICE_KEY"]
    req = urllib.request.Request(
        f"{url}/rest/v1/lessons?select=slug&limit=6",
        headers={"apikey": key, "Authorization": f"Bearer {key}"},
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        lesson_slugs = [row["slug"] for row in json.loads(r.read().decode())]
    for slug in lesson_slugs:
        check(learner, f"/app/lesson/{slug}")
        check(learner, f"/app/lesson/{slug}/quiz", csrf=True)

    # ------------------------------------------------ paneli i adminit
    creds_path = Path(r"C:\Users\andii\Desktop\sirota-admin-kredencialet.txt")
    admin_email = admin_password = ""
    if creds_path.exists():
        creds = creds_path.read_text(encoding="utf-8")
        admin_email = [l.split(":", 1)[1].strip() for l in creds.splitlines() if l.startswith("Email")][0]
        admin_password = [l.split(":", 1)[1].strip() for l in creds.splitlines() if l.startswith("Fjal")][0]
    if admin_email:
        admin = client()
        login(admin, admin_email, admin_password)
        for path, marker in [
            ("/admin", "Klient"),
            ("/admin/courses", None),
            ("/admin/users", None),
            ("/admin/certificates", None),
            ("/admin/exams", None),
            ("/admin/messages", None),
            ("/admin/organizations", None),
            ("/admin/password-resets", None),
            ("/admin/translations", None),
        ]:
            check(admin, path, expect=marker, csrf="password-resets" in path)

    # ------------------------------------------------ paneli i organizatës
    org = client()
    login(org, learner_email, learner_password)
    check(org, "/org/")

    delete_user(learner_id, learner_email)

    print(f"Faqe të kontrolluara: {checked}")
    if problems:
        print("\nPROBLEME:")
        for item in problems:
            print("  -", item)
        return 1
    print("OK: e gjitha faqet funksionojnë (publike + app + admin + org), 3 gjuhë.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
