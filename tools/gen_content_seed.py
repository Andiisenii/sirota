"""Gjeneron db/004_content_seed.sql nga përmbajtja reale (services/demo_content.py).

Pse: seed-i i vjetër (003) kishte slugs/tituj placeholder që nuk përputheshin me
përmbajtjen reale — kur lidhet Supabase, DB-ja do të shërbeonte përmbajtje jo-
reale (17 leksione bosh në vend të 15 leksione me tekst).

Përdorim:
    python tools/gen_content_seed.py          # shkruan db/004_content_seed.sql
    python tools/gen_content_seed.py --check  # vetëm kontroll (pa shkruar)

UUID-të janë deterministe (uuid5) → seed-i është idempotent dhe i ripërsëritshëm.
"""
from __future__ import annotations

import argparse
import os
import sys
import uuid

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, ROOT)

from services.demo_content import DEMO_LESSONS  # noqa: E402
from services.demo_data import DEMO_COURSES  # noqa: E402

NAMESPACE = uuid.UUID("6f9d1c26-1f6e-4a3f-9d64-6d2c1a4e9b70")
LANGS = ("sq", "en", "mk")
COURSE_SLUG = "cyber-hygiene"


def det(kind: str, key: str) -> str:
    """UUID determinist nga lloji + çelësi."""
    return str(uuid.uuid5(NAMESPACE, f"sirota:{kind}:{key}"))


def q(value: str) -> str:
    """SQL quoting: ' -> '' dhe shenja e prishur."""
    text = str(value if value is not None else "")
    return "'" + text.replace("'", "''") + "'"


def md_list(items) -> str:
    """Lista e objektivave si markdown bullet."""
    if isinstance(items, str):
        return items
    return "\n".join(f"- {item}" for item in (items or []))


def pick(value, lang: str):
    """Merr vlerën e gjuhes; fallback te sq."""
    if isinstance(value, dict):
        return value.get(lang) or value.get("sq") or ""
    return value or ""


def build() -> str:
    course = next((c for c in DEMO_COURSES if c["slug"] == COURSE_SLUG), None)
    if course is None:
        raise SystemExit(f"Kursi '{COURSE_SLUG}' nuk u gjet në DEMO_COURSES")

    # rendit leksionet sipas moduleve
    lessons = sorted(
        DEMO_LESSONS,
        key=lambda item: (item.get("module_index", 0), item.get("lesson_index", 0)),
    )

    # module-t unike (ruaj renditjen)
    modules: dict[str, dict] = {}
    for lesson in lessons:
        key = lesson.get("module_slug")
        if key not in modules:
            modules[key] = {
                "slug": key,
                "index": lesson.get("module_index", 0),
                "title": lesson.get("module_title") or {},
            }
    module_list = sorted(modules.values(), key=lambda m: m["index"])

    out: list[str] = []
    add = out.append

    add("-- " + "=" * 68)
    add("-- Sirota — 004_content_seed.sql")
    add("-- Përmbajtja reale e kursit 'Cyber Hygiene' (15 leksione, 5 module,")
    add("-- 35 pyetje kuizi), e gjeneruar automatikisht nga services/demo_content.py.")
    add("--")
    add("--   python tools/gen_content_seed.py")
    add("--")
    add("-- UUID-të deterministe (uuid5) → mund të ekzekutohet më shumë se një herë.")
    add("-- content_status = 'draft': administratori e shqyrton dhe e publikon.")
    add("-- " + "=" * 68)
    add("")

    # ------------------------------------------------------------------ moduli
    add("-- --------------------------------------------------------------------- moduli")
    add("insert into public.modules (id, course_id, sort_order)")
    add("select v.id, c.id, v.sort_order")
    add("from (values")
    rows = []
    for module in module_list:
        rows.append(f"  ({q(det('module', module['slug']))}::uuid, {module['index']})")
    add(",\n".join(rows))
    add(") as v(id, sort_order)")
    add("cross join (select id from public.courses where slug = %s) c" % q(COURSE_SLUG))
    add("on conflict (id) do update")
    add("  set course_id  = excluded.course_id,")
    add("      sort_order = excluded.sort_order;")
    add("")

    # ------------------------------------------------- module_translations (3 gjuhe)
    add("-- ---------------------------------------------------------- module_translations")
    add("insert into public.module_translations (module_id, lang, title, intro_md)")
    add("select v.module_id, v.lang, v.title, null")
    add("from (values")
    rows = []
    for module in module_list:
        for lang in LANGS:
            title = pick(module["title"], lang)
            if not title:
                continue
            rows.append(
                f"  ({q(det('module', module['slug']))}::uuid, {q(lang)}, {q(title)})"
            )
    add(",\n".join(rows))
    add(") as v(module_id, lang, title)")
    add("on conflict (module_id, lang) do update set title = excluded.title;")
    add("")

    # ---------------------------------------------------------------- leksionet
    add("-- --------------------------------------------------------------------- leksionet")
    add("insert into public.lessons")
    add("  (id, module_id, slug, sort_order, duration_min, passing_score, is_kids, is_required, content_status)")
    add("select v.id, v.module_id, v.slug, v.sort_order, v.duration_min, 80, v.is_kids, true, 'draft'")
    add("from (values")
    rows = []
    for lesson in lessons:
        module_id = det("module", lesson.get("module_slug"))
        rows.append(
            "  ({id}::uuid, {mid}::uuid, {slug}, {order}, {dur}, {kids})".format(
                id=q(det("lesson", lesson["slug"])),
                mid=q(module_id),
                slug=q(lesson["slug"]),
                order=lesson.get("lesson_index", 1),
                dur=lesson.get("duration_min", 5),
                kids="true" if lesson.get("is_kids") else "false",
            )
        )
    add(",\n".join(rows))
    add(") as v(id, module_id, slug, sort_order, duration_min, is_kids)")
    add("on conflict (module_id, slug) do update")
    add("  set sort_order   = excluded.sort_order,")
    add("      duration_min = excluded.duration_min,")
    add("      is_kids      = excluded.is_kids;")
    add("")

    # ------------------------------------------------- lesson_translations (3 gjuhe)
    add("-- ---------------------------------------------------------- lesson_translations")
    add("insert into public.lesson_translations (lesson_id, lang, title, body_md, objectives_md)")
    add("select v.lesson_id, v.lang, v.title, v.body_md, v.objectives_md")
    add("from (values")
    rows = []
    for lesson in lessons:
        lesson_id = det("lesson", lesson["slug"])
        for lang in LANGS:
            title = pick(lesson.get("title"), lang)
            body = pick(lesson.get("body_md"), lang)
            if not title or not body:
                continue
            rows.append(
                "  ({lid}::uuid, {lang}, {title}, {body}, {obj})".format(
                    lid=q(lesson_id),
                    lang=q(lang),
                    title=q(title),
                    body=q(body),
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

    # ------------------------------------------------------------- quiz_questions
    add("-- ------------------------------------------------------------- quiz_questions")
    add("insert into public.quiz_questions (id, lesson_id, type, sort_order, points)")
    add("select v.id, v.lesson_id, v.type, v.sort_order, v.points")
    add("from (values")
    rows = []
    for lesson in lessons:
        lesson_id = det("lesson", lesson["slug"])
        for index, question in enumerate(lesson.get("quiz") or [], start=1):
            rows.append(
                "  ({id}::uuid, {lid}::uuid, {type}, {order}, {points})".format(
                    id=q(det("question", f"{lesson['slug']}:{index}")),
                    lid=q(lesson_id),
                    type=q(question.get("type", "single")),
                    order=index,
                    points=question.get("points", 10),
                )
            )
    add(",\n".join(rows))
    add(") as v(id, lesson_id, type, sort_order, points)")
    add("on conflict (id) do update")
    add("  set type       = excluded.type,")
    add("      sort_order = excluded.sort_order,")
    add("      points     = excluded.points;")
    add("")

    # ------------------------------------------------ quiz_question_translations
    add("-- ------------------------------------------------ quiz_question_translations")
    add("insert into public.quiz_question_translations (question_id, lang, prompt, scenario_md, explanation)")
    add("select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation")
    add("from (values")
    rows = []
    for lesson in lessons:
        for index, question in enumerate(lesson.get("quiz") or [], start=1):
            qid = det("question", f"{lesson['slug']}:{index}")
            for lang in LANGS:
                prompt = pick(question.get("prompt"), lang)
                if not prompt:
                    continue
                scenario = pick(question.get("scenario_md"), lang)
                explanation = pick(question.get("explanation"), lang)
                rows.append(
                    "  ({qid}::uuid, {lang}, {prompt}, {scen}, {expl})".format(
                        qid=q(qid),
                        lang=q(lang),
                        prompt=q(prompt),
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

    # --------------------------------------------------------------- quiz_options
    add("-- --------------------------------------------------------------- quiz_options")
    add("insert into public.quiz_options (id, question_id, is_correct, sort_order)")
    add("select v.id, v.question_id, v.is_correct, v.sort_order")
    add("from (values")
    rows = []
    for lesson in lessons:
        for index, question in enumerate(lesson.get("quiz") or [], start=1):
            qid = det("question", f"{lesson['slug']}:{index}")
            for oindex, option in enumerate(question.get("options") or [], start=1):
                rows.append(
                    "  ({oid}::uuid, {qid}::uuid, {correct}, {order})".format(
                        oid=q(det("option", f"{lesson['slug']}:{index}:{oindex}")),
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

    # -------------------------------------------------- quiz_option_translations
    add("-- -------------------------------------------------- quiz_option_translations")
    add("insert into public.quiz_option_translations (option_id, lang, label)")
    add("select v.option_id, v.lang, v.label")
    add("from (values")
    rows = []
    for lesson in lessons:
        for index, question in enumerate(lesson.get("quiz") or [], start=1):
            for oindex, option in enumerate(question.get("options") or [], start=1):
                oid = det("option", f"{lesson['slug']}:{index}:{oindex}")
                for lang in LANGS:
                    label = pick(option.get("label"), lang)
                    if not label:
                        continue
                    rows.append(
                        f"  ({q(oid)}::uuid, {q(lang)}, {q(label)})"
                    )
    add(",\n".join(rows))
    add(") as v(option_id, lang, label)")
    add("on conflict (option_id, lang) do update set label = excluded.label;")
    add("")

    add("-- ---------------------------------------------------------------------")
    add("-- Fund i seed-it te permbajtjes. Kursi mbetet 'is_published = false'")
    add("-- derisa platform_admin ta shqyrtojë dhe ta publikojë.")
    add("-- ---------------------------------------------------------------------")
    add("")

    return "\n".join(out)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true", help="vetëm kontroll")
    parser.add_argument("--out", default=os.path.join(ROOT, "db", "004_content_seed.sql"))
    args = parser.parse_args()

    sql = build()
    lessons = len(DEMO_LESSONS)
    questions = sum(len(l.get("quiz") or []) for l in DEMO_LESSONS)
    options = sum(len(q.get("options") or []) for l in DEMO_LESSONS for q in l.get("quiz") or [])

    if args.check:
        print(f"OK — do të gjenerohin {len(sql)} karaktere ({lessons} leksione, {questions} pyetje, {options} opsione)")
        return 0

    with open(args.out, "w", encoding="utf-8", newline="\n") as handle:
        handle.write(sql)
    print(f"OK — u shkruaj {args.out}")
    print(f"     {lessons} leksione · {questions} pyetje · {options} opsione · {len(sql)} karaktere")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
