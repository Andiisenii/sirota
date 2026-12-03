"""Progresi i mësimit — në DB kur është konfiguruar, përndryshe në sesion (demo).

Modeli:
  lesson_progress(user_id, lesson_id)  → completed_at, score, attempts
  quiz_attempts(user_id, lesson_id)    → çdo përpjekje me përgjigjet
"""
from __future__ import annotations

from typing import Any, Optional

from flask import session

from services.supabase_client import get_service_client, is_configured


def demo_mode() -> bool:
    """Pa Supabase (ose pa përdorues të loguar) → progresi shkruhet në sesion."""
    return not is_configured()


def _session_progress() -> dict:
    return session.setdefault("progress", {})


def mark_lesson_complete(lesson_id: str, lesson_slug: str) -> None:
    """Shënon leksionin si të përfunduar."""
    if demo_mode():
        data = _session_progress()
        entry = data.get(lesson_slug) or {}
        entry["completed"] = True
        entry.setdefault("score", 0)
        data[lesson_slug] = entry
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
    client = get_service_client()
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
