"""Krahason moshën/numrat mes gjuhëve për kurset e fëmijëve + merr opsionet e pyetjeve pa MK."""
from __future__ import annotations

import json
import re
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = ROOT / ".tmp" / "mk_cross_lang.md"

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


AGE = re.compile(r"(\d{1,2})\s*(?:[-–—]\s*(\d{1,2})\s*)?(?:години|year|years|vjet)", re.I)
AGE_ALT = re.compile(r"(\d{1,2})-годиш|\b(\d{1,2})\s+годиш", re.I)


def ages(text: str) -> set[int]:
    found: set[int] = set()
    for match in AGE.finditer(text or ""):
        for group in match.groups():
            if group:
                found.add(int(group))
    for match in AGE_ALT.finditer(text or ""):
        for group in match.groups():
            if group:
                found.add(int(group))
    return found


def main() -> None:
    lines: list[str] = ["# Krahasim moshësh mes gjuhëve (kurset e fëmijëve)", ""]

    courses = rest("courses?select=id,slug,audience&limit=50")
    kids = {str(c["id"]): c for c in courses if str(c.get("audience", "")).startswith("kids")}
    modules = rest("modules?select=id,course_id&limit=200")
    module_course = {str(m["id"]): str(m["course_id"]) for m in modules}
    lessons = rest("lessons?select=id,module_id&limit=2000")
    lesson_course = {str(l["id"]): module_course.get(str(l["module_id"]), "") for l in lessons}

    l_trans = rest("lesson_translations?select=lesson_id,lang,title,body_md,objectives_md&limit=4000")
    per_lesson: dict[str, dict[str, dict]] = {}
    for row in l_trans:
        per_lesson.setdefault(str(row["lesson_id"]), {})[row["lang"]] = row

    lines.append("## Moshë: sq vs en vs mk (ku nuk përputhen)")
    count = 0
    for lesson_id, langs in per_lesson.items():
        course = kids.get(lesson_course.get(lesson_id, ""))
        if not course:
            continue
        found = {}
        for lang in ("sq", "en", "mk"):
            row = langs.get(lang, {})
            text = " ".join(str(row.get(col) or "") for col in ("title", "body_md", "objectives_md"))
            found[lang] = ages(text)
        if found["sq"] and found["en"] and found["mk"]:
            if not (found["sq"] == found["en"] == found["mk"]):
                count += 1
                sq_text = langs["sq"]
                snippet = " ".join(str(sq_text.get(col) or "") for col in ("title", "body_md"))[:160]
                lines.append(
                    f"- lesson {lesson_id} [{course.get('audience')}] "
                    f"sq={sorted(found['sq'])} en={sorted(found['en'])} mk={sorted(found['mk'])}\n"
                    f"    SQ: {snippet}"
                )
    lines.append(f"\n(përputhje jo-identike: {count})\n")

    # opsionet e pyetjeve pa MK
    lines.append("## Opsionet e pyetjeve që mungojnë MK")
    for qid in ("b8dd9e98-da6a-507f-9982-71f50dd3cf5c",
                "4b65b83e-1a28-5e75-8606-88d2a566f4db"):
        opts = rest(f"quiz_options?select=id,is_correct,sort_order&question_id=eq.{qid}&order=sort_order")
        o_trans = rest("quiz_option_translations?select=option_id,lang,label&limit=5000")
        labels: dict[str, dict[str, str]] = {}
        for row in o_trans:
            labels.setdefault(str(row["option_id"]), {})[row["lang"]] = row.get("label", "")
        q = rest(f"quiz_questions?select=id,lesson_id,type,points&limit=500&id=eq.{qid}")
        lines.append(f"\n### pyetje {qid} ({q})")
        for opt in opts:
            lab = labels.get(str(opt["id"]), {})
            lines.append(
                f"- {'SAKTE' if opt.get('is_correct') else 'WRONG'} | SQ: {lab.get('sq', '???')} | "
                f"EN: {lab.get('en', '???')} | MK: {lab.get('mk', 'MUNGON')}"
            )

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"raport: {OUT}")


if __name__ == "__main__":
    main()
