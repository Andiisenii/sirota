"""Rrjedh tekstin sq/en/mk të leksioneve ku mosha nuk përputhet → krahasim manual."""
from __future__ import annotations

import json
import os
import re
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = ROOT / ".tmp" / "mk_age_texts.md"
PAT = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
if not PAT:
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        PAT = path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
REF = "ezwpdzhqsfwfdkoonvlo"
LESSONS = (
    "b2d40be9-01d6-5cd8-a01f-2c25dff804c0",
    "8809a692-8dbc-5141-8f75-caa0e9a63449",
)


def sql(query: str, retries: int = 3) -> list:
    import time
    import urllib.error
    last = ""
    for attempt in range(retries):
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
            last = f"HTTP {exc.code}: {exc.read().decode()[:200]}"
            time.sleep(3 * (attempt + 1))
    raise SystemExit(f"SQL dështoi: {last}")


def main() -> None:
    lines = ["# Tekstet e leksioneve (sq/en/mk) për kontrollin e moshës", ""]
    for lid in LESSONS:
        rows = sql(
            "select lang, title, body_md, objectives_md from public.lesson_translations "
            f"where lesson_id='{lid}' order by lang"
        )
        for row in rows:
            lines.append(f"\n## {lid} [{row['lang']}] — {row.get('title')}")
            lines.append(str(row.get("body_md") or ""))
            if row.get("objectives_md"):
                lines.append("### objektiva")
                lines.append(str(row.get("objectives_md")))
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"raport: {OUT}")


if __name__ == "__main__":
    main()
