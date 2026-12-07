"""Audit trail me hash-chain — regjistron çdo veprim të ndjeshëm.

Pse: platforma shërben B2B (MKD-CIRT dhe organizata të tjera). Kërkesat e
tyre tipike janë "kush bëri çfarë dhe kur" — prandaj tabela `audit_events`
ekziston në skemë, por deri tani askush nuk shkruante në të.

Dizajni:
  * çdo rresht ka `prev_hash` (hash-i i rreshtit paraues) dhe `hash`
  * hash-i llogaritet si SHA-256(prev_hash + payload) → zinxhiri është i
    verifikueshëm: nëse dikush editon/delete nga DB, zinxhiri prishet dhe
    `verify_chain()` e detekton.
  * shkrimi bëhet me service key (RLS nuk e lejon shkrimin nga klienti).
  * **ASNJËHERË nuk e prish punë e bjornë**: çdo gabim është përdorur me
    try/except → veprimi i adminit kalon edhe nëse audit-i dështon.
"""
from __future__ import annotations

import hashlib
import json
import re
from datetime import datetime, timezone
from typing import Any, Optional

_UUID_RE = re.compile(
    r"^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$"
)

# Veprimet e regjistruara (dokumentim i brendshëm + filtrim në UI)
ACTIONS = {
    "user.suspend": "Suspensioni i përdoruesit",
    "user.activate": "Aktivizimi i përdoruesit",
    "user.role": "Ndryshimi i rolit",
    "org.create": "Krijimi i organizatës",
    "org.update": "Ndryshimi i organizatës",
    "org.join_code": "Gjenerimi i kodit të bashkëngjitjes",
    "org.member_add": "Shtimi i anëtari në organizatë",
    "org.account_create": "Krijimi i llogarisë së organizatës",
    "password_reset.send": "Dërgimi i linkut të rivendosjes",
    "password_reset.cancel": "Anulimi i kërkesës së rivendosjes",
    "certificate.status": "Ndryshimi i statusit të certifikatës",
    "certificate.issue": "Lëshimi i certifikatës",
    "exam.review": "Shqyrtimi manual i provimit",
    "message.status": "Ndryshimi i statusit të mesazhit",
    "content.course_save": "Ruajtja e kursit",
    "content.lesson_save": "Ruajtja e leksionit",
    "content.quiz_save": "Ruajtja e kuizit",
}


def _client():
    try:
        from services.supabase_client import get_service_client

        return get_service_client()
    except Exception:
        return None


def _uuid_or_none(value: Any) -> Optional[str]:
    text = str(value or "").strip()
    return text if _UUID_RE.match(text) else None


def _canonical(payload: dict) -> str:
    return json.dumps(payload, sort_keys=True, ensure_ascii=False, default=str)


def _now_iso() -> str:
    return datetime.now(timezone.utc).isoformat()


def _last_hash(client) -> str:
    """Hash-i i rreshtit të fundit (baza e zinxhirit)."""
    try:
        response = (
            client.table("audit_events")
            .select("hash")
            .order("created_at", desc=True)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
        return (rows[0].get("hash") or "") if rows else ""
    except Exception:
        return ""


def log_event(
    action: str,
    actor_id: Optional[str] = None,
    entity: Optional[str] = None,
    entity_id: Optional[str] = None,
    meta: Optional[dict] = None,
) -> bool:
    """Shkruan një ngjarje në audit trail. Kthen True nëse u ruajt."""
    if not action:
        return False
    client = _client()
    if not client:
        return False
    try:
        prev = _last_hash(client)
        created = _now_iso()
        payload = {
            "action": action,
            "actor_id": _uuid_or_none(actor_id) or "",
            "entity": entity or "",
            "entity_id": _uuid_or_none(entity_id) or "",
            "meta": meta or {},
            "created_at": created,
        }
        digest = hashlib.sha256(
            (prev + "|" + _canonical(payload)).encode("utf-8")
        ).hexdigest()
        row = {
            "actor_id": _uuid_or_none(actor_id),
            "action": action,
            "entity": entity or None,
            "entity_id": _uuid_or_none(entity_id),
            "meta": meta or {},
            "prev_hash": prev or None,
            "hash": digest,
            "created_at": created,
        }
        client.table("audit_events").insert(row).execute()
        return True
    except Exception:
        return False


def list_events(
    limit: int = 200,
    action: str = "",
    entity: str = "",
) -> list[dict]:
    """Rreshtat më të fundit (të rinjtë lart)."""
    client = _client()
    if not client:
        return []
    try:
        query = client.table("audit_events").select("*").order("created_at", desc=True)
        if action:
            query = query.eq("action", action)
        if entity:
            query = query.eq("entity", entity)
        response = query.limit(max(1, min(int(limit), 1000))).execute()
        return list(getattr(response, "data", None) or [])
    except Exception:
        return []


def count_events() -> int:
    client = _client()
    if not client:
        return 0
    try:
        response = (
            client.table("audit_events")
            .select("id", count="exact")
            .limit(1)
            .execute()
        )
        count = getattr(response, "count", None)
        if count is not None:
            return int(count)
        return len(getattr(response, "data", None) or [])
    except Exception:
        return 0


def verify_chain(limit: int = 1000) -> dict:
    """Verifikon zinxhirin e hash-eve (nga më i vjetri te më i ri).

    Kthen: {ok, checked, broken_at, first_hash}
    """
    client = _client()
    if not client:
        return {"ok": False, "checked": 0, "broken_at": None, "first_hash": ""}
    try:
        response = (
            client.table("audit_events")
            .select("*")
            .order("created_at", desc=True)
            .limit(max(1, min(int(limit), 2000)))
            .execute()
        )
        rows = list(getattr(response, "data", None) or [])
    except Exception:
        return {"ok": False, "checked": 0, "broken_at": None, "first_hash": ""}

    rows.reverse()  # nga më i vjetri te më i ri
    prev = ""
    checked = 0
    for row in rows:
        payload = {
            "action": row.get("action") or "",
            "actor_id": row.get("actor_id") or "",
            "entity": row.get("entity") or "",
            "entity_id": row.get("entity_id") or "",
            "meta": row.get("meta") or {},
            "created_at": row.get("created_at") or "",
        }
        expected = hashlib.sha256(
            (prev + "|" + _canonical(payload)).encode("utf-8")
        ).hexdigest()
        if (row.get("prev_hash") or "") != (prev or "") or row.get("hash") != expected:
            return {
                "ok": False,
                "checked": checked,
                "broken_at": row.get("created_at"),
                "first_hash": rows[0].get("hash") if rows else "",
            }
        prev = row.get("hash") or ""
        checked += 1
    return {
        "ok": True,
        "checked": checked,
        "broken_at": None,
        "first_hash": rows[0].get("hash") if rows else "",
    }


def action_label(action: str, lang: str = "sq") -> str:
    """Etiketa e veprimit për UI (përkthim minimal, me fallback në anglisht)."""
    if lang == "en":
        return action
    if lang == "mk":
        return action
    return ACTIONS.get(action, action)
