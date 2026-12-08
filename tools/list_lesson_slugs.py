"""Lista slug-e leksionesh (për screenshot-e mobile)."""
import json
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
env = {}
for raw in (ROOT / ".env").read_text(encoding="utf-8", errors="replace").splitlines():
    line = raw.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")


def rest(path: str):
    req = urllib.request.Request(
        f"{env['SUPABASE_URL']}/rest/v1/{path}",
        headers={"apikey": env["SUPABASE_SERVICE_KEY"],
                 "Authorization": f"Bearer {env['SUPABASE_SERVICE_KEY']}"},
    )
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.loads(r.read().decode())


rows = rest("lessons?select=slug&limit=200")
slugs = [r["slug"] for r in rows]
print("të gjitha:", len(slugs))
print(slugs[:12])
print("kids:", [s for s in slugs if "internet" in s or "kiber" in s][:10])
