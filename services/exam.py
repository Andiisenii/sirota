"""Sirota - provimi i certifikimit (exam).

Rregullat:
  * Përdoruesi duhet të ketë përfunduar kursin (100% leksione) para se të fillojë.
  * Exami ka kohëzgjatje sipas nivelit të kursit (60/120/180 minuta).
  * Pyetjet shfaqen një nga një; koha e mbahet nga serveri (expires_at).
  * Ndërrimi i tabit/përdorimi i copy-paste regjistrohet si SHKELJE.
    Me shkelje, përpjekja bëhet e pavlefshme dhe certifikata nuk lëshohet.
  * Shkruar nga serveri me service key; RLS e lejon leximin e vetë përdoruesit.
"""
from __future__ import annotations

from datetime import datetime, timedelta, timezone
from typing import Any, Optional

from flask import current_app, session

from services.supabase_client import as_list, get_service_client

# Koha e lejuar (minuta) sipas nivelit të kursit
TIME_LIMITS = {"basics": 60, "beginner": 60, "intermediate": 120, "advanced": 180}
DEFAULT_TIME_LIMIT = 60


def time_limit_minutes(level: Optional[str]) -> int:
    return TIME_LIMITS.get((level or "").lower(), DEFAULT_TIME_LIMIT)


def max_violations() -> int:
    """Sa shkelje lejohen para se përpjekja të bëhet e pavlefshme (0 = asnjë)."""
    try:
        return int(current_app.config.get("EXAM_MAX_VIOLATIONS", 0))
    except Exception:
        return 0


def _now() -> datetime:
    return datetime.now(timezone.utc)


def _iso(value: datetime) -> str:
    return value.astimezone(timezone.utc).isoformat()


def _client():
    return get_service_client()


# ------------------------------------------------------------------ pyetjet
def course_questions(course_id: str, lang: str = "sq") -> list[dict]:
    """Pyetjet e examit të kursit (pa is_correct — mbahet nga serveri)."""
    client = _client()
    if not client:
        return []
    try:
        response = (
            client.table("exam_questions")
            .select("id, type, points, sort_order,"
                    " exam_question_translations(lang, prompt, scenario_md),"
                    " exam_options(id, sort_order, exam_option_translations(lang, label))")
            .eq("course_id", course_id)
            .order("sort_order", desc=False)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return []

    questions = []
    for row in rows:
        text = _pick(row.get("exam_question_translations") or [], lang)
        options = []
        for option in sorted(as_list(row.get("exam_options")), key=lambda o: o.get("sort_order") or 0):
            label = _pick(option.get("exam_option_translations") or [], lang)
            options.append({"id": option.get("id"), "label": label.get("label") or ""})
        questions.append(
            {
                "id": row.get("id"),
                "type": row.get("type") or "single",
                "points": row.get("points") or 10,
                "prompt": text.get("prompt") or "",
                "scenario_md": text.get("scenario_md") or "",
                "options": options,
            }
        )
    return questions


def course_has_exam(course_id: str) -> bool:
    """A ka ky kurs provim? (pa DB → False, pra certifikata lëshohet nga përfundimi i kursit)."""
    client = _client()
    if not client or not course_id:
        return False
    try:
        response = (
            client.table("exam_questions")
            .select("id")
            .eq("course_id", course_id)
            .limit(1)
            .execute()
        )
        return bool(getattr(response, "data", None))
    except Exception:
        return False


def answer_key(course_id: str) -> dict:
    """Përgjigjet e sakta (vetëm serveri) -> {question_id: [opcion_id, ...]}."""
    client = _client()
    if not client:
        return {}
    try:
        response = (
            client.table("exam_questions")
            .select("id, exam_options(id, is_correct)")
            .eq("course_id", course_id)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return {}
    key = {}
    for row in rows:
        correct = [
            option.get("id")
            for option in as_list(row.get("exam_options"))
            if option.get("is_correct")
        ]
        key[row.get("id")] = correct
    return key


def _pick(items: list, lang: str) -> dict:
    for item in items or []:
        if item.get("lang") == lang:
            return item
    for item in items or []:
        if item.get("lang") == "sq":
            return item
    return (items or [{}])[0]


# ------------------------------------------------------------------ progresi
def course_completed(user_id: str, course_id: str) -> tuple[bool, int, int]:
    """(bëhet, të përfunduara, gjithsej) për kursin."""
    client = _client()
    if not client:
        return False, 0, 0
    try:
        lessons = (
            client.table("lessons")
            .select("id, modules!inner(course_id)")
            .eq("modules.course_id", course_id)
            .execute()
        )
        lesson_ids = [row.get("id") for row in (getattr(lessons, "data", None) or [])]
    except Exception:
        return False, 0, 0
    if not lesson_ids:
        return False, 0, 0
    try:
        done = (
            client.table("lesson_progress")
            .select("lesson_id")
            .eq("user_id", user_id)
            .in_("lesson_id", lesson_ids)
            .not_.is_("completed_at", "null")
            .execute()
        )
        done_ids = {row.get("lesson_id") for row in (getattr(done, "data", None) or [])}
    except Exception:
        return False, 0, len(lesson_ids)
    total = len(lesson_ids)
    finished = len(done_ids)
    return finished >= total and total > 0, finished, total


# ------------------------------------------------------------------ përpjekjet
def active_attempt(user_id: str, course_id: str) -> Optional[dict]:
    """Përpjekja aktive (në kohë) për kursin, ose None."""
    client = _client()
    if not client:
        return None
    try:
        response = (
            client.table("exam_attempts")
            .select("id, status, started_at, expires_at, time_limit_min, violations")
            .eq("user_id", user_id)
            .eq("course_id", course_id)
            .eq("status", "in_progress")
            .order("started_at", desc=True)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    if not rows:
        return None
    attempt = rows[0]
    expires = _parse_dt(attempt.get("expires_at"))
    if expires and expires <= _now():
        return None
    return attempt


def get_attempt(attempt_id: str, user_id: str) -> Optional[dict]:
    client = _client()
    if not client:
        return None
    try:
        response = (
            client.table("exam_attempts")
            .select("id, user_id, course_id, status, started_at, expires_at, submitted_at,"
                    " score, total_questions, correct_answers, passed, time_limit_min,"
                    " violations, review_note, certificate_id")
            .eq("id", attempt_id)
            .eq("user_id", user_id)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    return rows[0] if rows else None


def start_attempt(user_id: str, course: dict) -> Optional[dict]:
    """Krijon përpjekjen e re (serveri e cakton kohën dhe limitin)."""
    client = _client()
    if not client:
        return None
    course_id = course.get("id")
    if not course_id:
        return None
    limit = time_limit_minutes(course.get("level"))
    started = _now()
    expires = started + timedelta(minutes=limit)
    total = len(course_questions(course_id))
    try:
        response = (
            client.table("exam_attempts")
            .insert(
                {
                    "user_id": user_id,
                    "course_id": course_id,
                    "status": "in_progress",
                    "started_at": _iso(started),
                    "expires_at": _iso(expires),
                    "time_limit_min": limit,
                    "total_questions": total,
                    "violations": [],
                }
            )
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    return rows[0] if rows else None


def save_answer(attempt: dict, question_id: str, chosen: list[str]) -> bool:
    """Ruajt përgjigjen. Kthen False nëse përpjekja ka skaduar."""
    client = _client()
    if not client:
        return False
    expires = _parse_dt(attempt.get("expires_at"))
    if expires and expires <= _now():
        return False
    try:
        client.table("exam_answers").upsert(
            {
                "attempt_id": attempt.get("id"),
                "question_id": question_id,
                "chosen": chosen,
                "answered_at": _iso(_now()),
            },
            on_conflict="attempt_id,question_id",
        ).execute()
    except Exception:
        return False
    return True


def record_violation(attempt: dict, kind: str, index: int | None = None) -> dict:
    """Regjistro një shkelje; nëse tejkalohet kufiri → përpjekja bëhet e pavlefshme."""
    client = _client()
    if not client:
        return attempt
    violations = list(attempt.get("violations") or [])
    violations.append({"kind": kind, "at": _iso(_now()), "index": index})
    limit = max_violations()
    status = "invalidated" if len(violations) > limit else attempt.get("status", "in_progress")
    try:
        client.table("exam_attempts").update(
            {"violations": violations, "status": status}
        ).eq("id", attempt.get("id")).execute()
    except Exception:
        pass
    attempt["violations"] = violations
    attempt["status"] = status
    return attempt


def submit_attempt(attempt: dict) -> dict:
    """Vlerëson përpjekjen: pikët, kalimi dhe statusi final.

    Vendim produkti (Andi, 05.12.2026): certifikata lëshohet VETËM pas provimit
    — pa miratim të administratorit. Prandaj, sa herë kalon provimi, lëshohet
    certifikata automatikisht nga serveri.
    """
    client = _client()
    if not client:
        return attempt
    attempt_id = attempt.get("id")
    course_id = attempt.get("course_id")
    key = answer_key(course_id)
    try:
        response = (
            client.table("exam_answers")
            .select("question_id, chosen")
            .eq("attempt_id", attempt_id)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        rows = []
    correct = 0
    for row in rows:
        expected = sorted(str(x) for x in (key.get(row.get("question_id")) or []))
        chosen = sorted(str(x) for x in (row.get("chosen") or []))
        is_right = bool(expected) and expected == chosen
        if is_right:
            correct += 1
        try:
            client.table("exam_answers").update({"is_correct": is_right}).eq(
                "attempt_id", attempt_id
            ).eq("question_id", row.get("question_id")).execute()
        except Exception:
            pass
    total = len(key) or attempt.get("total_questions") or 0
    score = int(round(correct * 100 / total)) if total else 0
    passed = score >= 80
    violations = list(attempt.get("violations") or [])
    limit = max_violations()
    if len(violations) > limit:
        status = "invalidated"
        passed = False
    elif attempt.get("status") == "invalidated":
        status = "invalidated"
        passed = False
    else:
        status = "passed" if passed else "failed"
    payload = {
        "status": status,
        "score": score,
        "total_questions": total,
        "correct_answers": correct,
        "passed": passed,
        "submitted_at": _iso(_now()),
    }
    certificate_id = None
    if passed and status == "passed":
        certificate = issue_certificate_for(
            attempt.get("user_id"), course_id, score
        )
        if certificate:
            certificate_id = certificate.get("id")
            payload["certificate_id"] = certificate_id
    try:
        client.table("exam_attempts").update(payload).eq("id", attempt_id).execute()
    except Exception:
        pass
    attempt.update(payload)
    return attempt


def issue_certificate_for(user_id: str, course_id: str, score: int) -> Optional[dict]:
    """Lëshon certifikatën pas provimit të kaluar (pa ndërhyrje të adminit)."""
    if not user_id or not course_id:
        return None
    import i18n
    from services import content
    from services.certificates import create_certificate

    lang = i18n.current_lang()
    title = ""
    slug = ""
    months = 12
    duration_min = 0
    try:
        for item in content.list_courses(lang, published_only=False):
            if item.get("id") == course_id:
                title = item.get("title") or ""
                slug = item.get("slug") or ""
                months = int(item.get("cert_valid_months") or 12)
                duration_min = int(item.get("duration_min") or 0)
                break
    except Exception:
        title = ""
    certificate = create_certificate(
        user_id,
        course_id,
        title,
        course_slug=slug,
        score=score,
        lang=lang,
        months=months,
        duration_min=duration_min,
    )
    if certificate:
        try:
            from services import audit

            audit.log_event(
                "certificate.issue",
                actor_id=user_id,
                entity="certificate",
                entity_id=certificate.get("id"),
                meta={"course_id": course_id, "score": score, "code": certificate.get("code")},
            )
        except Exception:
            pass
    return certificate


def _parse_dt(value: Any) -> Optional[datetime]:
    if not value:
        return None
    if isinstance(value, datetime):
        return value if value.tzinfo else value.replace(tzinfo=timezone.utc)
    text = str(value).replace("Z", "+00:00")
    try:
        parsed = datetime.fromisoformat(text)
    except ValueError:
        return None
    return parsed if parsed.tzinfo else parsed.replace(tzinfo=timezone.utc)


def seconds_left(attempt: dict) -> int:
    expires = _parse_dt(attempt.get("expires_at"))
    if not expires:
        return 0
    return max(0, int((expires - _now()).total_seconds()))


def user_attempts(user_id: str, course_id: str) -> list[dict]:
    client = _client()
    if not client:
        return []
    try:
        response = (
            client.table("exam_attempts")
            .select("id, status, score, started_at, submitted_at, violations, review_note")
            .eq("user_id", user_id)
            .eq("course_id", course_id)
            .order("started_at", desc=True)
            .execute()
        )
        return getattr(response, "data", None) or []
    except Exception:
        return []


def latest_attempt(user_id: str, course_id: str) -> Optional[dict]:
    """Përpjekja e fundit e provimit për kursin."""
    attempts = user_attempts(user_id, course_id)
    return attempts[0] if attempts else None
