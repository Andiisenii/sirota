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
        response = (
            client.table("exam_attempts")
            .select("id", count="exact")
            .eq("status", "passed")
            .is_("certificate_id", "null")
            .execute()
        )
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
        # Certifikata lëshohet automatikisht pas provimit → nëse rënehet,
        # tërhiqet edhe certifikata (përndryshe mbetesh e vlefshme).
        certificate_id = attempt.get("certificate_id")
        if certificate_id:
            try:
                client.table("certificates").update(
                    {
                        "status": "revoked",
                        "revoked_reason": note or "Rëne nga administratori",
                    }
                ).eq("id", certificate_id).execute()
            except Exception:
                pass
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
    """Lëshon certifikatën (service key) - logjika e përbashkët te services/certificates.py."""
    from services.certificates import create_certificate

    months = 12
    duration_min = 0
    try:
        client = _client()
        if client:
            response = (
                client.table("courses")
                .select("cert_valid_months, duration_min")
                .eq("id", course_id)
                .limit(1)
                .execute()
            )
            rows = getattr(response, "data", None) or []
            if rows:
                months = int(rows[0].get("cert_valid_months") or 12)
                duration_min = int(rows[0].get("duration_min") or 0)
    except Exception:
        pass
    certificate = create_certificate(
        user_id,
        course_id,
        course_title,
        score=score,
        months=months,
        duration_min=duration_min,
    )
    if certificate:
        try:
            from services import audit

            audit.log_event(
                "certificate.issue",
                entity="certificate",
                entity_id=certificate.get("id"),
                meta={"course_id": course_id, "score": score, "code": certificate.get("code"), "by": "admin"},
            )
        except Exception:
            pass
    return certificate


# ------------------------------------------------------------------ platforma
def platform_stats() -> dict:
    """Numrat e platformës: klientë, mësim, certifikatat, kodet e bashkësisë."""
    client = _client()
    result = {
        "customers": 0,
        "active_learners": 0,
        "lessons_completed": 0,
        "certificates": 0,
        "certificates_valid": 0,
        "certificates_revoked": 0,
        "exams_passed": 0,
        "organizations": 0,
        "join_codes": 0,
        "join_codes_used": 0,
    }
    if not client:
        return result

    def count(table: str, **filters):
        try:
            query = client.table(table).select("id", count="exact")
            for key, value in filters.items():
                query = query.eq(key, value)
            response = query.execute()
            return getattr(response, "count", 0) or 0
        except Exception:
            return 0

    result["customers"] = count("profiles", role="learner")
    result["certificates"] = count("certificates")
    result["certificates_valid"] = count("certificates", status="valid")
    result["certificates_revoked"] = count("certificates", status="revoked")
    result["organizations"] = count("organizations")
    result["join_codes"] = count("vouchers")
    try:
        response = (
            client.table("exam_attempts")
            .select("id", count="exact")
            .in_("status", ["passed", "approved"])
            .execute()
        )
        result["exams_passed"] = getattr(response, "count", 0) or 0
    except Exception:
        pass
    try:
        response = (
            client.table("lesson_progress")
            .select("user_id")
            .not_.is_("completed_at", "null")
            .limit(5000)
            .execute()
        )
        rows = getattr(response, "data", None) or []
        result["lessons_completed"] = len(rows)
        result["active_learners"] = len({row.get("user_id") for row in rows if row.get("user_id")})
    except Exception:
        pass
    try:
        response = client.table("vouchers").select("used_count").execute()
        rows = getattr(response, "data", None) or []
        result["join_codes_used"] = sum(int(row.get("used_count") or 0) for row in rows)
    except Exception:
        pass
    return result


def create_user_account(
    email: str,
    password: str,
    full_name: str,
    org_id: str = "",
    role: str = "org_admin",
) -> tuple[bool, str]:
    """Krijon një llogari (p.sh. për një organizatë) dhe e lidh me organizatën.

    Kthen (ok, mesazh). Përdor Admin API të Supabase (email i konfirmuar) + rresht në profiles.
    """
    client = _client()
    if not client:
        return False, "db_missing"
    email = (email or "").strip().lower()
    if not email or "@" not in email:
        return False, "email_required"
    if not password or len(password) < 8:
        return False, "password_required"
    try:
        response = client.auth.admin.create_user(
            {
                "email": email,
                "password": password,
                "email_confirm": True,
                "user_metadata": {"full_name": full_name or "", "locale": "sq"},
            }
        )
        user = getattr(response, "user", None) or response
        user_id = getattr(user, "id", None) or (user or {}).get("id")
    except Exception:
        return False, "create_failed"
    if not user_id:
        return False, "create_failed"
    profile = {
        "id": user_id,
        "email": email,
        "full_name": full_name or "",
        "role": role if role in ROLES else "learner",
        "locale": "sq",
    }
    if org_id:
        profile["organization_id"] = org_id
    try:
        client.table("profiles").upsert(profile, on_conflict="id").execute()
    except Exception:
        try:
            client.table("profiles").insert(profile).execute()
        except Exception:
            return False, "profile_failed"
    return True, user_id


def make_password(length: int = 12) -> str:
    """Fjalëkalim i lexueshëm për llogaritë e organizatave."""
    import secrets
    import string

    alphabet = string.ascii_letters + string.digits
    return "".join(secrets.choice(alphabet) for _ in range(length))


# ------------------------------------------------------------------ organizatat
def _slugify(value: str) -> str:
    import re
    import unicodedata

    text = unicodedata.normalize("NFKD", value or "")
    text = "".join(ch for ch in text if not unicodedata.combining(ch))
    text = re.sub(r"[^a-zA-Z0-9]+", "-", text.lower())
    return text.strip("-")


def list_orgs() -> list[dict]:
    """Organizatat + numri i anëtarëve (pa embed: profiles nuk ka FK te organizations me emër)."""
    client = _client()
    if not client:
        return []
    try:
        response = (
            client.table("organizations")
            .select("id, name, slug, country, plan, seats_total, seats_used, invoice_email,"
                    " is_sponsor, created_at")
            .order("name", desc=False)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return []
    counts: dict = {}
    try:
        members = (
            client.table("profiles")
            .select("id, organization_id")
            .not_.is_("organization_id", "null")
            .execute()
        )
        for member in getattr(members, "data", None) or []:
            key = member.get("organization_id")
            counts[key] = counts.get(key, 0) + 1
    except Exception:
        counts = {}
    for row in rows:
        row["members_count"] = counts.get(row.get("id"), 0)
    return rows


def create_org(payload: dict) -> tuple[bool, str]:
    """Krijon një organizatë. Kthen (ok, id ose mesazh gabimi)."""
    client = _client()
    if not client:
        return False, "db_missing"
    name = (payload.get("name") or "").strip()
    if not name:
        return False, "name_required"
    slug = _slugify((payload.get("slug") or "").strip() or name)
    if not slug:
        return False, "slug_required"
    try:
        existing = (
            client.table("organizations").select("id").eq("slug", slug).limit(1).execute()
        )
        if getattr(existing, "data", None):
            return False, "slug_taken"
    except Exception:
        pass
    try:
        seats = int(payload.get("seats_total") or 0)
    except (TypeError, ValueError):
        seats = 0
    row = {
        "name": name,
        "slug": slug,
        "country": (payload.get("country") or "").strip() or None,
        "plan": (payload.get("plan") or "free").strip() or "free",
        "seats_total": max(0, seats),
        "invoice_email": (payload.get("invoice_email") or "").strip() or None,
        "is_sponsor": bool(payload.get("is_sponsor")),
    }
    try:
        response = client.table("organizations").insert(row).execute()
        rows = getattr(response, "data", None) or []
    except Exception:
        return False, "insert_failed"
    if not rows:
        return False, "insert_failed"
    return True, rows[0].get("id") or ""


def update_org(org_id: str, payload: dict) -> bool:
    client = _client()
    if not client or not org_id:
        return False
    row: dict = {}
    if payload.get("name"):
        row["name"] = payload.get("name").strip()
    if payload.get("country") is not None:
        row["country"] = payload.get("country").strip() or None
    if payload.get("invoice_email") is not None:
        row["invoice_email"] = payload.get("invoice_email").strip() or None
    if payload.get("seats_total") is not None:
        try:
            row["seats_total"] = max(0, int(payload.get("seats_total") or 0))
        except (TypeError, ValueError):
            pass
    if payload.get("is_sponsor") is not None:
        row["is_sponsor"] = bool(payload.get("is_sponsor"))
    if not row:
        return False
    try:
        client.table("organizations").update(row).eq("id", org_id).execute()
    except Exception:
        return False
    return True


def list_join_codes(org_id: str) -> list[dict]:
    """Kodet e bashkësisë (vouchers) e organizatës."""
    client = _client()
    if not client or not org_id:
        return []
    try:
        response = (
            client.table("vouchers")
            .select("id, code, quantity, used_count, expires_at, created_at")
            .eq("organization_id", org_id)
            .order("created_at", desc=True)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return []
    return rows


def create_join_code(org_id: str, quantity: int = 25, days: int = 60) -> tuple[bool, str]:
    """Krijon një kod bashkësie për organizatën. Kthen (ok, kodi ose gabim)."""
    client = _client()
    if not client or not org_id:
        return False, "db_missing"
    import secrets
    import string

    alphabet = string.ascii_uppercase + string.digits
    for _ in range(6):
        code = "SIROTA-" + "".join(secrets.choice(alphabet) for _ in range(6))
        try:
            existing = client.table("vouchers").select("id").eq("code", code).limit(1).execute()
        except Exception:
            existing = []
        if getattr(existing, "data", None):
            continue
        expires = datetime.now(timezone.utc) + timedelta(days=max(1, int(days or 60)))
        try:
            response = (
                client.table("vouchers")
                .insert(
                    {
                        "code": code,
                        "organization_id": org_id,
                        "quantity": max(1, int(quantity or 25)),
                        "used_count": 0,
                        "expires_at": expires.isoformat(),
                    }
                )
                .execute()
            )
            rows = getattr(response, "data", None) or []
        except Exception:
            return False, "insert_failed"
        if not rows:
            return False, "insert_failed"
        return True, code
    return False, "insert_failed"


def assign_user_org(user_id: str, org_id: str) -> bool:
    """Lidh (ose shpërthen) një përdorues me një organizatë."""
    client = _client()
    if not client or not user_id:
        return False
    try:
        client.table("profiles").update(
            {"organization_id": org_id or None}
        ).eq("id", user_id).execute()
    except Exception:
        return False
    return True


def find_user_by_email(email: str) -> Optional[dict]:
    client = _client()
    if not client or not email:
        return None
    try:
        response = (
            client.table("profiles")
            .select("id, full_name, email, role, organization_id")
            .eq("email", (email or "").strip().lower())
            .limit(1)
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
