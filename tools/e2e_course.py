"""E2E për një kurse (jo cyber-hygiene): mësim → kuize → provim → verifikim admini → certifikatë.

    python tools/e2e_course.py <slug> [https://sirota.vercel.app]

Përdor përgjigjet e kuizeve nga DB-ja (quiz_options.is_correct), jo nga demo-data.
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from tools.exam_flow import (  # noqa: E402
    SERVICE_KEY,
    SUPABASE_URL,
    create_user,
    get,
    management,
    make_client,
    post,
)

SLUG = sys.argv[1] if len(sys.argv) > 1 else "phishing-social-engineering"
BASE = sys.argv[2] if len(sys.argv) > 2 else "http://127.0.0.1:5125"


def main() -> int:
    stamp = int(time.time())
    email = f"course-{stamp}@sirota.test"
    password = "Test1234!Sirota"
    user_id = create_user(email, password, "Course Test")
    print(f"1) përdoruesi: {email}")

    management(
        f"insert into public.profiles (id, full_name, email, role, locale) "
        f"values ('{user_id}', 'Course Test', '{email}', 'learner', 'sq') "
        f"on conflict (id) do update set full_name = excluded.full_name;"
    )
    print("2) profili OK")

    course = management(f"select id, slug from public.courses where slug='{SLUG}'")
    if not course:
        print(f"PROBLEM: kursi '{SLUG}' nuk ekziston")
        return 1
    course_id = course[0]["id"]

    _, opener = make_client()
    post(BASE, opener, "/login", {"email": email, "password": password, "next": "/app/"})
    html = get(BASE, opener, f"/app/course/{SLUG}")
    import re

    slugs = sorted(set(re.findall(r"/app/lesson/([a-z0-9\-]+)", html)))
    print(f"3) leksionet në faqe: {len(slugs)}")
    if not slugs:
        print("PROBLEM: faqja e kursit nuk rendizua leksionet")
        return 1

    # përgjigjet e kuizeve nga DB-ja
    quiz_rows = management(
        "select q.id as qid, q.lesson_id as lid, o.id as oid, o.is_correct as ok, "
        "l.slug as lesson "
        "from public.quiz_questions q "
        "join public.lessons l on l.id = q.lesson_id "
        "join public.quiz_options o on o.question_id = q.id "
        f"where l.module_id in (select id from public.modules where course_id='{course_id}') "
        "order by l.sort_order, q.sort_order, o.sort_order"
    )
    per_lesson: dict[str, list] = {}
    for row in quiz_rows:
        per_lesson.setdefault(row["lesson"], []).append(row)

    passed, failed = 0, []
    for lesson_slug in slugs:
        post(BASE, opener, f"/app/lesson/{lesson_slug}/complete", {})
        rows = per_lesson.get(lesson_slug, [])
        answers: dict[str, list[str]] = {}
        current_qid = None
        index = 0
        for row in rows:
            if row["qid"] != current_qid:
                current_qid = row["qid"]
                index += 1
            if row["ok"]:
                answers.setdefault(f"q{index - 1}", []).append(str(row["oid"]))
        # opsionet në UI janë pozicione (0-based), jo id: rillogarit nga renditja
        pos_answers = _positions(per_lesson.get(lesson_slug, []))
        result = post(BASE, opener, f"/app/lesson/{lesson_slug}/quiz", pos_answers)
        ok = ("100" in result) or ("të lumtë" in result.lower()) or ("Passed" in result)
        if ok:
            passed += 1
        else:
            failed.append(lesson_slug)
    print(f"4) kuize: {passed}/{len(slugs)}" + (f" dështojnë: {failed}" if failed else ""))

    done = management(
        f"select count(*) as n from public.lesson_progress where user_id='{user_id}' "
        f"and completed_at is not null"
    )
    print(f"5) progresi në DB: {done}")

    from tools.exam_flow import run_exam_and_approve

    flow = run_exam_and_approve(BASE, SLUG, email, password, user_id, opener)
    print(f"6) provimi: {flow['status']} · score: {flow['score']} · "
          f"certifikata: {(flow.get('certificate') or {}).get('code')}")

    cert_html = get(BASE, opener, "/app/certificates")
    has_code = "SIROTA-" in cert_html
    print(f"7) faqja e certifikatave: {'OK' if has_code else 'PROBLEM'}")

    problems = list(flow.get("problems") or [])
    if failed:
        problems.append(f"kuize të dështuara: {failed}")
    if not has_code:
        problems.append("certifikata nuk shfaqet te përdoruesi")
    print("\nPROBLEME:", problems if problems else "asnjë")
    print(f"USER_ID={user_id}  EMAIL={email}")
    return 1 if problems else 0


def _positions(rows: list[dict]) -> dict[str, list[str]]:
    """{q0: [pozicionet e opsioneve të sakta], ...} sipas renditjes së DB-së."""
    answers: dict[str, list[str]] = {}
    current_qid = None
    index = -1
    position = 0
    for row in rows:
        if row["qid"] != current_qid:
            current_qid = row["qid"]
            index += 1
            position = 0
        if row["ok"]:
            answers.setdefault(f"q{index}", []).append(str(position))
        position += 1
    return answers


if __name__ == "__main__":
    raise SystemExit(main())
