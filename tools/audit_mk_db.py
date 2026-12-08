"""Auditim MK i DB-së: mungesa, papërkthime, fjalë të huaja, teksti shumë i gjatë.

Shkruan raportin në .tmp/mk_db_audit.md (UTF-8) + printon përmbledhje.
"""
from __future__ import annotations

import json
import re
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = ROOT / ".tmp" / "mk_db_audit.md"

env = {}
for raw in (ROOT / ".env").read_text(encoding="utf-8", errors="replace").splitlines():
    line = raw.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        env[k.strip()] = v.strip().strip('"').strip("'")
URL = env["SUPABASE_URL"]
KEY = env["SUPABASE_SERVICE_KEY"]

TABLES = {
    "course_translations": ("course_id", ("title", "summary", "description")),
    "module_translations": ("module_id", ("title", "summary")),
    "lesson_translations": ("lesson_id", ("title", "summary", "body_md", "objectives_md", "source_refs")),
    "quiz_question_translations": ("question_id", ("prompt", "scenario_md", "explanation")),
    "quiz_option_translations": ("option_id", ("label",)),
}

ALLOW_LATIN = {
    "qr", "csv", "pdf", "markdown", "javascript", "slug", "supabase", "vercel", "smtp",
    "html", "url", "email", "e-po", "id", "mk", "email-i", "web", "app", "online", "link",
    "sirota", "sifra", "e-mail", "https", "api", "pwa", "pdf-it", "sll", "t", "s", "m",
}


def rest(path: str) -> list:
    req = urllib.request.Request(
        f"{URL}/rest/v1/{path}",
        headers={"apikey": KEY, "Authorization": f"Bearer {KEY}"},
    )
    with urllib.request.urlopen(req, timeout=120) as r:
        return json.loads(r.read().decode())


def latin_words(text: str) -> list[str]:
    words = re.findall(r"[A-Za-z][A-Za-z\-']{2,}", text or "")
    return [w for w in words if w.lower() not in ALLOW_LATIN]


def main() -> None:
    lines: list[str] = ["# Auditim MK i DB-së (Sirota)", ""]
    summary: list[str] = []

    for table, (fk, text_cols) in TABLES.items():
        rows = rest(f"{table}?select=*&limit=2000")
        by_id: dict[str, dict[str, dict]] = {}
        for row in rows:
            key = str(row.get(fk))
            by_id.setdefault(key, {})[row.get("lang")] = row

        missing = []
        identical = []
        latin = []
        long_text = []
        empty = []
        for key, langs in by_id.items():
            sq = langs.get("sq")
            mk = langs.get("mk")
            if sq and not mk:
                missing.append(key)
                continue
            if not mk:
                continue
            for col in text_cols:
                value = (mk.get(col) or "").strip()
                if not value:
                    continue
                if sq and value.strip() == (sq.get(col) or "").strip():
                    identical.append((key, col, value[:90]))
                bad = latin_words(value)
                if bad:
                    latin.append((key, col, value[:90], ", ".join(sorted(set(bad))[:5])))
                if len(value) > 400:
                    long_text.append((key, col, len(value)))

        lines.append(f"## {table}")
        lines.append(f"- rreshta: {len(rows)} | grupe (nëntë entiteti): {len(by_id)}")
        lines.append(f"- MK mungon: **{len(missing)}** | MK == SQ (papërkthim): **{len(identical)}** | "
                     f"fjalë të huaja: **{len(latin)}** | MK bosh: {len(empty)}")
        summary.append(f"{table}: mk-mungon {len(missing)}, papërkthim {len(identical)}, huaz {len(latin)}")

        if missing:
            lines.append("\n### MK MUNGON (entiteti pa rresht mk)")
            for key in missing[:60]:
                sq = by_id[key].get("sq", {})
                title = sq.get("title") or sq.get("label") or sq.get("prompt") or ""
                lines.append(f"- {key} | sq: {str(title)[:80]}")
        if identical:
            lines.append("\n### MK == SQ (teksti i papërkthyer)")
            for key, col, value in identical[:60]:
                lines.append(f"- {key} [{col}]: {value}")
        if latin:
            lines.append("\n### FJALË TË HUAJA NË MK")
            for key, col, value, words in latin[:80]:
                lines.append(f"- {key} [{col}] ({words}): {value}")
        lines.append("")

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(summary))
    print(f"raport: {OUT}")


if __name__ == "__main__":
    main()
