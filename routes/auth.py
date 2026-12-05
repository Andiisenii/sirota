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
        return redirect(url_for("public.index"))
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
        return redirect(url_for("public.index"))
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


@bp.post("/logout")
def logout():
    auth.logout()
    return redirect(url_for("public.index"))
