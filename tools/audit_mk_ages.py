"""Krahason moshën mes sq/en/mk për TË GJITHA leksionet (me regex për çdo gjuhë + numra të shkruar me fjalë)."""
from __future__ import annotations

import json
import os
import re
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = ROOT / ".tmp" / "mk_age_check.md"
PAT = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
if not PAT:
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        PAT = path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
REF = "ezwpdzhqsfwfdkoonvlo"

WORDS = {
    "ten": 10, "eleven": 11, "twelve": 12, "thirteen": 13, "fourteen": 14,
    "nine": 9, "eight": 8, "seven": 7, "six": 6, "fifteen": 15, "thirteen": 13,
}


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


PATTERNS = {
    "sq": re.compile(r"(\d{1,2})\s*(?:-|\s)?\s*vje[çc]|\b(\d{1,2})\s*vjet\b", re.I),
    "mk": re.compile(r"(\d{1,2})\s*(?:-|\s)?\s*(?:годиш|godiни|\bгодини\b)", re.I),
    "en": re.compile(r"\b(\d{1,2})\s*(?:-|\s)?\s*(?:year|yr)[- ]?old\b|\b(\w+)[- ]year[- ]old\b", re.I),
}


def ages(text: str, lang: str) -> set[int]:
    found: set[int] = set()
    for match in PATTERNS[lang].finditer(text or ""):
        for group in match.groups():
            if not group:
                continue
            if group.isdigit():
                found.add(int(group))
            else:
                word = group.lower()
                if word in WORDS:
                    found.add(WORDS[word])
    return found


def main() -> None:
    rows = sql(
        "select l.id as lesson_id, m.course_id, c.slug as course_slug, c.audience, "
        "t.lang, t.title, t.body_md, t.objectives_md "
        "from public.lesson_translations t "
        "join public.lessons l on l.id = t.lesson_id "
        "join public.modules m on m.id = l.module_id "
        "join public.courses c on c.id = m.course_id"
    )
    per_lesson: dict[str, dict[str, dict]] = {}
    meta: dict[str, dict] = {}
    for row in rows:
        lid = str(row["lesson_id"])
        per_lesson.setdefault(lid, {})[row["lang"]] = row
        meta[lid] = row

    lines = ["# Moshë: krahasim sq/en/mk për leksionet", ""]
    mismatches = 0
    for lid, langs in per_lesson.items():
        found = {lang: ages(" ".join(str(langs.get(lang, {}).get(col) or "")
                                    for col in ("title", "body_md", "objectives_md")), lang)
                 for lang in ("sq", "en", "mk")}
        if not (found["sq"] or found["en"] or found["mk"]):
            continue
        sets = {lang: found[lang] for lang in found if found[lang]}
        if len(set(map(tuple, sets.values()))) > 1:
            mismatches += 1
            lines.append(
                f"- lesson {lid} [{meta[lid].get('course_slug')}/{meta[lid].get('audience')}] "
                f"sq={sorted(found['sq'])} en={sorted(found['en'])} mk={sorted(found['mk'])}"
            )
            for lang in ("sq", "mk"):
                text = " ".join(str(langs.get(lang, {}).get(col) or "") for col in ("title", "body_md"))
                for match in PATTERNS[lang].finditer(text):
                    start = max(0, match.start() - 100)
                    lines.append(f"    {lang}: ...{text[start:match.end()+100]}...".replace("\n", " "))
    lines.append(f"\n(moskonsekuenca: {mismatches} leksione)")

    # pyetjet e kuizit
    qrows = sql(
        "select q.id as qid, t.lang, t.prompt, t.scenario_md, t.explanation, "
        "l.id as lesson_id, c.slug as course_slug, c.audience "
        "from public.quiz_question_translations t "
        "join public.quiz_questions q on q.id = t.question_id "
        "join public.lessons l on l.id = q.lesson_id "
        "join public.modules m on m.id = l.module_id "
        "join public.courses c on c.id = m.course_id"
    )
    per_q: dict[str, dict[str, dict]] = {}
    for row in qrows:
        per_q.setdefault(str(row["qid"]), {})[row["lang"]] = row
    lines.append("\n\n# Moshë: krahasim sq/en/mk për pyetjet e kuizit")
    qmis = 0
    for qid, langs in per_q.items():
        found = {lang: ages(" ".join(str(langs.get(lang, {}).get(col) or "")
                                    for col in ("prompt", "scenario_md", "explanation")), lang)
                 for lang in ("sq", "en", "mk")}
        sets = {lang: found[lang] for lang in found if found[lang]}
        if len(set(map(tuple, sets.values()))) > 1:
            qmis += 1
            lines.append(
                f"- pyetje {qid} [{list(langs.values())[0].get('course_slug')}] "
                f"sq={sorted(found['sq'])} en={sorted(found['en'])} mk={sorted(found['mk'])}"
            )
            for lang in ("sq", "mk"):
                text = " ".join(str(langs.get(lang, {}).get(col) or "") for col in ("prompt", "scenario_md"))
                for match in PATTERNS[lang].finditer(text):
                    start = max(0, match.start() - 100)
                    lines.append(f"    {lang}: ...{text[start:match.end()+100]}...".replace("\n", " "))
    lines.append(f"\n(moskonsekuenca: {qmis} pyetje)")

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"raport: {OUT} (leksione: {mismatches}, pyetje: {qmis})")


if __name__ == "__main__":
    main()
