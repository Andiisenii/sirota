"""Rrugët e autentikimit: hyrje, regjistrim, dalje."""
from __future__ import annotations

from flask import Blueprint, flash, redirect, render_template, request, session, url_for

import i18n
from services import auth

bp = Blueprint("auth", __name__)

ERROR_KEYS = {
    "auth_invalid": "auth_error_login",
    "auth_unavailable": "auth_service_unavailable",
    "auth_error": "auth_error_register",
    "auth_confirm_email": "auth_confirm_email",
    "auth_email_exists": "auth_email_exists",
}


def _safe_next(candidate: str | None) -> str:
    if not candidate:
        return url_for("public.index")
    if not candidate.startswith("/") or candidate.startswith("//"):
        return url_for("public.index")
    return candidate


@bp.get("/login")
def login():
    if auth.current_user():
        # Të hynë tashmë → drejtohu te paneli i tij (jo në homepage).
        return redirect(url_for(auth.dashboard_route(auth.current_role())))
    return render_template("login.html", next=request.args.get("next", ""))


@bp.post("/login")
def login_post():
    email = (request.form.get("email") or "").strip().lower()
    password = request.form.get("password") or ""
    ok, error = auth.sign_in(email, password)
    if not ok:
        flash(i18n.t(ERROR_KEYS.get(error, "auth_error_login")), "error")
        return redirect(url_for("auth.login", next=request.form.get("next", "")))
    target = (request.form.get("next") or "").strip()
    if not target:
        # Ku e çel sipër rolit: admini i platformës → paneli, org_admin → paneli
        # i organizatës, trajnuesi → zona e mësimit.
        target = url_for(auth.dashboard_route(auth.current_role()))
    return redirect(_safe_next(target))


@bp.get("/register")
def register():
    if auth.current_user():
        # I regjistruar tashmë → mos e kthe në homepage, shko te paneli.
        return redirect(url_for(auth.dashboard_route(auth.current_role())))
    return render_template("register.html")


@bp.post("/register")
def register_post():
    email = (request.form.get("email") or "").strip().lower()
    password = request.form.get("password") or ""
    full_name = (request.form.get("full_name") or "").strip()
    organization = (request.form.get("organization") or "").strip()
    join_code = (request.form.get("join_code") or "").strip()
    if len(password) < 8:
        flash(i18n.t("field_password_hint"), "error")
        return redirect(url_for("auth.register"))
    ok, error = auth.sign_up(email, password, full_name, organization)
    if not ok:
        flash(i18n.t(ERROR_KEYS.get(error, "auth_error_register")), "error")
        return redirect(url_for("auth.register"))
    if join_code:
        # Bashkohet me organizatën (nëse kodi është i vlefshëm).
        from services import org_service
        from services.auth import current_user

        user = current_user()
        if user:
            org_service.join_with_code(join_code, user["id"])
    flash(i18n.t("auth_registered"), "ok")
    return redirect(url_for("learner.dashboard"))


@bp.get("/forgot-password")
def forgot_password():
    if auth.current_user():
        return redirect(url_for(auth.dashboard_route(auth.current_role())))
    return render_template("forgot_password.html", email="")


@bp.post("/forgot-password")
def forgot_password_post():
    """Kërkesë për rivendosje fjalëkalimi — shfaqet te admini."""
    email = (request.form.get("email") or "").strip().lower()
    if not email or "@" not in email:
        flash(i18n.t("forgot_email_invalid"), "error")
        return redirect(url_for("auth.forgot_password"))
    from services import password_reset
    from services.http_security import current_public_url

    # Kërkesa regjistrohet DHE email-i dërgohet AUTOMATIKISHT nga Supabase
    # (vetëm nëse email-i është i regjistruar).
    _, created = password_reset.request_reset(email, base_url=current_public_url())
    if created and created.get("registered"):
        flash(i18n.t("forgot_request_sent"), "ok")
    else:
        # Mesazh i njëjtë gjithmonë (nuk zbulosh nëse email-i ekziston).
        flash(i18n.t("forgot_request_sent"), "ok")
    return redirect(url_for("auth.login"))


@bp.get("/reset-password")
def reset_password():
    raw = (request.args.get("token") or "").strip()
    from services import password_reset

    row = password_reset.get_by_token(raw) if raw else None
    # Pa 'token' ne query -> mund te jete link Supabase (tokeni vjen ne
    # fragmentin #) -> forma mbetet e dukshme dhe JS e ploteson.
    return render_template(
        "reset_password.html",
        token=raw,
        invalid=bool(raw) and not row,
        email=(row or {}).get("email") or "",
    )


@bp.post("/reset-password")
def reset_password_post():
    raw = (request.form.get("token") or "").strip()
    recovery = (request.form.get("supabase_token") or "").strip()
    password = request.form.get("password") or ""
    repeat = request.form.get("password_repeat") or ""
    from services import password_reset

    if recovery:
        # Link nga email-i i Supabase-it: tokeni i rikuperimit si Bearer.
        if password != repeat:
            flash(i18n.t("reset_password_mismatch"), "error")
            return redirect(url_for("auth.reset_password"))
        if len(password) < 8:
            flash(i18n.t("field_password_hint"), "error")
            return redirect(url_for("auth.reset_password"))
        if not password_reset.set_password_with_recovery_token(recovery, password):
            flash(i18n.t("reset_failed"), "error")
            return redirect(url_for("auth.forgot_password"))
        flash(i18n.t("reset_done"), "ok")
        return redirect(url_for("auth.login"))

    row = password_reset.get_by_token(raw)
    if not row:
        flash(i18n.t("reset_link_invalid"), "error")
        return redirect(url_for("auth.forgot_password"))
    if password != repeat:
        flash(i18n.t("reset_password_mismatch"), "error")
        return redirect(url_for("auth.reset_password", token=raw))
    if len(password) < 8:
        flash(i18n.t("field_password_hint"), "error")
        return redirect(url_for("auth.reset_password", token=raw))
    if not password_reset.set_password(row.get("user_id"), password):
        flash(i18n.t("reset_failed"), "error")
        return redirect(url_for("auth.reset_password", token=raw))
    password_reset.complete(raw, row.get("user_id"))
    flash(i18n.t("reset_done"), "ok")
    return redirect(url_for("auth.login"))


@bp.post("/logout")
def logout():
    auth.logout()
    return redirect(url_for("public.index"))
