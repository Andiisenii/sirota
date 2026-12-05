"""Sirota — autentikimi (Supabase Auth) + rolet.

Sesioni mbahet në cookie-në e nënshkruar të Flask-it (httpOnly). Çdo përdorues ka
rolin: learner | org_admin | platform_admin.
"""
from __future__ import annotations

import time
from functools import wraps
from typing import Any, Callable, Optional

from flask import g, redirect, request, session, url_for

from services.supabase_client import get_client, is_configured

ROLES = ("learner", "org_admin", "platform_admin")


# ------------------------------------------------------------------ sesioni
def _client():
    return get_client()


def is_configured() -> bool:
    return is_configured()


def _auth_parts(response) -> tuple:
    """(user, access_token, refresh_token) nga përgjigja e Supabase Auth.

    supabase-py ka dy forma: e vjetër `response.access_token` dhe e re
    `response.session.access_token` (v2.34+). Pa këtë, hyrja dështonhej heshturërisht.
    """
    session = getattr(response, "session", None)
    user = getattr(response, "user", None) or (getattr(session, "user", None) if session else None)
    access = getattr(response, "access_token", None) or (
        getattr(session, "access_token", None) if session else None
    )
    refresh = getattr(response, "refresh_token", None) or (
        getattr(session, "refresh_token", None) if session else None
    )
    return user, access, refresh


def _error_code(exc: Exception) -> str:
    """Kodi i gabimit nga Supabase (p.sh. 'email_not_confirmed').

    Mësim: pa konfirmim email-i, hyrja jep "Invalid login credentials" — i njëjtë
    si fjalëkalim i gabuar → përdoruesi mendon se llogaria nuk ekziston.
    """
    text = str(exc).lower()
    for attr in ("code", "name", "message"):
        value = str(getattr(exc, attr, "") or "").lower()
        text += " " + value
    if "email_not_confirmed" in text or "not confirmed" in text or "email not confirmed" in text:
        return "auth_confirm_email"
    if "already registered" in text or "already been registered" in text or "already exists" in text:
        return "auth_email_exists"
    return ""


def sign_in(email: str, password: str) -> tuple[bool, str]:
    """Kthen (ok, mesazh_gabimi)."""
    client = _client()
    if not client:
        return False, "auth_unavailable"
    try:
        response = client.auth.sign_in_with_password({"email": email, "password": password})
    except Exception as exc:  # noqa: BLE001
        return False, _error_code(exc) or "auth_invalid"
    user, access, refresh = _auth_parts(response)
    if not user or not access:
        return False, "auth_invalid"
    _store(user, access, refresh)
    return True, ""


def sign_up(email: str, password: str, full_name: str, organization: Optional[str] = None) -> tuple[bool, str]:
    """Regjistrim + krijim i rreshtit në profiles."""
    client = _client()
    if not client:
        return False, "auth_unavailable"
    meta = {"full_name": full_name or "", "locale": "sq"}
    if organization:
        meta["organization_name"] = organization
    try:
        response = client.auth.sign_up(
            {"email": email, "password": password, "options": {"data": meta}}
        )
    except Exception as exc:  # noqa: BLE001
        return False, _error_code(exc) or "auth_error"
    user, access, refresh = _auth_parts(response)
    if not user:
        # Llogaria u krijua, por kërkohet konfirmim i email-it (pa SMTP të konfiguruar).
        return False, "auth_confirm_email"
    _create_profile(user, full_name, organization)
    if access:
        _store(user, access, refresh)
    return True, ""


def dashboard_route(role: str) -> str:
    """Ku e çel përdoruesi pas hyrjes (sipër rolit)."""
    if role == "platform_admin":
        return "admin.dashboard"
    if role == "org_admin":
        return "org.dashboard"
    return "learner.dashboard"


def _create_profile(user: Any, full_name: str, organization: Optional[str]) -> None:
    """Krijon rreshtin në profiles (id = auth.users.id)."""
    client = _client()
    if not client:
        return
    user_id = getattr(user, "id", None)
    if not user_id:
        return
    try:
        client.table("profiles").insert(
            {
                "id": user_id,
                "full_name": full_name or "",
                "email": getattr(user, "email", ""),
                "role": "learner",
                "locale": "sq",
            }
        ).execute()
    except Exception:
        pass


def _store(user: Any, access: str, refresh: Optional[str]) -> None:
    session["access_token"] = access
    if refresh:
        session["refresh_token"] = refresh
    session["user"] = {
        "id": getattr(user, "id", ""),
        "email": getattr(user, "email", ""),
        "full_name": (getattr(user, "user_metadata", {}) or {}).get("full_name", ""),
    }
    session["expires_at"] = time.time() + 3600
    session.permanent = True


def current_user() -> Optional[dict]:
    """Përdoruesi i identifikuar (ose None)."""
    user = session.get("user")
    if not user:
        return None
    expires = session.get("expires_at", 0)
    if expires and expires < time.time():
        if not _refresh():
            session.clear()
            return None
    return user


def _refresh() -> bool:
    client = _client()
    refresh = session.get("refresh_token")
    if not client or not refresh:
        return False
    try:
        response = client.auth.refresh_session({"refresh_token": refresh})
    except Exception:
        return False
    access = getattr(response, "access_token", None)
    user = getattr(response, "user", None)
    if not access:
        return False
    session["access_token"] = access
    if getattr(response, "refresh_token", None):
        session["refresh_token"] = response.refresh_token
    if user:
        session["user"] = {
            "id": getattr(user, "id", session.get("user", {}).get("id", "")),
            "email": getattr(user, "email", session.get("user", {}).get("email", "")),
            "full_name": (getattr(user, "user_metadata", {}) or {}).get(
                "full_name", session.get("user", {}).get("full_name", "")
            ),
        }
    session["expires_at"] = time.time() + 3600
    return True


def logout() -> None:
    client = _client()
    if client:
        try:
            client.auth.sign_out()
        except Exception:
            pass
    session.clear()


def current_role() -> str:
    """Roli i përdoruesit (nga profiles në DB; 'learner' nëse s'ka)."""
    user = current_user()
    if not user:
        return ""
    cached = session.get("role")
    if cached:
        return cached
    client = _client()
    role = "learner"
    if client:
        try:
            response = (
                client.table("profiles")
                .select("role")
                .eq("id", user["id"])
                .limit(1)
                .execute()
            )
            data = getattr(response, "data", None) or []
            if data:
                role = data[0].get("role") or "learner"
        except Exception:
            role = "learner"
    session["role"] = role
    return role


def is_platform_admin() -> bool:
    return current_role() == "platform_admin"


# ------------------------------------------------------------------ dekoratorët
def login_required(view: Callable) -> Callable:
    @wraps(view)
    def wrapper(*args, **kwargs):
        if not current_user():
            return redirect(url_for("auth.login", next=request.path))
        return view(*args, **kwargs)

    return wrapper


def require_role(*roles: str) -> Callable:
    def decorator(view: Callable) -> Callable:
        @wraps(view)
        def wrapper(*args, **kwargs):
            role = current_role()
            if role not in roles:
                return redirect(url_for("public.index"))
            return view(*args, **kwargs)

        return wrapper

    return decorator
