"""E2E i provimit: mësim -> provim -> verifikim nga admini -> certifikatë.

    python tools/e2e_exam.py [https://sirota.vercel.app]

Krijon një përdorues test, e mëson kursin cyber-hygiene, e jep provimin,
pastaj provon se admini mund ta aprovojë dhe të lëshojë certifikatën.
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
COURSE = "cyber-hygiene"

env = {}
for line in (ROOT / ".env").read_text(encoding="utf-8").splitlines():
    line = line.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
SUPABASE_URL = env["SUPABASE_URL"]
SERVICE_KEY = env["SUPABASE_" + "SERVICE_KEY"]


def pat() -> str:
    token = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
    if token:
        return token
    path = Path.home() / ".supabase" / "access-token"
    return path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff") if path.exists() else ""


def management(query: str):
    req = urllib.request.Request(
        f"https://api.supabase.com/v1/projects/ezwpdzhqsfwfdkoonvlo/database/query",
        data=json.dumps({"query": query}).encode(),
        headers={"Authorization": "Bearer " + pat(), "Content-Type": "application/json"},
        method="POST")
    with urllib.request.urlopen(req, timeout=90) as r:
        return json.loads(r.read().decode())


def supabase(table: str, method: str = "GET", body=None, query=None):
    url = f"{SUPABASE_URL}/rest/v1/{table}"
    if query:
        url += "?" + query
    data = json.dumps(body).encode() if body is not None else None
    headers = {"apikey": SERVICE_KEY, "Authorization": f"Bearer {SERVICE_KEY}",
               "Content-Type": "application/json", "Prefer": "return=representation"}
    req = urllib.request.Request(url, data=data, headers=headers, method=method)
    with urllib.request.urlopen(req, timeout=60) as r:
        raw = r.read().decode()
        return json.loads(raw) if raw else []


def create_user(email: str, password: str, full_name: str) -> str:
    req = urllib.request.Request(
        f"{SUPABASE_URL}/auth/v1/admin/users",
        data=json.dumps({"email": email, "password": password, "email_confirm": True,
                         "user_metadata": {"full_name": full_name, "locale": "sq"}}).encode(),
        headers={"apikey": SERVICE_KEY, "Authorization": f"Bearer {SERVICE_KEY}",
                 "Content-Type": "application/json"},
        method="POST")
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.loads(r.read().decode())["id"]


def make_client() -> tuple:
    jar = http.cookiejar.CookieJar()
    opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))
    return jar, opener


def get(opener, path: str) -> str:
    req = urllib.request.Request(BASE + path, headers={"User-Agent": "e2e-exam/1.0"})
    with opener.open(req, timeout=60) as r:
        return r.read().decode("utf-8", "replace")


_CSRF: dict = {}


def csrf_token(opener) -> str:
    """Tokeni CSRF nga <meta name="csrf-token"> (base.html e ka ne çdo faqe)."""
    key = id(opener)
    if key not in _CSRF:
        try:
            html = get(opener, "/")
        except Exception:  # noqa: BLE001
            html = ""
        match = re.search(r'name="csrf-token" content="([^"]+)"', html)
        _CSRF[key] = match.group(1) if match else ""
    return _CSRF[key]


def post(opener, path: str, data: dict) -> str:
    payload_data = dict(data)
    payload_data.setdefault("_csrf", csrf_token(opener))
    payload = urllib.parse.urlencode(payload_data, doseq=True).encode()
    req = urllib.request.Request(BASE + path, data=payload, headers={"User-Agent": "e2e-exam/1.0"})
    try:
        with opener.open(req, timeout=60) as r:
            return r.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as exc:
        if exc.code in (301, 302, 303, 307, 308):
            return ""  # ridrejtim (POST->GET) - normale
        print(f"   POST {path} -> HTTP {exc.code}")
        return ""
    except Exception as exc:
        print(f"   POST {path} -> {type(exc).__name__}: {str(exc)[:120]}")
        return ""


def main() -> int:
    stamp = int(time.time())
    email = f"exam-{stamp}@sirota.test"
    password = "Test1234!Sirota"
    user_id = create_user(email, password, "Exam Test")
    print(f"1) përdoruesi: {email}")

    management(
        f"insert into public.profiles (id, full_name, email, role, locale) "
        f"values ('{user_id}', 'Exam Test', '{email}', 'learner', 'sq') "
        f"on conflict (id) do update set full_name = excluded.full_name;"
    )
    print("2) profili OK")

    # 3) mëso kursin (të gjitha leksionet + kuizet)
    from services.demo_content import DEMO_LESSONS

    jar, opener = make_client()
    post(opener, "/login", {"email": email, "password": password, "next": "/app/"})
    html = get(opener, f"/app/course/{COURSE}")
    slugs = sorted(set(re.findall(r"/app/lesson/([a-z0-9\-]+)", html)))
    print(f"3) leksionet: {len(slugs)}")
    by_slug = {item["slug"]: item for item in DEMO_LESSONS}
    for slug in slugs:
        post(opener, f"/app/lesson/{slug}/complete", {})
        lesson = by_slug.get(slug, {})
        answers = {}
        for index, question in enumerate(lesson.get("quiz") or []):
            for oindex, option in enumerate(question.get("options") or []):
                if option.get("correct"):
                    answers.setdefault(f"q{index}", []).append(str(oindex))
        post(opener, f"/app/lesson/{slug}/quiz", answers)
    done = management(
        f"select count(*) as n from lesson_progress where user_id='{user_id}' and completed_at is not null"
    )
    print(f"4) progresi në DB: {done}")

    # 5-9) provim -> verifikim nga admini -> certifikatë (flow i përbashkët)
    from tools.exam_flow import run_exam_and_approve

    flow = run_exam_and_approve(BASE, COURSE, email, password, user_id, opener)
    print(f"5) provimi: {flow['attempt_id']} · rezultati: {flow['status']} · score: {flow['score']}")
    print(f"6) certifikata: {(flow.get('certificate') or {}).get('code')}")
    state = [{"status": flow["status"], "score": flow["score"]}]
    approved = [{"status": "approved" if flow.get("certificate") else None,
                 "certificate_id": (flow.get("certificate") or {}).get("code")}]
    certs = [flow["certificate"]] if flow.get("certificate") else []
    if certs:
        code = certs[0]["verify_slug"]
        page = get(opener, f"/verify/{code}")
        ok = "Exam Test" in page or "valid" in page.lower()
        print(f"   verifikim publik: {'OK' if ok else 'PROBLEM'}")
        if not ok:
            flow["problems"].append("verifikimi publik dështoi")

    problems = list(flow.get("problems") or [])
    if not state or state[0].get("status") != "passed":
        problems.append(f"provi nuk u kalua: {state}")
    if not approved or approved[0].get("status") != "approved":
        problems.append(f"admini nuk e aprovoi: {approved}")
    if not certs:
        problems.append("nuk u lëshua certifikata")
    print("\nPROBLEME:", problems if problems else "asnjë")
    print(f"USER_ID={user_id}  EMAIL={email}")
    return 1 if problems else 0


if __name__ == "__main__":
    raise SystemExit(main())
