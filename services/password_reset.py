"""Sirota — rivendosja e fjalëkalimit (forgot password).

Rryma:
  1. Përdoruesi POSTon email-in te /forgot-password → kërkesë te tabela
     `password_resets` (status='pending').
  2. Admini e sheh te /admin/password-resets (me shenjë nëse email-i është
     i regjistruar) → dërgon linkun (email-i vjen nga Supabase).
  3. Përdoruesi hap /reset-password?token=... → vendos fjalëkalimin e ri →
   serveri e ndryshon me Admin API (service key).

Mesim: email-i i rivendosjes dergohet nga SUPABASE (reset_password_for_email) -
nuk perdoret email-i i administratorit. Tokeni i rikuperimit vjen ne fragmentin
e URL-se (#access_token=...) dhe perdoret si Bearer per PATCH /auth/v1/user.
Nese Supabase deshton, kthehet nje token i yne qe admini e kopion manualisht.
"""
from __future__ import annotations

import secrets
from datetime import datetime, timedelta, timezone
from typing import Optional

from flask import current_app

from services.supabase_client import get_service_client

TOKEN_TTL_HOURS = 48
MIN_PASSWORD_LENGTH = 8


def _client():
    return get_service_client()


def _now() -> datetime:
    return datetime.now(timezone.utc)


def find_user_by_email(email: str) -> Optional[dict]:
    """Profili i përdoruesit me këtë email (jo 'jo i regjistruar')."""
    client = _client()
    email = (email or "").strip().lower()
    if not client or not email:
        return None
    try:
        response = (
            client.table("profiles")
            .select("id, email, full_name, role, organization_id, is_suspended")
            .eq("email", email)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    return rows[0] if rows else None


def send_reset_email(email: str, base_url: str = "") -> bool:
    """Dërgon email-in e rivendosjes NGA SUPABASE (jo nga email-i i administratorit).

    Supabase e dërgon vetë; ne vetëm e thërrasim. Kthen True nëse u pranoi
    kërkesën (email-i del brenda pak minutash).
    """
    client = _client()
    email = (email or "").strip().lower()
    if not client or not email:
        return False
    redirect_to = f"{(base_url or '').rstrip('/')}/reset-password"
    try:
        client.auth.reset_password_for_email(email, {"redirect_to": redirect_to})
    except Exception as exc:  # noqa: BLE001
        current_app.logger.warning("password_reset: email-i i Supabase deshtoi (%s)", exc)
        return False
    return True


def request_reset(email: str, note: str = "", base_url: str = "") -> tuple[bool, Optional[dict]]:
    """Krijon kërkesën DHE e dërgon email-in automatikisht nga Supabase.

    Kthen (u_regjistrua, rreshti). Rreshti ka status='sent' nëse email-i u dërgua.
    """
    client = _client()
    if not client:
        return False, None
    email = (email or "").strip().lower()
    if not email or "@" not in email:
        return False, None
    user = find_user_by_email(email)
    row = {
        "email": email,
        "user_id": (user or {}).get("id"),
        "status": "pending",
        "note": note or None,
    }
    try:
        response = client.table("password_resets").insert(row).execute()
        rows = getattr(response, "data", None) or []
    except Exception as exc:  # noqa: BLE001
        current_app.logger.warning("password_reset: request failed (%s)", exc)
        return False, None
    created = rows[0] if rows else {"email": email}
    created["registered"] = bool(user)
    created["user"] = user
    if user:
        # Email-i dërgohet AUTOMATIKISHT nga Supabase — pa ndërhyrje të adminit.
        if send_reset_email(email, base_url):
            try:
                client.table("password_resets").update(
                    {"status": "sent", "sent_at": _now().isoformat()}
                ).eq("id", created.get("id")).execute()
                created["status"] = "sent"
                created["sent_at"] = _now().isoformat()
            except Exception:
                pass
    return True, created


def list_requests(status: str = "", limit: int = 100) -> list[dict]:
    """Të gjitha kërkesat (për panelin admin) + nëse email-i është i regjistruar."""
    client = _client()
    if not client:
        return []
    try:
        query = client.table("password_resets").select(
            "id, email, user_id, status, requested_at, sent_at, completed_at, expires_at, note"
        )
        if status:
            query = query.eq("status", status)
        response = query.order("requested_at", desc=True).limit(limit).execute()
        rows = getattr(response, "data", None) or []
    except Exception:
        return []
    for row in rows:
        user = find_user_by_email(row.get("email") or "")
        row["registered"] = bool(user)
        row["user"] = user or {}
    return rows


def get_request(request_id: str) -> Optional[dict]:
    client = _client()
    if not client or not request_id:
        return None
    try:
        response = (
            client.table("password_resets")
            .select("id, email, user_id, status, requested_at, sent_at, expires_at, note")
            .eq("id", request_id)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    return rows[0] if rows else None


def send_link(request_id: str, admin_id: str = "", base_url: str = "") -> tuple[bool, str]:
    """Dërgon përsëri emailin (nga Supabase) + krijon link fallback për dërgim manual.

    Kthen (ok, rezultati):
      "supabase|<link>"  → email-i u dërgua nga Supabase; linku është fallback-i
      "<link>"            → Supabase dështoi; admini e dërgon manualisht

    Mësim: tokeni i rikuperimit nga Supabase vjen në fragmentin e URL-së
    (#access_token=...), prandaj krijojmë gjithmonë edhe një token të
    vetin (fallback) që admini ta dërgojë manualisht nëse email-i nuk arrin.
    """
    client = _client()
    if not client:
        return False, "db_missing"
    row = get_request(request_id)
    if not row:
        return False, "not_found"
    email = (row.get("email") or "").strip().lower()
    user = find_user_by_email(email)
    if not user:
        return False, "not_registered"

    # 1) token fallback (gjithmonë) — linku që admini mund ta dërgojë manualisht
    token = secrets.token_urlsafe(32)
    expires = (_now() + timedelta(hours=TOKEN_TTL_HOURS)).isoformat()
    try:
        client.table("password_resets").update(
            {
                "token": token,
                "status": "sent",
                "sent_at": _now().isoformat(),
                "expires_at": expires,
                "sent_by": admin_id or None,
            }
        ).eq("id", request_id).execute()
    except Exception as exc:  # noqa: BLE001
        current_app.logger.warning("password_reset: update failed (%s)", exc)
        return False, "update_failed"

    # 2) email-i nga Supabase (redirect_to duhet të jetë në allow-list)
    sent = send_reset_email(email, base_url)

    link = base_url.rstrip("/") + "/reset-password?" + "token=" + token
    return True, ("supabase|" + link) if sent else link


def set_password_with_recovery_token(token: str, password: str) -> bool:
    """Ndryshon fjalekalimin me token-in e rikuperimit nga Supabase (PATCH /auth/v1/user).

    Mesim: tokeni i rikuperimit vjen ne URL-fragment (#access_token=...) dhe
    mund te perdoret direkt si Bearer - nuk nevojitet SDK-ja e JS.
    """
    import json
    import urllib.error
    import urllib.request

    from flask import current_app

    url = (current_app.config.get("SUPABASE_URL") or "").rstrip("/")
    anon = current_app.config.get("SUPABASE_ANON_KEY") or ""
    if not url or not anon or not token:
        return False
    if len(password or "") < MIN_PASSWORD_LENGTH:
        return False
    data = json.dumps({"password": password}).encode()
    req = urllib.request.Request(
        f"{url}/auth/v1/user",
        method="PATCH",
        data=data,
        headers={
            "apikey": anon,
            "Authorization": f"Bearer {token}",
            "Content-Type": "application/json",
        },
    )
    try:
        with urllib.request.urlopen(req, timeout=60) as response:
            return response.status in (200, 204)
    except urllib.error.HTTPError as exc:  # noqa: BLE001
        current_app.logger.warning("password_reset: recovery token u refuzua (%s)", exc.code)
        return False
    except Exception as exc:  # noqa: BLE001
        current_app.logger.warning("password_reset: recovery deshtoi (%s)", exc)
        return False


def get_by_token(token: str) -> Optional[dict]:
    client = _client()
    if not client or not token:
        return None
    try:
        response = (
            client.table("password_resets")
            .select("id, email, user_id, status, expires_at")
            .eq("token", token)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    if not rows:
        return None
    row = rows[0]
    if row.get("status") not in ("sent",):
        return None
    expires = row.get("expires_at")
    if expires:
        try:
            deadline = datetime.fromisoformat(str(expires).replace("Z", "+00:00"))
            if deadline.tzinfo is None:
                deadline = deadline.replace(tzinfo=timezone.utc)
            if deadline < _now():
                return None
        except ValueError:
            pass
    return row


def set_password(user_id: str, password: str) -> bool:
    """Ndryshon fjalëkalimin me Supabase Admin API (asgjë tjetër nuk preket)."""
    client = _client()
    if not client or not user_id:
        return False
    if len(password or "") < MIN_PASSWORD_LENGTH:
        return False
    try:
        client.auth.admin.update_user_by_id(user_id, {"password": password})
    except Exception as exc:  # noqa: BLE001
        current_app.logger.warning("password_reset: update_user failed (%s)", exc)
        return False
    return True


def complete(token: str, user_id: str) -> bool:
    client = _client()
    if not client:
        return False
    try:
        client.table("password_resets").update(
            {"status": "done", "completed_at": _now().isoformat(), "token": None}
        ).eq("token", token).execute()
    except Exception:
        return False
    return True


def cancel(request_id: str) -> bool:
    client = _client()
    if not client:
        return False
    try:
        client.table("password_resets").update({"status": "cancelled"}).eq("id", request_id).execute()
    except Exception:
        return False
    return True
