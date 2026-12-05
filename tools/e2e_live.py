"""E2E i plote mbi site-in live (me DB-në reale):
regjistrim (admin API, email i konfirmuar) -> login -> 15 leksione -> kuize ->
certifikatë PDF -> verifikim publik.

python tools/e2e_live.py [https://sirota.vercel.app]
"""
from __future__ import annotations

import http.cookiejar
import json
import os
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


def _pat() -> str:
    """PAT-i: env var ose ~/.supabase/access-token (si e ruan CLI-ja)."""
    tok = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
    if tok:
        return tok
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        return path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
    return ""


PAT = _pat()
PROJECT_REF = os.environ.get("SUPABASE_PROJECT_REF", "ezwpdzhqsfwfdkoonvlo")

env = {}
for line in (ROOT / ".env").read_text(encoding="utf-8").splitlines():
    line = line.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")

SUPABASE_URL = env["SUPABASE_URL"]
SERVICE_KEY = env["SUPABASE_SERVICE_KEY"]


def management(sql: str):
    req = urllib.request.Request(
        f"https://api.supabase.com/v1/projects/{PROJECT_REF}/database/query",
        data=json.dumps({"query": sql}).encode(),
        headers={"Authorization": f"Bearer {PAT}", "Content-Type": "application/json"},
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=90) as r:
        return json.loads(r.read().decode())


jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))


def get(path: str) -> str:
    req = urllib.request.Request(BASE + path, headers={"User-Agent": "e2e/1.0"})
    with opener.open(req, timeout=60) as r:
        return r.read().decode("utf-8", "replace")


_CSRF: dict = {}


def csrf_token() -> str:
    """Tokeni CSRF nga <meta name="csrf-token"> (base.html e ka ne çdo faqe)."""
    if "token" not in _CSRF:
        try:
            html = get("/")
        except Exception:  # noqa: BLE001
            html = ""
        match = re.search(r'name="csrf-token" content="([^"]+)"', html)
        _CSRF["token"] = match.group(1) if match else ""
    return _CSRF["token"]


def post(path: str, data: dict) -> str:
    payload_data = dict(data)
    payload_data.setdefault("_csrf", csrf_token())
    payload = urllib.parse.urlencode(payload_data, doseq=True).encode()
    req = urllib.request.Request(BASE + path, data=payload,
                                 headers={"User-Agent": "e2e/1.0"})
    with opener.open(req, timeout=60) as r:
        return r.read().decode("utf-8", "replace")


def post_bytes(path: str) -> bytes:
    req = urllib.request.Request(BASE + path, headers={"User-Agent": "e2e/1.0"})
    with opener.open(req, timeout=90) as r:
        return r.read()


# ---------------------------------------------------------------- 1) user
email = f"e2e-{int(time.time())}@sirota.test"
password = "Test1234!Sirota"
req = urllib.request.Request(
    f"{SUPABASE_URL}/auth/v1/admin/users",
    data=json.dumps({
        "email": email, "password": password, "email_confirm": True,
        "user_metadata": {"full_name": "E2E Test", "locale": "sq"},
    }).encode(),
    headers={"apikey": SERVICE_KEY, "Authorization": f"Bearer {SERVICE_KEY}",
             "Content-Type": "application/json"},
    method="POST",
)
try:
    with urllib.request.urlopen(req, timeout=60) as r:
        user = json.loads(r.read().decode())
    user_id = user.get("id")
    print(f"1) user i krijuar: {email} id={user_id}")
except urllib.error.HTTPError as e:
    print("1) dështoj krijimin e user-it:", e.code, e.read().decode()[:300])
    raise SystemExit(1)

print("2) profili:", management(
    f"insert into public.profiles (id, full_name, email, role, locale) "
    f"values ('{user_id}', 'E2E Test', '{email}', 'learner', 'sq') "
    f"on conflict (id) do update set full_name = excluded.full_name;"))

# ---------------------------------------------------------------- 3) login
post("/login", {"email": email, "password": password, "next": "/app/"})
dash = get("/app/")
print("3) login OK, dashboard:", "OK" if "E2E Test" in dash or "app/" in dash else "?")

# ---------------------------------------------------------------- 4-5) mesim
from services.demo_content import DEMO_LESSONS  # noqa: E402

by_slug = {item["slug"]: item for item in DEMO_LESSONS}
course_html = get("/app/course/cyber-hygiene")
slugs = sorted(set(re.findall(r"/app/lesson/([a-z0-9\-]+)", course_html)))
print(f"4) leksionet ne faqen e kursit: {len(slugs)}")

passed, failed = 0, []
for slug in slugs:
    post(f"/app/lesson/{slug}/complete", {})
    lesson = by_slug.get(slug)
    quiz = (lesson or {}).get("quiz") or []
    answers = {}
    for i, q in enumerate(quiz):
        correct = [str(idx) for idx, opt in enumerate(q.get("options") or []) if opt.get("correct")]
        for c in correct:
            answers.setdefault(f"q{i}", []).append(c)
    result = post(f"/app/lesson/{slug}/quiz", answers)
    ok = ("100" in result) or ("të lumtë" in result.lower()) or ("Passed" in result)
    if ok:
        passed += 1
    else:
        failed.append(slug)
print(f"5) kuize te kaluara: {passed}/{len(slugs)}" + (f"  dështojnë: {failed}" if failed else ""))

# ---------------------------------------------------------------- 6-8) certifikatë
# Nëse kursi ka provim, certifikata lëshohet vetëm pas verifikimit nga admini.
has_exam = False
try:
    rows = management(
        "select count(*) as n from exam_questions q "
        "join courses c on c.id = q.course_id where c.slug = 'cyber-hygiene'"
    )
    has_exam = bool(rows and rows[0].get("n"))
except Exception as exc:  # noqa: BLE001
    print("   kontrolli i provimit dështoi:", exc)

if has_exam:
    from tools.exam_flow import run_exam_and_approve

    flow = run_exam_and_approve(BASE, "cyber-hygiene", email, password, user_id, opener)
    print(f"6) provimi: {flow['status']} · score: {flow['score']} · "
          f"certifikata: {(flow.get('certificate') or {}).get('code')}")
    problems = list(flow.get("problems") or [])
else:
    problems = []

cert_html = get("/app/certificates")
code = re.search(r"SIROTA-[A-Z0-9]{4}-[A-Z0-9]{4}", cert_html)
print("7) kodi i certifikatës:", code.group(0) if code else "NUK U GJET")

if code:
    pdf = post_bytes("/app/certificate/cyber-hygiene.pdf")
    out = ROOT / ".tmp" / "cert.pdf"
    out.parent.mkdir(exist_ok=True)
    out.write_bytes(pdf)
    print(f"8) PDF: {len(pdf)} B -> {out}")
    if not pdf.startswith(b"%PDF"):
        problems.append("PDF nuk fillon me %PDF")
    if b"DejaVuSans" not in pdf:
        problems.append("fonti DejaVuSans mungon ne PDF")
    verify = get(f"/verify/{code.group(0)}")
    valid = ("E2E Test" in verify) or ("valid" in verify.lower())
    print("9) verifikim publik:", "OK" if valid else "PROBLEM")
    if not valid:
        problems.append("verifikimi publik nuk e njeh certifikaten")
    if "demo" in verify.lower() and "E2E Test" not in verify:
        problems.append("verifikimi ka rene ne modalit demo")
else:
    problems.append("nuk u leshua certifikata")

print("\nPROBLEME:", problems if problems else "asnjë")
print(f"USER_ID={user_id}  EMAIL={email}")
raise SystemExit(1 if problems else 0)
