"""Debug: kontrollon tekstin aktual MK dhe provon një UPDATE të vetëm."""
import json
import os
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
PAT = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
if not PAT:
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        PAT = path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
REF = "ezwpdzhqsfwfdkoonvlo"


def sql(query: str):
    req = urllib.request.Request(
        f"https://api.supabase.com/v1/projects/{REF}/database/query",
        data=json.dumps({"query": query}).encode(),
        headers={"Authorization": f"Bearer {PAT}", "Content-Type": "application/json"},
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=180) as r:
            body = r.read().decode()
        return json.loads(body) if body.strip() else []
    except urllib.error.HTTPError as exc:
        return {"ERROR": exc.read().decode()[:500]}


rows = sql("select lesson_id, body_md from public.lesson_translations "
           "where lesson_id = '01ac74a3-9728-540b-a194-f373983864f4' and lang = 'mk'")
print("rreshta:", len(rows) if isinstance(rows, list) else rows)
if isinstance(rows, list) and rows:
    body = rows[0]["body_md"]
    index = body.find("провајдер")
    print("fragment:", repr(body[max(0, index - 60):index + 40]))
    print("ka 'користе':", "користe" in body)

test = ("update public.lesson_translations set body_md = replace(body_md, "
        "'користe само познат провајдер', 'користи само познат провајдер') "
        "where lesson_id = '01ac74a3-9728-540b-a194-f373983864f4' and lang = 'mk' "
        "returning lesson_id")
print("UPDATE:", sql(test))

test2 = ("update public.lesson_translations set body_md = replace(body_md, "
         "'Кога понужениот Benefit', 'Кога понудетата награда') "
         "where lesson_id = '2b872d5-8823-5fcc-a042-00428de998a0' and lang = 'mk'")
print("UPDATE2:", sql(test2))
