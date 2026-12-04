"""Verifikon lidhjen me Supabase pasi u vendosën çelësat në .env.

    python tools/check_supabase.py

Kontrollon:
  1. env var-et (SUPABASE_URL, SUPABASE_ANON_KEY, SUPABASE_SERVICE_KEY)
  2. që skema është e instaluar (21 tabela)
  3. që përmbajtja është ngarkuar (kursi, leksionet, pyetjet)
  4. që RLS është aktiv në çdo tabelë
  5. që politikat ekzistojnë për tabelat kryesore

Nuk shkruan asgjë në DB — është kontroll i lehtë.
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

EXPECTED_TABLES = {
    "organizations", "profiles", "courses", "course_translations", "modules",
    "module_translations", "lessons", "lesson_translations", "quiz_questions",
    "quiz_question_translations", "quiz_options", "quiz_option_translations",
    "enrollments", "lesson_progress", "quiz_attempts", "certificates", "orders",
    "vouchers", "voucher_redemptions", "audit_events",
}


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


def main() -> int:
    load_env()
    url = os.environ.get("SUPABASE_URL", "")
    anon = os.environ.get("SUPABASE_ANON_KEY", "")
    service = os.environ.get("SUPABASE_SERVICE_KEY", "")

    print("1. Çelësat")
    for name, value in (("SUPABASE_URL", url), ("SUPABASE_ANON_KEY", anon), ("SUPABASE_SERVICE_KEY", service)):
        state = "OK" if value else "MUNGON"
        shown = (value[:12] + "…") if value and name != "SUPABASE_URL" else (value or "—")
        print(f"   {name:22s} {state:8s} {shown}")
    if not url or not service:
        print("\n   Nuk ka çelësa — kopjo .env.example në .env dhe plotëso.")
        return 1

    try:
        from supabase import create_client
    except ImportError:
        print("\n   supabase nuk është i instaluar: pip install -r requirements.txt")
        return 1

    client = create_client(url, service)
    problems: list[str] = []

    print("\n2. Skema (tabelat)")
    rows = client.table("information_schema.tables").select("table_name").eq("table_schema", "public").execute()
    tables = {r["table_name"] for r in (rows.data or [])}
    missing = EXPECTED_TABLES - tables
    print(f"   tabela në public: {len(tables)} | pritej {len(EXPECTED_TABLES)}")
    if missing:
        problems.append(f"mungojnë tabela: {', '.join(sorted(missing))}")
        print("   MUNGON: " + ", ".join(sorted(missing)))
    else:
        print("   OK — të gjitha tabelat ekzistojnë")

    print("\n3. Përmbajtja")
    try:
        courses = client.table("courses").select("slug, is_published").execute()
        lessons = client.table("lessons").select("id", count="exact").execute()
        questions = client.table("quiz_questions").select("id", count="exact").execute()
        options = client.table("quiz_options").select("id", count="exact").execute()
        print(f"   kurse: {len(courses.data or [])} → {[c['slug'] for c in (courses.data or [])]}")
        print(f"   leksione: {lessons.count} · pyetje: {questions.count} · opsione: {options.count}")
        if (lessons.count or 0) == 0:
            problems.append("0 leksione → ekzekuto db/004_content_seed.sql")
    except Exception as exc:
        problems.append(f"leximi i përmbajtjes dështoi: {exc}")
        print(f"   PROBLEM: {str(exc)[:200]}")

    print("\n4. RLS")
    try:
        rls_rows = client.table("pg_tables").select("tablename, rowsecurity").eq("schemaname", "public").execute()
        off = [r["tablename"] for r in (rls_rows.data or []) if not r.get("rowsecurity")]
        total = len(rls_rows.data or [])
        print(f"   tabela me rowsecurity: {total - len(off)}/{total}")
        if off:
            problems.append(f"RLS jo aktiv në: {', '.join(sorted(off))}")
            print("   JO AKTIV: " + ", ".join(sorted(off)))
        else:
            print("   OK — RLS aktiv në çdo tabelë")
    except Exception as exc:
        problems.append(f"kontrolli i RLS dështoi: {exc}")
        print(f"   PROBLEM: {str(exc)[:200]}")

    print("\n5. Politikat")
    try:
        pol = client.table("pg_policies").select("tablename, policyname").eq("schemaname", "public").execute()
        by_table: dict[str, int] = {}
        for row in pol.data or []:
            by_table[row["tablename"]] = by_table.get(row["tablename"], 0) + 1
        print(f"   tabela me politika: {len(by_table)} · total politika: {len(pol.data or [])}")
        for table in sorted(EXPECTED_TABLES):
            count = by_table.get(table, 0)
            if count == 0:
                problems.append(f"{table}: pa politikë")
    except Exception as exc:
        problems.append(f"kontrolli i politikave dështoi: {exc}")
        print(f"   PROBLEM: {str(exc)[:200]}")

    print()
    if problems:
        print("PROBLEME:")
        for problem in problems:
            print("  -", problem)
        return 1
    print("TË GJITHA OK — Sirota është gati për Supabase.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
