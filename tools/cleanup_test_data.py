"""Pastrimi i të dhënave test (E2E) me SQL (Management API) — i sigurt dhe i plotë.

Fshirja e rreshtave nga PostgREST ndeshet me RLS/konstrainte; SQL-ja e kapërcon.
"""
from __future__ import annotations

import json
import os
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
PAT = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
if not PAT:
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        PAT = path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
REF = os.environ.get("SUPABASE_PROJECT_REF", "ezwpdzhqsfwfdkoonvlo")


def sql(query: str) -> list:
    req = urllib.request.Request(
        f"https://api.supabase.com/v1/projects/{REF}/database/query",
        data=json.dumps({"query": query}).encode(),
        headers={"Authorization": f"Bearer {PAT}", "Content-Type": "application/json"},
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=180) as r:
            body = r.read().decode()
    except urllib.error.HTTPError as exc:
        detail = exc.read().decode()[:400]
        raise RuntimeError(f"SQL: {detail}") from exc
    return json.loads(body) if body.strip() else []


def main() -> None:
    rows = sql(
        "select id, email from public.profiles "
        "where email like 'exam-%@sirota.test' or email like 'e2e-%@sirota.test'"
    )
    ids = [row["id"] for row in rows]
    print("përdorues test:", ids or "asnjë")
    if ids:
        list_ids = ", ".join(f"'{uid}'" for uid in ids)
        for table in ("exam_answers", "exam_attempts", "certificates",
                      "lesson_progress", "enrollments", "profiles"):
            where = "attempt_id in (select id from public.exam_attempts where user_id in (%s))" % list_ids if table == "exam_answers" else f"user_id in ({list_ids})"
            if table == "exam_answers":
                where = (f"attempt_id in (select id from public.exam_attempts "
                         f"where user_id in ({list_ids}))")
            try:
                out = sql(f"delete from public.{table} where {where}")
                print(f"  {table}: {out}")
            except Exception as exc:
                print(f"  {table}: {exc}")
        try:
            out = sql(f"delete from auth.users where id in ({list_ids})")
            print("  auth.users:", out)
        except Exception as exc:
            print("  auth.users:", exc)
    try:
        out = sql("delete from public.audit_events")
        print("audit_events:", out)
    except Exception as exc:
        print("audit_events:", exc)


if __name__ == "__main__":
    main()
