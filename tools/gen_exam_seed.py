"""Gjeneron SQL-in e pyetjeve te examit per te gjitha kurset.

  * Kurset e reja (services/courses/<slug>/): pyetjet EXAM nga modulhet.
  * Kursi 'cyber-hygiene': kopje nga kuizi i leksioneve (pool i provimit).

    python tools/gen_exam_seed.py            # shkruan db/011_exam_seed.sql
    python tools/gen_exam_seed.py --check
"""
from __future__ import annotations

import argparse
import importlib
import os
import sys
import uuid
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

NAMESPACE = uuid.UUID("6f9d1c26-1f6e-4a3f-9d64-6d2c1a4e9b70")
LANGS = ("sq", "en", "mk")
DB = ROOT / "db"


def det(course: str, kind: str, key: str) -> str:
    return str(uuid.uuid5(NAMESPACE, f"sirota:{course}:{kind}:{key}"))


def q(value) -> str:
    text = str(value if value is not None else "")
    return "'" + text.replace("'", "''") + "'"


def pick(value, lang: str):
    if isinstance(value, dict):
        return value.get(lang) or value.get("sq") or ""
    return value or ""


def course_exam_questions(slug: str) -> list[dict]:
    """Pyetjet e examit të kursit (nga modulhet e kursit)."""
    course_mod = importlib.import_module(f"services.courses.{slug}.course")
    meta = course_mod.COURSE
    questions: list[dict] = []
    for module in meta.get("modules") or []:
        mod = importlib.import_module(f"services.courses.{slug}.{module['slug']}")
        for question in getattr(mod, "EXAM", []) or []:
            questions.append(question)
    return questions


def cyber_hygiene_exam_questions() -> list[dict]:
    """Pool i provimit për kursin ekzistues (nga kuizi i leksioneve)."""
    from services.demo_content import DEMO_LESSONS

    questions: list[dict] = []
    for lesson in DEMO_LESSONS:
        for question in lesson.get("quiz") or []:
            questions.append(question)
    return questions


def build() -> str:
    out: list[str] = []
    add = out.append
    add("-- " + "=" * 68)
    add("-- Sirota - 011_exam_seed.sql")
    add("-- Pyetjet e examit te certifikimit per te gjitha kurset.")
    add("--   python tools/gen_exam_seed.py")
    add("-- " + "=" * 68)
    add("")

    plan = [("cyber-hygiene", cyber_hygiene_exam_questions())]
    courses_dir = ROOT / "services" / "courses"
    for folder in sorted(courses_dir.iterdir()):
        if not folder.is_dir() or not (folder / "course.py").exists():
            continue
        slug = folder.name
        try:
            questions = course_exam_questions(slug)
        except Exception as exc:  # moduli ende nuk eshte shkruar
            print(f"  ! {slug}: modulhet s'janë gati ({exc.__class__.__name__}) - kalohet")
            continue
        plan.append((slug, questions))

    for slug, questions in plan:
        if not questions:
            continue
        add(f"-- ------------------------------------------------------ {slug} ({len(questions)} pyetje)")
        add("insert into public.exam_questions (id, course_id, type, sort_order, points)")
        add("select v.id, c.id, v.type, v.sort_order, v.points")
        add("from (values")
        rows = [
            "  ({id}::uuid, {type}, {order}, {points})".format(
                id=q(det(slug, "examq", str(index))),
                type=q(question.get("type", "single")),
                order=index,
                points=int(question.get("points", 10)),
            )
            for index, question in enumerate(questions, start=1)
        ]
        add(",\n".join(rows))
        add(") as v(id, type, sort_order, points)")
        add("cross join (select id from public.courses where slug = %s) c" % q(slug))
        add("on conflict (id) do update")
        add("  set type       = excluded.type,")
        add("      sort_order = excluded.sort_order,")
        add("      points     = excluded.points;")
        add("")

        add("-- exam_question_translations")
        add("insert into public.exam_question_translations (question_id, lang, prompt, scenario_md, explanation)")
        add("select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation")
        add("from (values")
        rows = []
        for index, question in enumerate(questions, start=1):
            qid = det(slug, "examq", str(index))
            for lang in LANGS:
                prompt = pick(question.get("prompt"), lang)
                if not prompt:
                    continue
                scenario = pick(question.get("scenario_md"), lang)
                explanation = pick(question.get("explanation"), lang)
                rows.append(
                    "  ({qid}::uuid, {lang}, {prompt}, {scen}, {expl})".format(
                        qid=q(qid), lang=q(lang), prompt=q(prompt),
                        scen=q(scenario) if scenario else "null",
                        expl=q(explanation) if explanation else "null",
                    )
                )
        add(",\n".join(rows))
        add(") as v(question_id, lang, prompt, scenario_md, explanation)")
        add("on conflict (question_id, lang) do update")
        add("  set prompt      = excluded.prompt,")
        add("      scenario_md = excluded.scenario_md,")
        add("      explanation = excluded.explanation;")
        add("")

        add("-- exam_options")
        add("insert into public.exam_options (id, question_id, is_correct, sort_order)")
        add("select v.id, v.question_id, v.is_correct, v.sort_order")
        add("from (values")
        rows = []
        for index, question in enumerate(questions, start=1):
            qid = det(slug, "examq", str(index))
            for oindex, option in enumerate(question.get("options") or [], start=1):
                rows.append(
                    "  ({oid}::uuid, {qid}::uuid, {correct}, {order})".format(
                        oid=q(det(slug, "examo", f"{index}:{oindex}")),
                        qid=q(qid),
                        correct="true" if option.get("correct") else "false",
                        order=oindex,
                    )
                )
        add(",\n".join(rows))
        add(") as v(id, question_id, is_correct, sort_order)")
        add("on conflict (id) do update")
        add("  set is_correct  = excluded.is_correct,")
        add("      sort_order = excluded.sort_order;")
        add("")

        add("-- exam_option_translations")
        add("insert into public.exam_option_translations (option_id, lang, label)")
        add("select v.option_id, v.lang, v.label")
        add("from (values")
        rows = []
        for index, question in enumerate(questions, start=1):
            for oindex, option in enumerate(question.get("options") or [], start=1):
                oid = det(slug, "examo", f"{index}:{oindex}")
                for lang in LANGS:
                    label = pick(option.get("label"), lang)
                    if not label:
                        continue
                    rows.append(f"  ({q(oid)}::uuid, {q(lang)}, {q(label)})")
        add(",\n".join(rows))
        add(") as v(option_id, lang, label)")
        add("on conflict (option_id, lang) do update set label = excluded.label;")
        add("")

    add("-- ---------------------------------------------------------------------")
    add("-- Fund i seed-it te provimeve.")
    add("-- ---------------------------------------------------------------------")
    add("")
    return "\n".join(out)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    sql = build()
    out = DB / "011_exam_seed.sql"
    if args.check:
        print(f"OK — {len(sql)} karaktere")
        return 0
    out.write_text(sql, encoding="utf-8", newline="\n")
    print(f"u shkruaj {out} ({len(sql)} karaktere)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
