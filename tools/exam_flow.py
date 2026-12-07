"""Flow i përbashkët E2E: provim → verifikim nga admini → certifikatë.

Përdoret nga tools/e2e_exam.py dhe tools/e2e_live.py.

Krijon një përdorues admin test (rol platform_admin), e mëson provimin,
ia jep përgjigjet e sakta (nga DB-ja me service key) dhe e aprovojë provimin.
Certifikata lëshohet vetëm pas aprovimit të adminit.
"""
from __future__ import annotations

import http.cookiejar
import json
import os
import re
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PROJECT_REF = os.environ.get("SUPABASE_PROJECT_REF", "ezwpdzhqsfwfdkoonvlo")


def _env() -> dict:
    out = {}
    path = ROOT / ".env"
    if path.exists():
        for line in path.read_text(encoding="utf-8").splitlines():
            line = line.strip()
            if "=" in line and not line.startswith("#"):
                k, v = line.split("=", 1)
                out[k.strip()] = v.strip().strip('"').strip("'")
    return out


ENV = _env()
SUPABASE_URL = ENV.get("SUPABASE_URL", "")
SERVICE_KEY = ENV.get("SUPABASE_SERVICE_KEY", "")


def pat() -> str:
    token = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
    if token:
        return token
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        return path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
    return ""


def management(sql: str):
    req = urllib.request.Request(
        f"https://api.supabase.com/v1/projects/{PROJECT_REF}/database/query",
        data=json.dumps({"query": sql}).encode(),
        headers={"Authorization": "Bearer " + pat(), "Content-Type": "application/json"},
        method="POST",
    )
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
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.loads(r.read().decode())["id"]


def make_client():
    jar = http.cookiejar.CookieJar()
    opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))
    return jar, opener


def get(base: str, opener, path: str) -> str:
    req = urllib.request.Request(base + path, headers={"User-Agent": "e2e-exam/1.0"})
    with opener.open(req, timeout=60) as r:
        return r.read().decode("utf-8", "replace")


_CSRF: dict = {}


def csrf_token(base: str, opener) -> str:
    """Tokeni CSRF nga <meta name="csrf-token"> (base.html e ka ne çdo faqe).

   缓存 per SESION (per opener), jo per base URL — çdo browser/sesion ka
    tokenin e vet (psh përdoruesi i provimit dhe admini).
    """
    key = id(opener)
    if key not in _CSRF:
        try:
            html = get(base, opener, "/")
        except Exception:  # noqa: BLE001
            html = ""
        match = re.search(r'name="csrf-token" content="([^"]+)"', html)
        _CSRF[key] = match.group(1) if match else ""
    return _CSRF[key]


def post(base: str, opener, path: str, data: dict) -> str:
    payload_data = dict(data)
    payload_data.setdefault("_csrf", csrf_token(base, opener))
    payload = urllib.parse.urlencode(payload_data, doseq=True).encode()
    req = urllib.request.Request(base + path, data=payload,
                                 headers={"User-Agent": "e2e-exam/1.0"})
    try:
        with opener.open(req, timeout=60) as r:
            return r.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as exc:
        if exc.code in (301, 302, 303, 307, 308):
            return ""
        print(f"   POST {path} -> HTTP {exc.code}")
        return ""
    except Exception as exc:  # noqa: BLE001
        print(f"   POST {path} -> {type(exc).__name__}: {str(exc)[:120]}")
        return ""


def course_id_by_slug(slug: str) -> str:
    rows = management(f"select id from public.courses where slug='{slug}'")
    return rows[0]["id"] if rows else ""


def run_exam_and_approve(base: str, slug: str, email: str, password: str,
                          user_id: str, opener=None, admin_email: str | None = None,
                          verbose: bool = True) -> dict:
    """Kryen provimin dhe kthen rezultatin.

    Vendim produkti (05.12.2026): certifikata lëshohet VETËM pas provimit —
    pa miratim të administratorit. Pra pas submit-et kontrollohet që
    certifikata të jetë krijuar automatikisht; hapi i adminit bëhet vetëm
    si verifikim shtesë (i idëntik).

    Kthen: {"attempt_id", "status", "score", "certificate", "problems"}
    """
    result = {"attempt_id": None, "status": None, "score": None,
              "certificate": None, "problems": []}
    if opener is None:
        _, opener = make_client()

    course_id = course_id_by_slug(slug)
    if not course_id:
        result["problems"].append(f"kursi '{slug}' nuk u gjet në DB")
        return result

    # 1) fillo provimin
    post(base, opener, f"/exam/{slug}/start", {})
    attempts = management(
        f"select id, status, time_limit_min, expires_at from public.exam_attempts "
        f"where user_id='{user_id}' and course_id='{course_id}' "
        f"order by created_at desc limit 1"
    )
    if not attempts:
        result["problems"].append("përpjekja e provimit nuk u krijua")
        return result
    attempt = attempts[0]
    result["attempt_id"] = attempt["id"]
    if verbose:
        print(f"   provimi: {attempt['id']} · {attempt['time_limit_min']} min · {attempt['status']}")

    # 2) përgjigju me çelësin e saktë (vetëm serveri e sheh)
    #
    # Mësim (07.12.2026): serveri i PËRZIER pyetjet (shuffle me session), ndaj
    # nuk mund të përdorim "pyetja N = pyetja N e DB-së". Zgjidhja: lexojmë
    # faqen e çdo pyetjeje, nxjerrim id-të e opsioneve që shfaqen aty dhe i
    # krahasonim me DB-në (opsionet e sakta njihen nga is_correct).
    options = management(
        "select o.id as oid, o.question_id as qid, o.is_correct as ok "
        "from public.exam_options o "
        "join public.exam_questions q on q.id = o.question_id "
        f"where q.course_id='{course_id}'"
    )
    correct_oids = {row["oid"] for row in options if row.get("ok")}
    oid_to_qid = {row["oid"]: row["qid"] for row in options}
    questions = supabase("exam_questions",
                         query=f"select=id&course_id=eq.{course_id}&order=sort_order")
    total = len(questions)
    answered = 0
    for index in range(1, total + 1):
        page = get(base, opener, f"/exam/{slug}/a/{attempt['id']}/q/{index}")
        page_ids = re.findall(r'name="choice"\s+value="([0-9a-f-]{36})"', page)
        if not page_ids:
            continue
        qid = oid_to_qid.get(page_ids[0])
        chosen = [oid for oid in page_ids if oid in correct_oids and oid_to_qid.get(oid) == qid]
        post(base, opener, f"/exam/{slug}/a/{attempt['id']}/q/{index}", {"choice": chosen})
        answered += 1
    if verbose:
        print(f"   u përgjigjën {answered}/{total} pyetje (renditja e përzier u ndoq nga faqja)")
    post(base, opener, f"/exam/{slug}/a/{attempt['id']}/submit", {})

    state = management(
        f"select status, score, correct_answers, total_questions from public.exam_attempts "
        f"where id='{attempt['id']}'"
    )
    result["status"] = state[0]["status"] if state else None
    result["score"] = state[0]["score"] if state else None
    if verbose:
        print(f"   rezultati: {state}")
    if not state or state[0].get("status") != "passed":
        result["problems"].append(f"provimi nuk u kalua: {state}")

    # 2b) Certifikata lëshohet AUTOMATIKISHT pas provimit (pa miratim admini)
    auto_certs = management(
        f"select code, verify_slug, status, score from public.certificates where user_id='{user_id}'"
    )
    if auto_certs:
        result["certificate"] = auto_certs[0]
        if verbose:
            print(f"   certifikata (automatike): {auto_certs[0]['code']}")
    else:
        result["problems"].append("certifikata nuk u lëshua automatikisht pas provimit")

    # 3) admini e konfirmon (opsional — verifikon që paneli funksionon)
    stamp = int(time.time())
    admin_email = admin_email or f"admin-{stamp}@sirota.test"
    admin_id = create_user(admin_email, password, "Admin Test")
    management(
        f"insert into public.profiles (id, full_name, email, role, locale) "
        f"values ('{admin_id}', 'Admin Test', '{admin_email}', 'learner', 'sq') "
        f"on conflict (id) do update set full_name = excluded.full_name;"
    )
    # Roli platform_admin: trigger-i e lejon vetëm nga service_role (PostgREST me service key)
    supabase("profiles", method="PATCH", body={"role": "platform_admin"},
             query=f"id=eq.{admin_id}")
    _, admin = make_client()
    post(base, admin, "/login", {"email": admin_email, "password": password, "next": "/admin/"})
    exams_page = get(base, admin, "/admin/exams")
    if verbose:
        print(f"   /admin/exams: {len(exams_page)} B")
    post(base, admin, f"/admin/exams/{attempt['id']}/review",
         {"action": "approve", "note": "E2E test"})

    approved = management(
        f"select status, certificate_id from public.exam_attempts where id='{attempt['id']}'"
    )
    if verbose:
        print(f"   pas aprovimit: {approved}")
    if not approved or approved[0].get("status") != "approved":
        result["problems"].append(f"admini nuk e aprovoi: {approved}")

    certs = management(
        f"select code, verify_slug, status, score from public.certificates where user_id='{user_id}'"
    )
    if certs:
        result["certificate"] = certs[0]
        if verbose:
            print(f"   certifikata: {certs[0]['code']}")
    else:
        result["problems"].append("nuk u lëshua certifikata")
    return result