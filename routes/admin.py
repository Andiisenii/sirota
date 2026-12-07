"""Paneli i administratorit të platformës — CRUD i përmbajtjes (Sirota).

Rrugët (të gjitha brenda /admin):
- GET       /admin                        → përmbledhje
- GET       /admin/courses                → tabela e kurseve
- GET+POST  /admin/courses/<id>/edit      → kursi (fusha + 3 gjuhë)
- GET+POST  /admin/lessons/<id>/edit      → leksioni (fusha + 3 gjuhë)
- GET+POST  /admin/quiz/<id>/edit         → kuizi i leksionit
- GET       /admin/translations           → statusi i përkthimeve

Shënime:
- Pa JavaScript: çdo formë POSTon me buton real; "shto/hiq" rikthen faqen
  me draft-in e ndërtuar nga payload-i i formës (PRG për ruajtje).
- Kur Supabase nuk është konfiguruar, faqet renderohen me mesazh — pa crash.
"""
from __future__ import annotations

from functools import wraps
from typing import Any, Callable, Optional

from flask import Blueprint, abort, flash, redirect, render_template, request, url_for

import i18n
from services import admin_ops
from services import admin_service
from services import audit
from services.admin_service import (
    AUDIENCES,
    CONTENT_STATUSES,
    LANGS,
    LEVELS,
    QUIZ_TYPES,
    build_course_payload,
    build_lesson_payload,
    build_quiz_draft,
)
from services.auth import current_role, current_user
from services.supabase_client import is_configured

bp = Blueprint("admin", __name__)


# ------------------------------------------------------------------ dekoratorët
def require_platform_admin(view: Callable) -> Callable:
    """Vetëm administratorët e platformës.

    Nëse Supabase nuk është konfiguruar ende, faqet renderohen me mesazh
    (për zhvillim) në vend që të bien 403.
    """

    @wraps(view)
    def wrapper(*args, **kwargs):
        if not is_configured():
            return view(*args, **kwargs)
        if current_role() == "platform_admin":
            return view(*args, **kwargs)
        if not current_user():
            return redirect(url_for("auth.login", next=request.path))
        abort(403)

    return wrapper


# ------------------------------------------------------------------ konteksti
def _shell() -> dict:
    """Të dhënat e përbashkëta për të gjitha shabllonat admin."""
    info = admin_service.status()
    return {
        "db_configured": info["configured"],
        "db_service": info["service"],
        "db_not_configured": not info["configured"],
        "db_service_missing": bool(info["configured"]) and not info["service"],
        "LANGS": LANGS,
        "AUDIENCES": AUDIENCES,
        "LEVELS": LEVELS,
        "CONTENT_STATUSES": CONTENT_STATUSES,
        "QUIZ_TYPES": QUIZ_TYPES,
    }


def _actor_id() -> Optional[str]:
    """ID-ja e admin-it që po vepron (për audit trail)."""
    user = current_user() or {}
    return user.get("id")


def _log(action: str, entity: str = "", entity_id: str = "", meta: Optional[dict] = None) -> None:
    """Regjistron veprimin në audit trail (dështimi nuk e pengon punën)."""
    try:
        audit.log_event(
            action,
            actor_id=_actor_id(),
            entity=entity or None,
            entity_id=entity_id or None,
            meta=meta or {},
        )
    except Exception:
        pass


def _empty_course(course_id: str) -> dict:
    return {
        "id": course_id,
        "slug": "",
        "audience": admin_service.DEFAULT_AUDIENCE,
        "level": admin_service.DEFAULT_LEVEL,
        "duration_min": 0,
        "is_published": False,
        "sort_order": 0,
        "cert_valid_months": admin_service.DEFAULT_CERT_MONTHS,
        "translations": {},
        "langs": [],
        "modules": [],
        "lessons": [],
    }


def _empty_lesson(lesson_id: str) -> dict:
    return {
        "id": lesson_id,
        "slug": "",
        "module_id": "",
        "sort_order": 0,
        "duration_min": admin_service.DEFAULT_DURATION,
        "passing_score": admin_service.DEFAULT_PASSING_SCORE,
        "is_kids": False,
        "is_required": True,
        "content_status": admin_service.DEFAULT_STATUS,
        "translations": {},
        "langs": [],
        "module": {},
        "course": {},
    }


def _safe_index(value: str, length: int) -> Optional[int]:
    try:
        index = int(str(value))
    except (TypeError, ValueError):
        return None
    if 0 <= index < length:
        return index
    return None


def _apply_action(action: str, draft: list[dict]) -> list[dict]:
    """Ndryshon draft-in e kuizit sipas butonit të klikuar (pa shkrim në DB)."""
    parts = [part for part in (action or "").split(":")]
    head = parts[0] if parts else ""
    if head == "add_question":
        draft.append(admin_service.blank_question(len(draft)))
        return draft
    if head == "add_option" and len(parts) == 2:
        index = _safe_index(parts[1], len(draft))
        if index is not None:
            draft[index]["options"].append(admin_service.blank_option(len(draft[index]["options"])))
        return draft
    if head == "remove_option" and len(parts) == 3:
        q_index = _safe_index(parts[1], len(draft))
        if q_index is None:
            return draft
        o_index = _safe_index(parts[2], len(draft[q_index]["options"]))
        if o_index is not None:
            draft[q_index]["options"].pop(o_index)
        return draft
    if head == "remove_question" and len(parts) == 2:
        index = _safe_index(parts[1], len(draft))
        if index is not None:
            draft.pop(index)
        return draft
    return draft


# ------------------------------------------------------------------ rrugët
@bp.get("/admin")
@require_platform_admin
def dashboard():
    return _render_dashboard()


@bp.get("/admin/")
@require_platform_admin
def dashboard_slash():
    return _render_dashboard()


def _render_dashboard():
    data = admin_service.overview()
    return render_template(
        "admin/dashboard.html",
        overview=data,
        stats=admin_ops.stats(),
        platform=admin_ops.platform_stats(),
        **_shell(),
    )


@bp.get("/admin/courses")
@require_platform_admin
def courses():
    rows = admin_service.list_courses()
    return render_template("admin/courses.html", courses=rows, **_shell())


@bp.route("/admin/courses/<course_id>/edit", methods=["GET", "POST"])
@require_platform_admin
def course_edit(course_id: str):
    if request.method == "POST":
        payload = build_course_payload(request.form)
        ok, _error = admin_service.save_course(course_id, payload)
        flash(i18n.t("admin_saved") if ok else i18n.t("admin_save_failed"),
              "ok" if ok else "error")
        if ok:
            _log(
                "content.course_save",
                "course",
                course_id,
                {
                    "slug": payload.get("slug"),
                    "is_published": payload.get("is_published"),
                    "duration_min": payload.get("duration_min"),
                },
            )
        return redirect(url_for("admin.course_edit", course_id=course_id))

    course = admin_service.get_course(course_id)
    if course is None:
        if admin_service.db_reachable():
            abort(404)
        course = _empty_course(course_id)
    return render_template("admin/course_edit.html", course=course, **_shell())


@bp.route("/admin/lessons/<lesson_id>/edit", methods=["GET", "POST"])
@require_platform_admin
def lesson_edit(lesson_id: str):
    if request.method == "POST":
        payload = build_lesson_payload(request.form)
        ok, _error = admin_service.save_lesson(lesson_id, payload)
        flash(i18n.t("admin_saved") if ok else i18n.t("admin_save_failed"),
              "ok" if ok else "error")
        if ok:
            _log(
                "content.lesson_save",
                "lesson",
                lesson_id,
                {
                    "slug": payload.get("slug"),
                    "duration_min": payload.get("duration_min"),
                    "content_status": payload.get("content_status"),
                },
            )
        return redirect(url_for("admin.lesson_edit", lesson_id=lesson_id))

    lesson = admin_service.get_lesson(lesson_id)
    if lesson is None:
        if admin_service.db_reachable():
            abort(404)
        lesson = _empty_lesson(lesson_id)
    return render_template("admin/lesson_edit.html", lesson=lesson, **_shell())


@bp.route("/admin/quiz/<lesson_id>/edit", methods=["GET", "POST"])
@require_platform_admin
def quiz_edit(lesson_id: str):
    lesson = admin_service.get_lesson(lesson_id)
    if lesson is None and admin_service.db_reachable():
        abort(404)

    draft: list[dict] = []
    if request.method == "POST":
        action = (request.form.get("action") or "save").strip()
        draft = build_quiz_draft(request.form)
        if action == "save":
            ok, _error = admin_service.save_quiz(lesson_id, draft)
            flash(i18n.t("admin_saved") if ok else i18n.t("admin_save_failed"),
                  "ok" if ok else "error")
            if ok:
                _log(
                    "content.quiz_save",
                    "lesson",
                    lesson_id,
                    {"questions": len(draft)},
                )
            return redirect(url_for("admin.quiz_edit", lesson_id=lesson_id))
        draft = _apply_action(action, draft)
    else:
        draft = admin_service.get_quiz(lesson_id)

    if not draft:
        draft = [admin_service.blank_question(0)]
    return render_template(
        "admin/quiz_edit.html",
        lesson=lesson or _empty_lesson(lesson_id),
        draft=draft,
        **_shell(),
    )


@bp.get("/admin/translations")
@require_platform_admin
def translations():
    rows = admin_service.translation_status()
    lang_filter = (request.args.get("lang") or "").strip()
    if lang_filter not in LANGS:
        lang_filter = ""
    if lang_filter:
        rows = [row for row in rows if lang_filter in row["missing"]]
    missing = [row for row in rows if row["missing"]]
    return render_template(
        "admin/translations.html",
        rows=rows,
        missing=missing,
        lang_filter=lang_filter,
        **_shell(),
    )


# =====================================================================
# ADMIN: PËRDORUESIT, CERTIFIKATAT, PROVIMET, MESAZHET
# =====================================================================

@bp.get("/admin/users")
@require_platform_admin
def users():
    query = (request.args.get("q") or "").strip()
    rows = admin_ops.list_users(query)
    return render_template(
        "admin/users.html",
        rows=rows,
        query=query,
        stats=admin_ops.stats(),
        **_shell(),
    )


@bp.post("/admin/users/<user_id>/suspend")
@require_platform_admin
def user_suspend(user_id: str):
    reason = (request.form.get("reason") or "").strip()
    admin_ops.set_user_suspended(user_id, True, reason)
    _log("user.suspend", "user", user_id, {"reason": reason})
    return redirect(url_for("admin.users"))


@bp.post("/admin/users/<user_id>/activate")
@require_platform_admin
def user_activate(user_id: str):
    admin_ops.set_user_suspended(user_id, False)
    _log("user.activate", "user", user_id)
    return redirect(url_for("admin.users"))


@bp.post("/admin/users/<user_id>/role")
@require_platform_admin
def user_role(user_id: str):
    role = (request.form.get("role") or "").strip()
    admin_ops.set_user_role(user_id, role)
    _log("user.role", "user", user_id, {"role": role})
    return redirect(url_for("admin.users"))


@bp.get("/admin/organizations")
@require_platform_admin
def organizations():
    rows = admin_ops.list_orgs()
    codes: dict = {}
    for row in rows:
        codes[row.get("id")] = admin_ops.list_join_codes(row.get("id"))
    return render_template(
        "admin/organizations.html",
        rows=rows,
        codes=codes,
        stats=admin_ops.stats(),
        platform=admin_ops.platform_stats(),
        **_shell(),
    )


@bp.post("/admin/organizations")
@require_platform_admin
def organization_create():
    payload = {
        "name": request.form.get("name") or "",
        "slug": request.form.get("slug") or "",
        "country": request.form.get("country") or "",
        "seats_total": request.form.get("seats_total") or 0,
        "invoice_email": request.form.get("invoice_email") or "",
        "is_sponsor": bool(request.form.get("is_sponsor")),
    }
    ok, result = admin_ops.create_org(payload)
    if ok:
        flash(i18n.t("admin_org_created"), "ok")
        _log(
            "org.create",
            "organization",
            result.get("id") if isinstance(result, dict) else "",
            {"name": payload.get("name"), "seats_total": payload.get("seats_total")},
        )
    else:
        flash(i18n.t(f"admin_org_error_{result}"), "error")
    return redirect(url_for("admin.organizations"))


@bp.post("/admin/organizations/<org_id>/update")
@require_platform_admin
def organization_update(org_id: str):
    payload = {
        "name": request.form.get("name") or "",
        "country": request.form.get("country") or "",
        "seats_total": request.form.get("seats_total") or 0,
        "invoice_email": request.form.get("invoice_email") or "",
        "is_sponsor": bool(request.form.get("is_sponsor")),
    }
    admin_ops.update_org(org_id, payload)
    flash(i18n.t("admin_saved"), "ok")
    _log("org.update", "organization", org_id, {"name": payload.get("name")})
    return redirect(url_for("admin.organizations"))


@bp.post("/admin/organizations/<org_id>/code")
@require_platform_admin
def organization_code(org_id: str):
    try:
        quantity = int(request.form.get("quantity") or 25)
    except (TypeError, ValueError):
        quantity = 25
    ok, code = admin_ops.create_join_code(org_id, quantity)
    if ok:
        flash(i18n.t("admin_org_code_created", code=code), "ok")
        _log("org.join_code", "organization", org_id, {"quantity": quantity, "code": code})
    else:
        flash(i18n.t("admin_org_error_insert_failed"), "error")
    return redirect(url_for("admin.organizations"))


@bp.post("/admin/organizations/<org_id>/member")
@require_platform_admin
def organization_member(org_id: str):
    email = (request.form.get("email") or "").strip().lower()
    user = admin_ops.find_user_by_email(email)
    if not user:
        flash(i18n.t("admin_org_user_not_found"), "error")
        return redirect(url_for("admin.organizations"))
    admin_ops.assign_user_org(user.get("id"), org_id)
    flash(i18n.t("admin_org_member_added", name=user.get("full_name") or email), "ok")
    _log("org.member_add", "organization", org_id, {"email": email, "user_id": user.get("id")})
    return redirect(url_for("admin.organizations"))


@bp.post("/admin/organizations/<org_id>/account")
@require_platform_admin
def organization_account(org_id: str):
    """Krijon një llogari për organizatën (p.sh. për menaxherin e saj)."""
    email = (request.form.get("email") or "").strip()
    full_name = (request.form.get("full_name") or "").strip()
    password = (request.form.get("password") or "").strip()
    role = (request.form.get("role") or "org_admin").strip()
    if not password:
        password = admin_ops.make_password(12)
    ok, result = admin_ops.create_user_account(
        email, password, full_name, org_id=org_id, role=role
    )
    if ok:
        flash(i18n.t("admin_org_account_created", email=email, password=password), "ok")
        _log(
            "org.account_create",
            "organization",
            org_id,
            {"email": email, "role": role},
        )
    else:
        flash(i18n.t(f"admin_org_error_{result}"), "error")
    return redirect(url_for("admin.organizations"))


@bp.get("/admin/password-resets")
@require_platform_admin
def password_resets():
    """Kërkesat për rivendosje të fjalëkalimit (nga /forgot-password)."""
    from services import password_reset as reset_service

    status = (request.args.get("status") or "").strip()
    rows = reset_service.list_requests(status)
    return render_template(
        "admin/password_resets.html",
        rows=rows,
        status=status,
        stats=admin_ops.stats(),
        platform=admin_ops.platform_stats(),
        **_shell(),
    )


@bp.post("/admin/password-resets/<request_id>/send")
@require_platform_admin
def password_reset_send(request_id: str):
    """Gjen linkun dhe e dërgon (me email ose manualisht)."""
    from services import password_reset as reset_service
    from services.auth import current_user
    from services.http_security import current_public_url

    user = current_user() or {}
    ok, result = reset_service.send_link(
        request_id, user.get("id", ""), current_public_url()
    )
    if ok:
        _log("password_reset.send", "password_reset", request_id, {"via": "supabase" if result.startswith("supabase|") else "manual"})
    if ok and result.startswith("supabase|"):
        link = result.split("|", 1)[1]
        flash(i18n.t("admin_reset_email_sent", link=link), "ok")
    elif ok:
        flash(i18n.t("admin_reset_link_ready", link=result), "ok")
    else:
        flash(i18n.t(f"admin_reset_error_{result}"), "error")
    return redirect(url_for("admin.password_resets"))


@bp.post("/admin/password-resets/<request_id>/cancel")
@require_platform_admin
def password_reset_cancel(request_id: str):
    from services import password_reset as reset_service

    reset_service.cancel(request_id)
    flash(i18n.t("admin_reset_cancelled"), "ok")
    _log("password_reset.cancel", "password_reset", request_id)
    return redirect(url_for("admin.password_resets"))


@bp.get("/admin/certificates")
@require_platform_admin
def certificates():
    status = (request.args.get("status") or "").strip()
    query = (request.args.get("q") or "").strip()
    rows = admin_ops.list_certificates(status, query)
    return render_template(
        "admin/certificates.html",
        rows=rows,
        status=status,
        query=query,
        stats=admin_ops.stats(),
        **_shell(),
    )


@bp.post("/admin/certificates/<cert_id>/status")
@require_platform_admin
def certificate_status(cert_id: str):
    status = (request.form.get("status") or "").strip()
    reason = (request.form.get("reason") or "").strip()
    admin_ops.set_certificate_status(cert_id, status, reason)
    _log("certificate.status", "certificate", cert_id, {"status": status, "reason": reason})
    return redirect(url_for("admin.certificates"))


@bp.get("/admin/exams")
@require_platform_admin
def exams():
    status = (request.args.get("status") or "").strip()
    rows = admin_ops.list_exams(status)
    return render_template(
        "admin/exams.html",
        rows=rows,
        status=status,
        stats=admin_ops.stats(),
        **_shell(),
    )


@bp.get("/admin/exams/<attempt_id>")
@require_platform_admin
def exam_detail(attempt_id: str):
    attempt = admin_ops.exam_detail(attempt_id)
    if not attempt:
        abort(404)
    return render_template(
        "admin/exam_detail.html",
        attempt=attempt,
        stats=admin_ops.stats(),
        **_shell(),
    )


@bp.post("/admin/exams/<attempt_id>/review")
@require_platform_admin
def exam_review(attempt_id: str):
    action = (request.form.get("action") or "").strip()
    note = (request.form.get("note") or "").strip()
    admin_ops.review_exam(attempt_id, action == "approve", note)
    _log("exam.review", "exam_attempt", attempt_id, {"approve": action == "approve", "note": note})
    return redirect(url_for("admin.exam_detail", attempt_id=attempt_id))


@bp.get("/admin/messages")
@require_platform_admin
def messages():
    status = (request.args.get("status") or "").strip()
    rows = admin_ops.list_messages(status)
    return render_template(
        "admin/messages.html",
        rows=rows,
        status=status,
        stats=admin_ops.stats(),
        **_shell(),
    )


@bp.get("/admin/messages/<message_id>")
@require_platform_admin
def message_detail(message_id: str):
    row = admin_ops.message_detail(message_id)
    if not row:
        abort(404)
    return render_template(
        "admin/message_detail.html",
        message=row,
        stats=admin_ops.stats(),
        **_shell(),
    )


@bp.post("/admin/messages/<message_id>/reply")
@require_platform_admin
def message_reply(message_id: str):
    reply = (request.form.get("reply") or "").strip()
    action = (request.form.get("action") or "reply").strip()
    if action == "spam":
        admin_ops.set_message_status(message_id, "spam")
    elif action == "resolve":
        admin_ops.set_message_status(message_id, "resolved", reply)
    else:
        admin_ops.set_message_status(message_id, "in_progress", reply)
    _log("message.status", "message", message_id, {"status": action, "reply": reply[:200]})
    return redirect(url_for("admin.message_detail", message_id=message_id))


# =====================================================================
# ADMIN: AUDIT TRAIL
# =====================================================================

@bp.get("/admin/audit")
@require_platform_admin
def audit_log():
    """Regjistri i veprimeve (hash-chain) — i nevojishem per audit B2B."""
    action = (request.args.get("action") or "").strip()
    limit = 200
    rows = audit.list_events(limit=limit, action=action)
    chain = audit.verify_chain()
    return render_template(
        "admin/audit.html",
        rows=rows,
        chain=chain,
        action_filter=action,
        actions=audit.ACTIONS,
        total=audit.count_events(),
        **_shell(),
    )
