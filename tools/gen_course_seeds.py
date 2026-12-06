"""Gjeneron SQL-in e seed-it per kurset e reja (services/courses/<slug>/).

    python tools/gen_course_seeds.py            # gjeneron te gjitha
    python tools/gen_course_seeds.py --check

Prodhon db/010_content_<slug>.sql me:
  courses + course_translations + modules + module_translations
  + lessons + lesson_translations
  + quiz_questions + quiz_question_translations + quiz_options + quiz_option_translations
  + exam_questions + exam_question_translations + exam_options + exam_option_translations

UUID-të deterministe (uuid5) → seed-i është idempotent.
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

# Nivelet (basics | intermediate | advanced) per modul.
# Andrea: "basic/medium/advanced edhe për fëmijët" — çdo kurs ka një shteg
# nga bazat te ato të avancuara.
LEVELS = {
    "cyber-hygiene": {
        "m1-bazat": "basics",
        "m2-fjalekalimet": "basics",
        "m3-pajisjet": "intermediate",
        "m4-rrjetet": "intermediate",
        "m5-te-dhenat": "advanced",
    },
    "phishing-social-engineering": {
        "m1-mesazhet": "basics",
        "m2-teknikat": "intermediate",
        "m3-mbrojtja": "advanced",
        "m4-organizata": "advanced",
    },
    "device-network-security": {
        "m1-pajisjet": "basics",
        "m2-rrjetet": "intermediate",
        "m3-tedhenat": "advanced",
        "m4-hyrja": "advanced",
    },
    "security-for-families": {
        "m1-femijet": "basics",
        "m2-familja": "basics",
        "m3-shkolla": "intermediate",
        "m4-gjuha": "advanced",
    },
    "siguria-kibernetike-femijet-6-10": {
        "m1-bota-digital": "basics",
        "m2-rregullat-e-mia": "basics",
        "m3-mbrojtja": "basics",
    },
    "siguria-kibernetike-femijet-11-14": {
        "m4-mesazhet": "basics",
        "m5-pajisjet": "intermediate",
        "m6-bota-e-madhe": "advanced",
    },
}


def module_level(course_slug: str, module_slug: str, fallback: str = "basics") -> str:
    """Niveli i modulit (LEVELS ka prioritet mbi metadata-në e kursit)."""
    meta_level = LEVELS.get(course_slug, {}).get(module_slug)
    if meta_level:
        return meta_level
    return fallback


def det(course: str, kind: str, key: str) -> str:
    return str(uuid.uuid5(NAMESPACE, f"sirota:{course}:{kind}:{key}"))


def q(value) -> str:
    text = str(value if value is not None else "")
    return "'" + text.replace("'", "''") + "'"


def md_list(items) -> str:
    if isinstance(items, str):
        return items
    return "\n".join(f"- {item}" for item in (items or []))


def pick(value, lang: str):
    if isinstance(value, dict):
        return value.get(lang) or value.get("sq") or ""
    return value or ""


def build_course(course_slug: str) -> str:
    course_mod = importlib.import_module(f"services.courses.{course_slug}.course")
    meta = course_mod.COURSE
    out: list[str] = []
    add = out.append

    add("-- " + "=" * 68)
    add(f"-- Sirota — seed i kursit '{course_slug}'")
    add("-- Gjeneruar nga services/courses/" + course_slug + "/ (mos e edito me dore).")
    add("--   python tools/gen_course_seeds.py")
    add("-- " + "=" * 68)
    add("")

    # ---------------------------------------------------------------- kursi
    # DB-ja pranon level: basics | intermediate | advanced
    level = meta.get("level", "basics")
    if level == "beginner":
        level = "basics"
    add("-- ----------------------------------------------------------------------- kursi")
    add("insert into public.courses (id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months)")
    add("values ({id}::uuid, {slug}, {audience}, {level}, {duration}, false, {sort_order}, {months})".format(
        id=q(det(course_slug, "course", course_slug)),
        slug=q(course_slug),
        audience=q(meta.get("audience", "employees")),
        level=q(level),
        duration=int(meta.get("duration_min", 120)),
        sort_order=int(meta.get("sort_order", 10)),
        months=int(meta.get("cert_valid_months", 12)),
    ))
    add("on conflict (slug) do update")
    add("  set audience          = excluded.audience,")
    add("      level             = excluded.level,")
    add("      duration_min      = excluded.duration_min,")
    add("      cert_valid_months = excluded.cert_valid_months;")
    add("")

    add("-- ----------------------------------------------------------- course_translations")
    add("insert into public.course_translations (course_id, lang, title, summary, description_md)")
    add("select v.course_id, v.lang, v.title, v.summary, v.description_md")
    add("from (values")
    rows = []
    for lang in LANGS:
        rows.append(
            "  ({cid}::uuid, {lang}, {title}, {summary}, {descr})".format(
                cid=q(det(course_slug, "course", course_slug)),
                lang=q(lang),
                title=q(pick(meta.get("titles"), lang)),
                summary=q(pick(meta.get("summaries"), lang)),
                descr=q(pick(meta.get("descriptions_md"), lang)),
            )
        )
    add(",\n".join(rows))
    add(") as v(course_id, lang, title, summary, description_md)")
    add("on conflict (course_id, lang) do update")
    add("  set title         = excluded.title,")
    add("      summary       = excluded.summary,")
    add("      description_md = excluded.description_md;")
    add("")

    # ---------------------------------------------------------------- modulet
    modules = meta.get("modules") or []
    add("-- ----------------------------------------------------------------------- modulet")
    add("insert into public.modules (id, course_id, sort_order, level)")
    add("select v.id, c.id, v.sort_order, v.level")
    add("from (values")
    rows = [
        "  ({id}::uuid, {order}, {level})".format(
            id=q(det(course_slug, 'module', m['slug'])),
            order=i,
            level=q(m.get("level") or module_level(course_slug, m['slug'])),
        )
        for i, m in enumerate(modules, start=1)
    ]
    add(",\n".join(rows))
    add(") as v(id, sort_order, level)")
    add("cross join (select id from public.courses where slug = %s) c" % q(course_slug))
    add("on conflict (id) do update")
    add("  set course_id  = excluded.course_id,")
    add("      sort_order = excluded.sort_order,")
    add("      level      = excluded.level;")
    add("")

    add("-- ---------------------------------------------------------- module_translations")
    add("insert into public.module_translations (module_id, lang, title, intro_md)")
    add("select v.module_id, v.lang, v.title, null")
    add("from (values")
    rows = []
    for module in modules:
        for lang in LANGS:
            title = pick(module.get("title"), lang)
            if not title:
                continue
            rows.append(f"  ({q(det(course_slug, 'module', module['slug']))}::uuid, {q(lang)}, {q(title)})")
    add(",\n".join(rows))
    add(") as v(module_id, lang, title)")
    add("on conflict (module_id, lang) do update set title = excluded.title;")
    add("")

    # ------------------------------------------------------------- leksionet
    lessons = []
    for module in modules:
        try:
            mod = importlib.import_module(f"services.courses.{course_slug}.{module['slug']}")
        except Exception as exc:  # noqa: BLE001
            print(f"  KUJDES: {course_slug}/{module['slug']} nuk ekziston ende ({exc}) - u anashkalua")
            continue
        for lesson in mod.LESSONS:
            item = dict(lesson)
            item["_module"] = module["slug"]
            lessons.append(item)

    add("-- --------------------------------------------------------------------- leksionet")
    add("insert into public.lessons")
    add("  (id, module_id, slug, sort_order, duration_min, passing_score, is_kids, is_required, content_status, level, illustration)")
    add("select v.id, v.module_id, v.slug, v.sort_order, v.duration_min, 80, v.is_kids, true, 'draft', v.level, v.illustration")
    add("from (values")
    rows = []
    for lesson in lessons:
        rows.append(
            "  ({id}::uuid, {mid}::uuid, {slug}, {order}, {dur}, {kids}, {level}, {illus})".format(
                id=q(det(course_slug, "lesson", lesson["slug"])),
                mid=q(det(course_slug, "module", lesson["_module"])),
                slug=q(lesson["slug"]),
                order=int(lesson.get("index", 1)),
                dur=int(lesson.get("duration_min", 6)),
                kids="true" if (lesson.get("is_kids") or str(meta.get("audience", "")).startswith("kids")) else "false",
                level=q(lesson.get("level") or module_level(course_slug, lesson["_module"])),
                illus=q(lesson.get("illustration")),
            )
        )
    add(",\n".join(rows))
    add(") as v(id, module_id, slug, sort_order, duration_min, is_kids, level, illustration)")
    add("on conflict (module_id, slug) do update")
    add("  set sort_order   = excluded.sort_order,")
    add("      duration_min = excluded.duration_min,")
    add("      level        = excluded.level,")
    add("      illustration = excluded.illustration;")
    add("")

    add("-- ---------------------------------------------------------- lesson_translations")
    add("insert into public.lesson_translations (lesson_id, lang, title, body_md, objectives_md)")
    add("select v.lesson_id, v.lang, v.title, v.body_md, v.objectives_md")
    add("from (values")
    rows = []
    for lesson in lessons:
        lid = det(course_slug, "lesson", lesson["slug"])
        for lang in LANGS:
            title = pick(lesson.get("title"), lang)
            body = pick(lesson.get("body_md"), lang)
            if not title or not body:
                continue
            rows.append(
                "  ({lid}::uuid, {lang}, {title}, {body}, {obj})".format(
                    lid=q(lid), lang=q(lang), title=q(title), body=q(body),
                    obj=q(md_list(pick(lesson.get("objectives"), lang))),
                )
            )
    add(",\n".join(rows))
    add(") as v(lesson_id, lang, title, body_md, objectives_md)")
    add("on conflict (lesson_id, lang) do update")
    add("  set title         = excluded.title,")
    add("      body_md       = excluded.body_md,")
    add("      objectives_md = excluded.objectives_md,")
    add("      updated_at    = now();")
    add("")

    # ------------------------------------------------------------ kuizi (quiz)
    add("-- ------------------------------------------------------------- quiz_questions")
    add("insert into public.quiz_questions (id, lesson_id, type, sort_order, points)")
    add("select v.id, v.lesson_id, v.type, v.sort_order, v.points")
    add("from (values")
    rows = []
    for lesson in lessons:
        for index, question in enumerate(lesson.get("quiz") or [], start=1):
            rows.append(
                "  ({id}::uuid, {lid}::uuid, {type}, {order}, {points})".format(
                    id=q(det(course_slug, "question", f"{lesson['slug']}:{index}")),
                    lid=q(det(course_slug, "lesson", lesson["slug"])),
                    type=q(question.get("type", "single")),
                    order=index,
                    points=int(question.get("points", 10)),
                )
            )
    add(",\n".join(rows))
    add(") as v(id, lesson_id, type, sort_order, points)")
    add("on conflict (id) do update")
    add("  set type       = excluded.type,")
    add("      sort_order = excluded.sort_order,")
    add("      points     = excluded.points;")
    add("")

    add("-- ------------------------------------------------ quiz_question_translations")
    add("insert into public.quiz_question_translations (question_id, lang, prompt, scenario_md, explanation)")
    add("select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation")
    add("from (values")
    rows = []
    for lesson in lessons:
        for index, question in enumerate(lesson.get("quiz") or [], start=1):
            qid = det(course_slug, "question", f"{lesson['slug']}:{index}")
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

    add("-- --------------------------------------------------------------- quiz_options")
    add("insert into public.quiz_options (id, question_id, is_correct, sort_order)")
    add("select v.id, v.question_id, v.is_correct, v.sort_order")
    add("from (values")
    rows = []
    for lesson in lessons:
        for index, question in enumerate(lesson.get("quiz") or [], start=1):
            qid = det(course_slug, "question", f"{lesson['slug']}:{index}")
            for oindex, option in enumerate(question.get("options") or [], start=1):
                rows.append(
                    "  ({oid}::uuid, {qid}::uuid, {correct}, {order})".format(
                        oid=q(det(course_slug, "option", f"{lesson['slug']}:{index}:{oindex}")),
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

    add("-- -------------------------------------------------- quiz_option_translations")
    add("insert into public.quiz_option_translations (option_id, lang, label)")
    add("select v.option_id, v.lang, v.label")
    add("from (values")
    rows = []
    for lesson in lessons:
        for index, question in enumerate(lesson.get("quiz") or [], start=1):
            for oindex, option in enumerate(question.get("options") or [], start=1):
                oid = det(course_slug, "option", f"{lesson['slug']}:{index}:{oindex}")
                for lang in LANGS:
                    label = pick(option.get("label"), lang)
                    if not label:
                        continue
                    rows.append(f"  ({q(oid)}::uuid, {q(lang)}, {q(label)})")
    add(",\n".join(rows))
    add(") as v(option_id, lang, label)")
    add("on conflict (option_id, lang) do update set label = excluded.label;")
    add("")

    # ------------------------------------------------------------- exami
    # Pyetjet e provimit vijnë nga lista EXAM e çdo moduli (5 pyetje për modul).
    exam = []
    for module in modules:
        try:
            mod = importlib.import_module(f"services.courses.{course_slug}.{module['slug']}")
        except Exception:  # noqa: BLE001
            continue
        exam.extend(getattr(mod, "EXAM", []) or [])

    add("-- ------------------------------------------------------------ exam_questions")
    add("insert into public.exam_questions (id, course_id, type, sort_order, points)")
    add("select v.id, c.id, v.type, v.sort_order, v.points")
    add("from (values")
    rows = [
        "  ({id}::uuid, {type}, {order}, {points})".format(
            id=q(det(course_slug, "examq", str(index))),
            type=q(question.get("type", "single")),
            order=index,
            points=int(question.get("points", 10)),
        )
        for index, question in enumerate(exam, start=1)
    ]
    add(",\n".join(rows))
    add(") as v(id, type, sort_order, points)")
    add("cross join (select id from public.courses where slug = %s) c" % q(course_slug))
    add("on conflict (id) do update")
    add("  set type       = excluded.type,")
    add("      sort_order = excluded.sort_order,")
    add("      points     = excluded.points;")
    add("")

    add("-- ------------------------------------------------ exam_question_translations")
    add("insert into public.exam_question_translations (question_id, lang, prompt, scenario_md, explanation)")
    add("select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation")
    add("from (values")
    rows = []
    for index, question in enumerate(exam, start=1):
        qid = det(course_slug, "examq", str(index))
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

    add("-- ------------------------------------------------------------ exam_options")
    add("insert into public.exam_options (id, question_id, is_correct, sort_order)")
    add("select v.id, v.question_id, v.is_correct, v.sort_order")
    add("from (values")
    rows = []
    for index, question in enumerate(exam, start=1):
        qid = det(course_slug, "examq", str(index))
        for oindex, option in enumerate(question.get("options") or [], start=1):
            rows.append(
                "  ({oid}::uuid, {qid}::uuid, {correct}, {order})".format(
                    oid=q(det(course_slug, "examo", f"{index}:{oindex}")),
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

    add("-- -------------------------------------------------- exam_option_translations")
    add("insert into public.exam_option_translations (option_id, lang, label)")
    add("select v.option_id, v.lang, v.label")
    add("from (values")
    rows = []
    for index, question in enumerate(exam, start=1):
        for oindex, option in enumerate(question.get("options") or [], start=1):
            oid = det(course_slug, "examo", f"{index}:{oindex}")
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
    add("-- Fundi i seed-it. Kursi mbetet is_published = false deri ta shqyrtoje admini.")
    add("-- ---------------------------------------------------------------------")
    add("")
    return "\n".join(out)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--only", action="append", default=[],
                        help="shkruaj vetemm kete kurs (mund te përsëritet)")
    args = parser.parse_args()

    courses_dir = ROOT / "services" / "courses"
    slugs = sorted(
        p.name for p in courses_dir.iterdir()
        if p.is_dir() and (p / "course.py").exists()
    )
    if args.only:
        wanted = set(args.only)
        slugs = [s for s in slugs if s in wanted]
    if not slugs:
        print("Nuk u gjet asnjë kurs i ri.")
        return 0

    for slug in slugs:
        sql = build_course(slug)
        out = DB / f"010_content_{slug}.sql"
        if args.check:
            print(f"OK — {slug}: {len(sql)} karaktere")
            continue
        out.write_text(sql, encoding="utf-8", newline="\n")
        print(f"u shkruaj {out.name} ({len(sql)} karaktere)")

    print("\nEkzekuto: python tools/apply_sql.py db/010_content_<slug>.sql")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
