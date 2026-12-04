"""Progresi i mësimit — në DB kur është konfiguruar, përndryshe në sesion (demo).

Modeli:
  lesson_progress(user_id, lesson_id)  → completed_at, score, attempts
  quiz_attempts(user_id, lesson_id)    → çdo përpjekje me përgjigjet
"""
from __future__ import annotations

from typing import Any, Optional

from flask import session

from services.supabase_client import get_user_client, is_configured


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
    client = get_user_client()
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
    client = get_user_client()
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
        lessons = row.get("lessons") or []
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

    client = get_user_client()
    if not client:
        return {}
    from services.auth import current_user

    user = current_user()
    if not user:
        return {}
    try:
        response = (
            client.table("certificates")
            .select("code, verify_slug, score, issued_at, courses!inner(slug,title)")
            .eq("user_id", user["id"])
            .eq("courses.slug", course_slug)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
        if rows:
            row = rows[0]
            return {
                "course_slug": course_slug,
                "course_title": course_title,
                "code": row.get("code"),
                "verify_slug": row.get("verify_slug"),
                "score": row.get("score") or 0,
                "issued_at": str(row.get("issued_at") or "")[:10],
                "lang": lang,
            }
    except Exception:
        return {}
    return {}


def get_certificate(course_slug: str) -> Optional[dict]:
    """Certifikata e një kursi (në sesion në modalit demo)."""
    if demo_mode():
        return _session_certificates().get(course_slug)
    return None

