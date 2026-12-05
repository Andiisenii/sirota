"""Sirota - veprimet administrative: përdoruesit, certifikatat, provimet, mesazhet.

Të gjitha shkruarjet bëhen me service key (serveri është i besuar).
RLS i mbetet përdoruesit: ai nuk mund t'i prekë këto tabela drejtpërdrejt.
"""
from __future__ import annotations

from datetime import datetime, timedelta, timezone
from typing import Optional

from services.supabase_client import as_list, get_service_client

ROLES = ("learner", "org_admin", "platform_admin")


def _user_map(ids: list) -> dict:
    """id -> {full_name, email} (pa embed: certificates/exam_attempts nuk kanë FK te profiles)."""
    client = _client()
    result = {}
    ids = [i for i in ids if i]
    if not client or not ids:
        return result
    try:
        response = (
            client.table("profiles")
            .select("id, full_name, email")
            .in_("id", ids)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return result
    for row in rows:
        result[row.get("id")] = {"full_name": row.get("full_name"), "email": row.get("email")}
    return result


def _course_map(ids: list) -> dict:
    """course_id -> {slug, title} (titulli vjen nga course_translations)."""
    client = _client()
    result = {}
    ids = [i for i in ids if i]
    if not client or not ids:
        return result
    try:
        response = (
            client.table("courses")
            .select("id, slug, course_translations(lang, title)")
            .in_("id", ids)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        rows = []
    for row in rows:
        titles = {t.get("lang"): t.get("title") for t in as_list(row.get("course_translations"))}
        result[row.get("id")] = {
            "slug": row.get("slug"),
            "title": titles.get("sq") or titles.get("en") or titles.get("mk") or row.get("slug"),
        }
    return result



def _client():
    return get_service_client()


def _now() -> str:
    return datetime.now(timezone.utc).isoformat()


# ------------------------------------------------------------------ statistika
def stats() -> dict:
    client = _client()
    result = {
        "users": 0,
        "certificates": 0,
        "certificates_valid": 0,
        "exams_pending": 0,
        "messages_new": 0,
        "courses": 0,
    }
    if not client:
        return result
    try:
        response = client.table("profiles").select("id", count="exact").execute()
        result["users"] = getattr(response, "count", 0) or len(getattr(response, "data", None) or [])
    except Exception:
        pass
    try:
        response = client.table("certificates").select("id", count="exact").execute()
        result["certificates"] = getattr(response, "count", 0) or 0
    except Exception:
        pass
    try:
        response = client.table("certificates").select("id", count="exact").eq("status", "valid").execute()
        result["certificates_valid"] = getattr(response, "count", 0) or 0
    except Exception:
        pass
    try:
        response = client.table("exam_attempts").select("id", count="exact").eq("status", "passed").execute()
        result["exams_pending"] = getattr(response, "count", 0) or 0
    except Exception:
        pass
    try:
        response = client.table("contact_messages").select("id", count="exact").eq("status", "new").execute()
        result["messages_new"] = getattr(response, "count", 0) or 0
    except Exception:
        pass
    try:
        response = client.table("courses").select("id", count="exact").execute()
        result["courses"] = getattr(response, "count", 0) or 0
    except Exception:
        pass
    return result


# ------------------------------------------------------------------ përdoruesit
def list_users(query: str = "", org_id: Optional[str] = None) -> list[dict]:
    client = _client()
    if not client:
        return []
    try:
        response = (
            client.table("profiles")
            .select("id, full_name, email, role, organization_id, locale, is_suspended,"
                    " suspended_reason, created_at, organizations(name, slug)")
            .order("created_at", desc=False)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return []
    needle = (query or "").strip().lower()
    result = []
    for row in rows:
        orgs = as_list(row.get("organizations"))
        org = orgs[0] if orgs else {}
        row["organization"] = org
        if needle:
            haystack = " ".join(
                str(row.get(key) or "") for key in ("full_name", "email", "role")
            ).lower()
            if needle not in haystack:
                continue
        if org_id and str(row.get("organization_id")) != str(org_id):
            continue
        result.append(row)
    return result


def set_user_suspended(user_id: str, suspended: bool, reason: str = "") -> bool:
    client = _client()
    if not client:
        return False
    try:
        client.table("profiles").update(
            {"is_suspended": suspended, "suspended_reason": reason if suspended else None}
        ).eq("id", user_id).execute()
    except Exception:
        return False
    return True


def set_user_role(user_id: str, role: str) -> bool:
    if role not in ROLES:
        return False
    client = _client()
    if not client:
        return False
    try:
        client.table("profiles").update({"role": role}).eq("id", user_id).execute()
    except Exception:
        return False
    return True


# ------------------------------------------------------------------ certifikatat
def list_certificates(status: str = "", query: str = "") -> list[dict]:
    client = _client()
    if not client:
        return []
    try:
        response = (
            client.table("certificates")
            .select("id, code, verify_slug, status, score, issued_at, expires_at,"
                    " revoked_reason, user_id, course_id")
            .order("issued_at", desc=False)
            .limit(500)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return []
    needle = (query or "").strip().lower()
    users = _user_map([row.get("user_id") for row in rows])
    courses = _course_map([row.get("course_id") for row in rows])
    result = []
    for row in rows:
        profile = users.get(row.get("user_id")) or {}
        course = courses.get(row.get("course_id")) or {}
        row["user"] = profile
        row["course"] = course
        if status and row.get("status") != status:
            continue
        if needle:
            haystack = " ".join(
                [
                    str(row.get("code") or ""),
                    str(profile.get("full_name") or ""),
                    str(profile.get("email") or ""),
                    str(course.get("title") or ""),
                ]
            ).lower()
            if needle not in haystack:
                continue
        result.append(row)
    result.sort(key=lambda item: str(item.get("issued_at") or ""), reverse=True)
    return result


def set_certificate_status(cert_id: str, status: str, reason: str = "") -> bool:
    if status not in ("valid", "revoked", "expired"):
        return False
    client = _client()
    if not client:
        return False
    payload = {"status": status}
    if status == "revoked":
        payload["revoked_reason"] = reason or None
    else:
        payload["revoked_reason"] = None
    try:
        client.table("certificates").update(payload).eq("id", cert_id).execute()
    except Exception:
        return False
    return True


# ------------------------------------------------------------------ provimet
def list_exams(status: str = "", course_id: str = "") -> list[dict]:
    client = _client()
    if not client:
        return []
    try:
        response = (
            client.table("exam_attempts")
            .select("id, status, score, total_questions, correct_answers, passed,"
                    " started_at, submitted_at, expires_at, time_limit_min, violations,"
                    " reviewed_at, review_note, certificate_id, user_id, course_id")
            .order("started_at", desc=False)
            .limit(500)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return []
    users = _user_map([row.get("user_id") for row in rows])
    courses = _course_map([row.get("course_id") for row in rows])
    result = []
    for row in rows:
        row["user"] = users.get(row.get("user_id")) or {}
        row["course"] = courses.get(row.get("course_id")) or {}
        if status and row.get("status") != status:
            continue
        if course_id and str(row.get("course_id")) != str(course_id):
            continue
        result.append(row)
    result.sort(key=lambda item: str(item.get("started_at") or ""), reverse=True)
    return result


def exam_detail(attempt_id: str) -> Optional[dict]:
    client = _client()
    if not client:
        return None
    try:
        response = (
            client.table("exam_attempts")
            .select("id, status, score, total_questions, correct_answers, passed,"
                    " started_at, submitted_at, expires_at, time_limit_min, violations,"
                    " reviewed_at, review_note, certificate_id, user_id, course_id")
            .eq("id", attempt_id)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    if not rows:
        return None
    attempt = rows[0]
    attempt["user"] = _user_map([attempt.get("user_id")]).get(attempt.get("user_id")) or {}
    attempt["course"] = _course_map([attempt.get("course_id")]).get(attempt.get("course_id")) or {}

    try:
        response = (
            client.table("exam_answers")
            .select("id, question_id, chosen, is_correct, answered_at,"
                    " exam_questions(id, type, points, sort_order,"
                    " exam_question_translations(lang, prompt),"
                    " exam_options(id, is_correct, sort_order, exam_option_translations(lang, label)))")
            .eq("attempt_id", attempt_id)
            .execute()
        )
        answers = getattr(response, "data", None) or []
    except Exception:
        answers = []
    detailed = []
    for answer in answers:
        questions = as_list(answer.get("exam_questions"))
        question = questions[0] if questions else {}
        translations = as_list(question.get("exam_question_translations"))
        text = translations[0] if translations else {}
        options = []
        for option in sorted(as_list(question.get("exam_options")), key=lambda o: o.get("sort_order") or 0):
            labels = as_list(option.get("exam_option_translations"))
            label = labels[0] if labels else {}
            options.append(
                {
                    "id": option.get("id"),
                    "label": label.get("label") or "",
                    "correct": bool(option.get("is_correct")),
                    "chosen": option.get("id") in (answer.get("chosen") or []),
                }
            )
        detailed.append(
            {
                "question_id": answer.get("question_id"),
                "prompt": text.get("prompt") or "",
                "type": question.get("type") or "single",
                "chosen": answer.get("chosen") or [],
                "is_correct": bool(answer.get("is_correct")),
                "options": options,
            }
        )
    detailed.sort(key=lambda item: str(item.get("question_id") or ""))
    attempt["answers"] = detailed
    return attempt


def review_exam(attempt_id: str, approve: bool, note: str = "") -> dict:
    """Aprovo (dhe lësho certifikatën) ose rëno përpjekjen."""
    client = _client()
    result = {"ok": False, "certificate": None}
    if not client:
        return result
    attempt = exam_detail(attempt_id)
    if not attempt:
        return result
    if not approve:
        try:
            client.table("exam_attempts").update(
                {
                    "status": "declined",
                    "passed": False,
                    "reviewed_at": _now(),
                    "review_note": note or None,
                }
            ).eq("id", attempt_id).execute()
        except Exception:
            return result
        result["ok"] = True
        return result

    # Aprovo: lësho certifikatën
    certificate = _issue_certificate(
        user_id=attempt.get("user_id"),
        course_id=attempt.get("course_id"),
        course_title=(attempt.get("course") or {}).get("title", ""),
        score=int(attempt.get("score") or 0),
    )
    if not certificate:
        return result
    try:
        client.table("exam_attempts").update(
            {
                "status": "approved",
                "reviewed_at": _now(),
                "review_note": note or None,
                "certificate_id": certificate.get("id"),
            }
        ).eq("id", attempt_id).execute()
    except Exception:
        pass
    result["ok"] = True
    result["certificate"] = certificate
    return result


def _issue_certificate(user_id: str, course_id: str, course_title: str, score: int) -> Optional[dict]:
    from services.certificates import make_code, make_verify_slug

    client = _client()
    if not client or not user_id or not course_id:
        return None
    try:
        response = (
            client.table("certificates")
            .select("id, code, verify_slug")
            .eq("user_id", user_id)
            .eq("course_id", course_id)
            .limit(1)
            .execute()
        )
        existing = getattr(response, "data", None) or []
    except Exception:
        existing = []
    if existing:
        return existing[0]

    months = 12
    try:
        response = client.table("courses").select("cert_valid_months").eq("id", course_id).limit(1).execute()
        rows = getattr(response, "data", None) or []
        if rows:
            months = int(rows[0].get("cert_valid_months") or 12)
    except Exception:
        pass
    issued = datetime.now(timezone.utc)
    expires = issued + timedelta(days=31 * months)
    code = make_code()
    verify_slug = make_verify_slug(
        {"c": course_title, "code": code, "d": issued.strftime("%d.%m.%Y"), "s": score}
    )
    try:
        response = (
            client.table("certificates")
            .insert(
                {
                    "code": code,
                    "verify_slug": verify_slug,
                    "user_id": user_id,
                    "course_id": course_id,
                    "issued_at": issued.isoformat(),
                    "expires_at": expires.isoformat(),
                    "status": "valid",
                    "score": score,
                }
            )
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    return rows[0] if rows else None


# ------------------------------------------------------------------ mesazhet
def list_messages(status: str = "") -> list[dict]:
    client = _client()
    if not client:
        return []
    try:
        response = (
            client.table("contact_messages")
            .select("id, name, surname, email, category, subject, message, status,"
                    " admin_reply, replied_at, created_at")
            .order("created_at", desc=False)
            .limit(500)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return []
    if status:
        rows = [row for row in rows if row.get("status") == status]
    rows.sort(key=lambda item: str(item.get("created_at") or ""), reverse=True)
    return rows


def message_detail(message_id: str) -> Optional[dict]:
    client = _client()
    if not client:
        return None
    try:
        response = (
            client.table("contact_messages")
            .select("id, name, surname, email, category, subject, message, status,"
                    " admin_reply, replied_at, created_at")
            .eq("id", message_id)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    return rows[0] if rows else None


def set_message_status(message_id: str, status: str, reply: str = "") -> bool:
    if status not in ("new", "in_progress", "resolved", "spam"):
        return False
    client = _client()
    if not client:
        return False
    payload = {"status": status}
    if reply:
        payload["admin_reply"] = reply
        payload["replied_at"] = _now()
    try:
        client.table("contact_messages").update(payload).eq("id", message_id).execute()
    except Exception:
        return False
    return True


def create_message(name: str, surname: str, email: str, category: str, subject: str, message: str) -> bool:
    """Mesazh i ri nga formulari publik."""
    client = get_service_client()
    if not client:
        return False
    if not (name.strip() and email.strip() and len(message.strip()) >= 5):
        return False
    try:
        client.table("contact_messages").insert(
            {
                "name": name.strip()[:120],
                "surname": (surname or "").strip()[:120],
                "email": email.strip()[:200],
                "category": category if category in (
                    "sign_in", "sign_up", "certificate", "course",
                    "organization", "billing", "bug", "other",
                ) else "other",
                "subject": (subject or "").strip()[:200],
                "message": message.strip()[:5000],
                "status": "new",
            }
        ).execute()
    except Exception:
        return False
    return True
