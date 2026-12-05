"""Klienti Supabase — i vetëm nga serveri (asnjë çelës nuk del kahë browser-i)."""
from __future__ import annotations

from typing import Optional

from flask import current_app, session

_client = None
_service_client = None
_user_client = None
_user_client_token = None


def _make(key: str):
    if not key:
        return None
    try:
        from supabase import create_client
    except ImportError:  # pragma: no cover - paketë e munguar
        return None
    url = current_app.config.get("SUPABASE_URL")
    if not url:
        return None
    try:
        return create_client(url, key)
    except Exception:  # pragma: no cover - konfigurim i gabuar
        return None


def get_client():
    """Klienti me çelësin anon (anon key) — për operacione të përdoruesit."""
    global _client
    if _client is None:
        _client = _make(current_app.config.get("SUPABASE_ANON_KEY"))
    return _client


def get_service_client():
    """Klienti me çelësin e shërbimit — vetëm nga serveri (admin)."""
    global _service_client
    if _service_client is None:
        _service_client = _make(current_app.config.get("SUPABASE_SERVICE_KEY"))
    return _service_client


def get_user_client():
    """Klienti me çelësin anon + token-in e përdoruesit → RLS vepron si 'portë' e vërtetë.

    Arsyeja: service key e shmang RLS-in, ndaj operacionet e përdoruesit
    (lesson_progress, quiz_attempts, certificates) duhet të kalojnë me JWT-në
    e tij — atëherë politikat `auth.uid()` mbrojnë të dhënat përkatëse.

    Nëse s'ka sesion (përdorues i paidentifikuar), kthehet service client —
    përmbajtja publike dhe progresi i përkohshëm duhet të punojnë edhe pa login.
    """
    global _user_client, _user_client_token
    token = session.get("access_token")
    if not token:
        return get_service_client()
    if _user_client is not None and _user_client_token == token:
        return _user_client
    client = _make(current_app.config.get("SUPABASE_ANON_KEY"))
    if client is None:
        return get_service_client()
    try:
        client.auth.set_session(token, session.get("refresh_token") or "")
    except Exception:  # token i pavlefshëm/ekspiruar → rikthehu te service key
        return get_service_client()
    _user_client = client
    _user_client_token = token
    return client


def is_configured() -> bool:
    return bool(current_app.config.get("SUPABASE_URL")) and bool(
        current_app.config.get("SUPABASE_ANON_KEY")
    )


def as_list(value) -> list:
    """PostgREST kthen dict për embed many-to-one (p.sh. 'modules') dhe list për one-to-many."""
    if value is None:
        return []
    if isinstance(value, dict):
        return [value]
    if isinstance(value, (list, tuple)):
        return list(value)
    return [value]


def reset_clients() -> None:
    """Për testet — pastron cache-në e klientëve."""
    global _client, _service_client, _user_client, _user_client_token
    _client = None
    _service_client = None
    _user_client = None
    _user_client_token = None
