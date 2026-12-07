"""Verifikon: kolonat e re të certifikatës + audit trail funksionon (live DB)."""
from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
sys.path.insert(0, str(ROOT))

import os  # noqa: E402


def load_env() -> None:
    path = ROOT / ".env"
    if not path.exists():
        return
    for raw in path.read_text(encoding="utf-8", errors="replace").splitlines():
        line = raw.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        os.environ.setdefault(key.strip(), value.strip().strip('"').strip("'"))


load_env()

from app import create_app  # noqa: E402
from services import audit  # noqa: E402
from services.supabase_client import get_service_client  # noqa: E402


def main() -> None:
    app = create_app()
    with app.app_context():
        client = get_service_client()
        if not client:
            print("NUK KA SERVICE CLIENT")
            return

        response = (
            client.table("certificates")
            .select("code, duration_min, certificate_type, serial, score")
            .order("issued_at", desc=True)
            .limit(5)
            .execute()
        )
        rows = getattr(response, "data", None) or []
        print(f"certificates: {len(rows)} rreshta (5 te fundit)")
        for row in rows:
            print("  ", row)

        ok = audit.log_event(
            "system.self_check",
            meta={"note": "kontroll teknik"},
        )
        print("audit log_event ->", ok)
        events = audit.list_events(limit=3)
        print("ngjarje:", len(events))
        for event in events:
            print("  ", event.get("action"), event.get("created_at"), (event.get("hash") or "")[:12])
        chain = audit.verify_chain()
        print("chain:", chain)
        print("total:", audit.count_events())


if __name__ == "__main__":
    main()
