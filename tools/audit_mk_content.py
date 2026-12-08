"""Gjen gabimet e vërteta në përmbajtjen MK:
  1) pyetjet e kuizit pa përkthim MK
  2) moskonsekuenca e moshës (6–10 vs 11–14) në kurset e fëmijëve
Shkruan .tmp/mk_content_issues.md
"""
from __future__ import annotations

import json
import re
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = ROOT / ".tmp" / "mk_content_issues.md"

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
    with urllib.request.urlopen(req, timeout=120) as r:
        return json.loads(r.read().decode())


def main() -> None:
    lines: list[str] = ["# Gabime të përmbajtjes MK (DB)", ""]

    # ---------- 1) pyetjet e kuizit pa MK ----------
    questions = rest("quiz_questions?select=id,lesson_id&limit=2000")
    q_trans = rest("quiz_question_translations?select=question_id,lang,prompt,explanation&limit=3000")
    by_q: dict[str, dict[str, dict]] = {}
    for row in q_trans:
        by_q.setdefault(str(row["question_id"]), {})[row["lang"]] = row
    missing = []
    for q in questions:
        langs = by_q.get(str(q["id"]), {})
        if langs.get("sq") and not langs.get("mk"):
            missing.append(str(q["id"]))
    lines.append(f"## Pyetje pa përkthim MK: {len(missing)}")
    for qid in missing:
        sq = by_q[qid].get("sq", {})
        en = by_q[qid].get("en", {})
        lines.append(f"\n### {qid}")
        lines.append(f"- SQ: {sq.get('prompt')}")
        if sq.get("scenario_md"):
            lines.append(f"- SQ scenario: {sq.get('scenario_md')[:400]}")
        lines.append(f"- EN: {en.get('prompt')}")
        if en.get('explanation'):
            lines.append(f"- EN explanation: {en.get('explanation')[:400]}")
        # opsionet
        opts = rest(f"quiz_options?select=id,question_id,is_correct&question_id=eq.{qid}")
        o_trans = rest("quiz_option_translations?select=option_id,lang,label&limit=3000")
        o_map: dict[str, dict[str, str]] = {}
        for row in o_trans:
            o_map.setdefault(str(row["option_id"]), {})[row["lang"]] = row.get("label", "")
        for opt in opts:
            labels = o_map.get(str(opt["id"]), {})
            lines.append(
                f"  - option {'SAKTE' if opt.get('is_correct') else 'WRONG'} | "
                f"SQ: {labels.get('sq', '')} | EN: {labels.get('en', '')}"
            )

    # ---------- 2) moskonsekuenca e moshës ----------
    courses = rest("courses?select=id,slug,audience&limit=50")
    kids = {str(c["id"]): c for c in courses if str(c.get("audience", "")).startswith("kids")}
    lines.append(f"\n## Kurset e fëmijëve: {len(kids)}")
    lessons = rest("lessons?select=id,module_id&limit=2000")
    modules = rest("modules?select=id,course_id&limit=200")
    module_course = {str(m["id"]): str(m["course_id"]) for m in modules}
    lesson_course = {str(l["id"]): module_course.get(str(l["module_id"]), "") for l in lessons}
    l_trans = rest("lesson_translations?select=lesson_id,lang,title,body_md,objectives_md&limit=4000")
    q_text = rest("quiz_question_translations?select=question_id,lang,prompt,scenario_md,explanation&limit=3000")
    q_lesson = {str(q["id"]): str(q.get("lesson_id")) for q in rest("quiz_questions?select=id,lesson_id&limit=2000")}

    age_pat = re.compile(r"(\d{1,2})\s*[-–]?\s*(?:\w+\s+)?години|\b(\d{1,2})-годиш|\b(\d{1,2})\s+години", re.I)
    lines.append("\n### Shpërblime me moshë në MK (kontroll: 6–10 / 11–14)")
    for row in l_trans:
        if row.get("lang") != "mk":
            continue
        course_id = lesson_course.get(str(row.get("lesson_id")), "")
        course = kids.get(course_id)
        if not course:
            continue
        audience = str(course.get("audience"))
        allowed = range(6, 11) if audience == "kids_6_10" else range(11, 15)
        text = " ".join(str(row.get(col) or "") for col in ("title", "body_md", "objectives_md"))
        for match in age_pat.finditer(text):
            number = int(next(g for g in match.groups() if g))
            if number not in allowed:
                start = max(0, match.start() - 120)
                snippet = text[start:match.end() + 120].replace("\n", " ")
                lines.append(
                    f"- [{audience}] lesson {row.get('lesson_id')} "
                    f"({str(row.get('title'))[:40]}): MOSHË {number} → {snippet}"
                )
    for row in q_text:
        if row.get("lang") != "mk":
            continue
        course_id = lesson_course.get(q_lesson.get(str(row.get("question_id")), ""), "")
        course = kids.get(course_id)
        if not course:
            continue
        audience = str(course.get("audience"))
        allowed = range(6, 11) if audience == "kids_6_10" else range(11, 15)
        text = " ".join(str(row.get(col) or "") for col in ("prompt", "scenario_md", "explanation"))
        for match in age_pat.finditer(text):
            number = int(next(g for g in match.groups() if g))
            if number not in allowed:
                start = max(0, match.start() - 120)
                snippet = text[start:match.end() + 120].replace("\n", " ")
                lines.append(
                    f"- [{audience}] question {row.get('question_id')}: MOSHË {number} → {snippet}"
                )

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"raport: {OUT} (pyetje pa MK: {len(missing)})")


if __name__ == "__main__":
    main()
