"""Klienti Supabase — i vetëm nga serveri (asnjë çelës nuk del kahë browser-i)."""
from __future__ import annotations

from typing import Optional

from flask import current_app

_client = None
_service_client = None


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


def is_configured() -> bool:
    return bool(current_app.config.get("SUPABASE_URL")) and bool(
        current_app.config.get("SUPABASE_ANON_KEY")
    )


def reset_clients() -> None:
    """Për testet — pastron cache-në e klientëve."""
    global _client, _service_client
    _client = None
    _service_client = None
