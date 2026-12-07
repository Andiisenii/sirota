"""Kontrolli pas-deploy: certifikata e re (metadatat) + audit trail live."""
import json
import os
import sys
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
sys.path.insert(0, str(ROOT))

env = {}
for raw in (ROOT / ".env").read_text(encoding="utf-8", errors="replace").splitlines():
    line = raw.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
URL = env["SUPABASE_URL"]
KEY = env["SUPABASE_SERVICE_KEY"]


def rest(path: str) -> list:
    req = urllib.request.Request(
        f"{URL}/rest/v1/{path}",
        headers={"apikey": KEY, "Authorization": f"Bearer {KEY}"},
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.loads(r.read().decode())


def main() -> None:
    certs = rest(
        "certificates?select=code,score,duration_min,certificate_type,serial,status,issued_at"
        "&order=issued_at.desc&limit=5"
    )
    print("--- certifikatat (5 te fundit) ---")
    for row in certs:
        print(" ", row)

    events = rest("audit_events?select=action,entity,meta,created_at&order=created_at.desc&limit=8")
    print("--- audit trail (8 te fundit) ---")
    for row in events:
        print(" ", row.get("created_at"), row.get("action"), row.get("entity"), row.get("meta"))


if __name__ == "__main__":
    main()
