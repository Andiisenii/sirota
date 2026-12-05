"""Ekzekuton nje skedar SQL ne DB-ne Supabase (permjet Management API)."""
import json
import os
import sys
import urllib.request
import urllib.error
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
PAT = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
if not PAT:
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        PAT = path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
REF = os.environ.get("SUPABASE_PROJECT_REF", "ezwpdzhqsfwfdkoonvlo")

for arg in sys.argv[1:]:
    sql = (ROOT / arg).read_text(encoding="utf-8")
    req = urllib.request.Request(
        f"https://api.supabase.com/v1/projects/{REF}/database/query",
        data=json.dumps({"query": sql}).encode(),
        headers={"Authorization": f"Bearer {PAT}", "Content-Type": "application/json"},
        method="POST")
    try:
        with urllib.request.urlopen(req, timeout=240) as r:
            body = r.read().decode()
            print(f"OK {arg}: {r.status} {body[:200]}")
    except urllib.error.HTTPError as e:
        print(f"ERR {arg}: {e.code} {e.read().decode()[:600]}")
        raise SystemExit(1)
