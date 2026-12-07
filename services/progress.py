"""Progresi i mësimit — në DB kur është konfiguruar, përndryshe në sesion (demo).

Modeli:
  lesson_progress(user_id, lesson_id)  → completed_at, score, attempts
  quiz_attempts(user_id, lesson_id)    → çdo përpjekje me përgjigjet
"""
from __future__ import annotations

from typing import Any, Optional

from flask import session

from services.supabase_client import as_list, get_service_client, get_user_client, is_configured


def demo_mode() -> bool:
    """Pa Supabase (ose pa përdorues të loguar) → progresi shkruhet në sesion."""
    return not is_configured()


def _session_progress() -> dict:
    """Progresi brenda sesionit (modaliteti demo).

    KUJDES: `session.setdefault()` nuk e shënon sesionin si të ndryshuar
    (dict.setdefault nuk kalon nëpër __setitem__), ndaj Flask nuk e ruhte
    cookie-në. Prandaj rishkruajmë çdo herë sesionin me `session["progress"] = data`.
    """
    data = session.get("progress")
    if not isinstance(data, dict):
        data = {}
        session["progress"] = data
    return data


def _save_progress(data: dict) -> None:
    """Shënon sesionin si të ndryshuar që të ruheet në cookie."""
    session["progress"] = data


def mark_lesson_complete(lesson_id: str, lesson_slug: str) -> None:
    """Shënon leksionin si të përfunduar."""
    if demo_mode():
        data = _session_progress()
        entry = data.get(lesson_slug) or {}
        entry["completed"] = True
        entry.setdefault("score", 0)
        data[lesson_slug] = entry
        _save_progress(data)
        return
    client = get_service_client()
    if not client:
        return
    from services.auth import current_user

    user = current_user()
    if not user:
        return
    try:
        client.table("lesson_progress").upsert(
            {
                "user_id": user["id"],
                "lesson_id": lesson_id,
                "completed_at": "now",
                "attempts": 1,
            },
            on_conflict="user_id,lesson_id",
        ).execute()
    except Exception:
        pass


def record_quiz_attempt(lesson_id: str, lesson_slug: str, score: int, passed: bool, answers: dict) -> None:
    """Ruaj përpjekjen e kuizit dhe përditëso progresin."""
    if demo_mode():
        data = _session_progress()
        entry = data.get(lesson_slug) or {}
        entry["score"] = max(int(entry.get("score") or 0), int(score))
        entry["attempts"] = int(entry.get("attempts") or 0) + 1
        if passed:
            entry["completed"] = True
        data[lesson_slug] = entry
        _save_progress(data)
        return
    client = get_service_client()
    if not client:
        return
    from services.auth import current_user

    user = current_user()
    if not user:
        return
    try:
        client.table("quiz_attempts").insert(
            {
                "user_id": user["id"],
                "lesson_id": lesson_id,
                "score": score,
                "passed": passed,
                "answers": answers,
            }
        ).execute()
        if passed:
            client.table("lesson_progress").upsert(
                {
                    "user_id": user["id"],
                    "lesson_id": lesson_id,
                    "completed_at": "now",
                    "score": score,
                    "attempts": 1,
                },
                on_conflict="user_id,lesson_id",
            ).execute()
    except Exception:
        pass


def get_progress_map() -> dict:
    """Karta progresi për leksionet (slug → {completed, score, attempts})."""
    if demo_mode():
        return _session_progress()
    client = get_user_client()
    if not client:
        return {}
    from services.auth import current_user

    user = current_user()
    if not user:
        return {}
    try:
        response = (
            client.table("lesson_progress")
            .select("lesson_id, completed_at, score, attempts, lessons(slug)")
            .eq("user_id", user["id"])
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return {}
    result = {}
    for row in rows:
        lessons = as_list(row.get("lessons"))
        slug = lessons[0].get("slug") if lessons else row.get("lesson_id")
        result[slug] = {
            "completed": bool(row.get("completed_at")),
            "score": row.get("score") or 0,
            "attempts": row.get("attempts") or 0,
        }
    return result


def course_percent(lessons: list[dict], progress: dict) -> int:
    """Përqindja e përfunduar për një kurs."""
    if not lessons:
        return 0
    done = sum(1 for item in lessons if (progress.get(item["slug"]) or {}).get("completed"))
    return int(round(done * 100 / len(lessons)))


# ------------------------------------------------------------------ certifikatat
def _session_certificates() -> dict:
    data = session.get("certificates")
    if not isinstance(data, dict):
        data = {}
        session["certificates"] = data
    return data


def _db_certificate(course_slug: str, user_id: str, lang: str = "sq") -> dict:
    """Certifikata e përdoruesit për një kurs (nga DB).

    NB: 'courses' nuk ka kolonën 'title' (titulli është te course_translations),
    prandaj bëhet embed vetëm me slug-un dhe titulli merret nga content.
    """
    client = get_service_client()
    if not client:
        return {}
    try:
        response = (
            client.table("certificates")
            .select("code, verify_slug, score, issued_at, expires_at, status, organization_id,"
                   " duration_min, certificate_type, serial,"
                   " courses!inner(slug, cert_valid_months)")
            .eq("user_id", user_id)
            .eq("courses.slug", course_slug)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return {}
    if not rows:
        return {}
    row = rows[0]
    title = ""
    try:
        from services import content

        for item in content.list_courses(lang, published_only=False):
            if item.get("slug") == course_slug:
                title = item.get("title") or ""
                break
    except Exception:
        title = ""
    sponsor = ""
    try:
        from services.certificates import organization_name

        sponsor = organization_name(row.get("organization_id"))
    except Exception:
        sponsor = ""
    valid_months = 12
    courses = row.get("courses") or {}
    if isinstance(courses, list):
        courses = courses[0] if courses else {}
    if isinstance(courses, dict) and courses.get("cert_valid_months"):
        valid_months = int(courses.get("cert_valid_months") or 12)
    return {
        "course_slug": course_slug,
        "course_title": title,
        "sponsor": sponsor,
        "valid_months": valid_months,
        "code": row.get("code"),
        "verify_slug": row.get("verify_slug"),
        "score": row.get("score") or 0,
        "issued_at": str(row.get("issued_at") or "")[:10],
        "expires_at": str(row.get("expires_at") or "")[:10],
        "status": row.get("status") or "valid",
        "duration_min": row.get("duration_min") or 0,
        "certificate_type": row.get("certificate_type") or "completion",
        "serial": row.get("serial") or "",
        "lang": lang,
    }


def issue_certificate(course_slug: str, course_title: str, score: int, lang: str = "sq") -> dict:
    """Lëshon (ose kthen) certifikatën për një kurs të përfunduar."""
    from services.certificates import make_code, make_verify_slug

    if demo_mode():
        store = _session_certificates()
        existing = store.get(course_slug)
        if existing:
            return existing
        from datetime import datetime

        issued = datetime.now().strftime("%d.%m.%Y")
        certificate = {
            "course_slug": course_slug,
            "course_title": course_title,
            "code": make_code(),
            # Pa DB → slug i nënshkruar: faqja publike e verifikimit funksionon
            # edhe në modalit demo (pa databazë).
            "verify_slug": make_verify_slug(
                {
                    "c": course_slug,
                    "d": issued,
                    "l": lang,
                    "s": score,
                    "t": course_title,
                }
            ),
            "score": score,
            "issued_at": issued,
            "lang": lang,
        }
        store[course_slug] = certificate
        session["certificates"] = store
        return certificate

    client = get_service_client()
    if not client:
        return {}
    from services.auth import current_user

    user = current_user()
    if not user:
        return {}

    existing = _db_certificate(course_slug, user["id"])
    if existing:
        return existing

    # Kursi (për course_id) nga DB - me id reale, që FK-ja të mos thyehet.
    from services import content

    course = None
    for item in content.list_courses(lang, published_only=False):
        if item.get("slug") == course_slug:
            course = item
            break
    if not course or not course.get("id"):
        return {}

    from datetime import datetime, timedelta, timezone

    from services.certificates import (
        certificate_type,
        make_code,
        make_serial,
        make_verify_slug,
    )

    issued = datetime.now(timezone.utc)
    months = int(course.get("cert_valid_months") or 12)
    expires = issued + timedelta(days=31 * months)
    code = make_code()
    serial = make_serial(code, issued)
    cert_type = certificate_type(score)
    # Slug-u i verifikimit duhet të jetë UNIQUE për çdo certifikatë → përmban edhe kodin.
    verify_slug = make_verify_slug(
        {
            "c": course_slug,
            "code": code,
            "d": issued.strftime("%d.%m.%Y"),
            "l": lang,
            "s": score,
            "t": course_title,
        }
    )
    try:
        client.table("certificates").insert(
            {
                "code": code,
                "verify_slug": verify_slug,
                "user_id": user["id"],
                "course_id": course["id"],
                "issued_at": issued.isoformat(),
                "expires_at": expires.isoformat(),
                "status": "valid",
                "score": score,
                "duration_min": int(course.get("duration_min") or 0),
                "certificate_type": cert_type,
                "serial": serial,
            }
        ).execute()
    except Exception:
        return {}

    return {
        "course_slug": course_slug,
        "course_title": course_title,
        "code": code,
        "verify_slug": verify_slug,
        "score": score,
        "issued_at": issued.strftime("%d.%m.%Y"),
        "expires_at": expires.strftime("%d.%m.%Y"),
        "status": "valid",
        "duration_min": int(course.get("duration_min") or 0),
        "certificate_type": cert_type,
        "serial": serial,
        "lang": lang,
    }


def get_certificate(course_slug: str, lang: str = "sq") -> Optional[dict]:
    """Certifikata e një kursi (në sesion në modalit demo)."""
    if demo_mode():
        return _session_certificates().get(course_slug)
    from services.auth import current_user

    user = current_user()
    if not user:
        return None
    return _db_certificate(course_slug, user["id"], lang) or None

