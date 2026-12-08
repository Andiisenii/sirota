"""Merr opsionet e dy pyetjeve që mungojnë MK (pa limit të PostgREST) + të gjitha opsionet."""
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
REF = "ezwpdzhqsfwfdkoonvlo"
OUT = ROOT / ".tmp" / "mk_missing_questions.txt"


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
            last = f"HTTP {exc.code}: {exc.read().decode()[:300]}"
            time.sleep(3 * (attempt + 1))
    raise SystemExit(f"SQL dështoi: {last}")


def main() -> None:
    qids = ("b8dd9e98-da6a-507f-9982-71f50dd3cf5c",
            "4b65b83e-1a28-5e75-8606-88d2a566f4db")
    lines = []
    for qid in qids:
        q = sql(f"select id, type, points, lesson_id from public.quiz_questions where id='{qid}'")
        lines.append(f"\n=== PYETJE {qid} {q}")
        tr = sql(
            "select lang, prompt, scenario_md, explanation from public.quiz_question_translations "
            f"where question_id='{qid}' order by lang"
        )
        for row in tr:
            lines.append(f"  [{row['lang']}] prompt: {row.get('prompt')}")
            if row.get("scenario_md"):
                lines.append(f"  [{row['lang']}] scenario: {row['scenario_md'][:600]}")
            if row.get("explanation"):
                lines.append(f"  [{row['lang']}] explanation: {row['explanation'][:600]}")
        opts = sql(
            "select o.id, o.is_correct, o.sort_order, t.lang, t.label "
            "from public.quiz_options o left join public.quiz_option_translations t "
            f"on t.option_id = o.id where o.question_id='{qid}' order by o.sort_order, t.lang"
        )
        for row in opts:
            lines.append(
                f"  - {'SAKTE' if row.get('is_correct') else 'WRONG'} [{row.get('lang')}] "
                f"opt={row.get('id')}: {row.get('label')}"
            )
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"raport: {OUT}")


if __name__ == "__main__":
    main()
