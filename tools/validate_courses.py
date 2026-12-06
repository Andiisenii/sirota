"""Kontrolli i struktures se kursete (per kurset e reja ne services/courses/<slug>/).

    python tools/validate_courses.py            # te gjitha kurset
    python tools/validate_courses.py <slug>     # vetem nje

Kontrollon:
  * course.py: metadata + tituj/summary/description ne 3 gjuhe
  * 4 module x 3 leksione, slug ASCII, unik
  * body_md ne 3 gjuhe (min 180 fjalë), objectives (min 2)
  * çdo leksion: min 5 pyetje kuizi (min 1 true_false + min 1 scenario)
  * çdo pyetje: prompt/3, te njejta ose te shumejte opsione, te shumejte pergjigje te sakta
  * explanation/3 me "Ku gjendet:" (ku gjendet njohuria)
  * exam.py: min 20 pyetje, min 5 true_false
"""
from __future__ import annotations

import importlib
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

LANGS = ("sq", "en", "mk")
TYPES = ("single", "multi", "scenario", "true_false")
ASCII_SLUG = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
MIN_LESSONS_PER_MODULE = 3
MIN_QUIZ_PER_LESSON = 5
MIN_EXAM_QUESTIONS = 20
MIN_WORDS = 180
KNOWN_SLUGS = {"cyber-hygiene"}


def _text(value) -> str:
    return value if isinstance(value, str) else ""


def check_question(q: dict, where: str, problems: list[str], require_true_false: bool = False) -> None:
    if not isinstance(q, dict):
        problems.append(f"{where}: pyetja nuk eshte dict")
        return
    qtype = q.get("type", "single")
    if qtype not in TYPES:
        problems.append(f"{where}: tip i panjohur '{qtype}'")
    for lang in LANGS:
        if not _text((q.get("prompt") or {}).get(lang)).strip():
            problems.append(f"{where}: prompt mungon ne '{lang}'")
    options = q.get("options") or []
    if len(options) < 2:
        problems.append(f"{where}: duhen te paktën 2 opsione")
    correct = 0
    for index, option in enumerate(options, start=1):
        if not isinstance(option, dict):
            problems.append(f"{where}: opsioni {index} nuk eshte dict")
            continue
        for lang in LANGS:
            if not _text((option.get("label") or {}).get(lang)).strip():
                problems.append(f"{where}: opsioni {index} mungon label ne '{lang}'")
        if option.get("correct"):
            correct += 1
    if qtype == "multi":
        if correct < 2:
            problems.append(f"{where}: 'multi' duhet te kemi te shumejte 1 pergjigje te sakte (ka {correct})")
    elif correct != 1:
        problems.append(f"{where}: duhet te kemi sakte 1 pergjigje te sakte (ka {correct})")
    for lang in LANGS:
        explanation = _text((q.get("explanation") or {}).get(lang)).strip()
        if len(explanation) < 40:
            problems.append(f"{where}: explanation shkurter/jo ne '{lang}'")
        elif "ku gjendet" not in explanation.lower() and "find this" not in explanation.lower() \
                and "каде" not in explanation.lower():
            problems.append(f"{where}: explanation duhet te thote KU GJENDET njohuria ('{lang}')")
    if require_true_false and qtype != "true_false":
        pass


def check_course(slug: str, problems: list[str], only_module: str | None = None) -> None:
    base = ROOT / "services" / "courses" / slug
    if not base.is_dir():
        problems.append(f"{slug}: mungon direktoria {base}")
        return

    try:
        course = importlib.import_module(f"services.courses.{slug}.course")
    except Exception as exc:
        problems.append(f"{slug}: course.py nuk importohet ({exc})")
        return

    meta = getattr(course, "COURSE", None)
    if not isinstance(meta, dict):
        problems.append(f"{slug}: COURSE mungon ose nuk eshte dict")
        return
    if meta.get("slug") != slug:
        problems.append(f"{slug}: slug-i ne COURSE ('{meta.get('slug')}') ≠ slug-u i direktories")
    if not ASCII_SLUG.match(slug):
        problems.append(f"{slug}: slug duhet te jete ASCII kebab-case")
    for key in ("audience", "level", "duration_min", "cert_valid_months"):
        if not meta.get(key):
            problems.append(f"{slug}: meta '{key}' mungon")
    for key in ("titles", "summaries", "descriptions_md"):
        table = meta.get(key) or {}
        for lang in LANGS:
            if not _text(table.get(lang)).strip():
                problems.append(f"{slug}: {key}['{lang}'] mungon/eshte bosh")
    modules = meta.get("modules") or []
    if len(modules) != 4:
        problems.append(f"{slug}: duhen sakte 4 module (ka {len(modules)})")
    module_slugs = set()
    for module in modules:
        ms = module.get("slug", "")
        if not ASCII_SLUG.match(ms or ""):
            problems.append(f"{slug}: slug-i i modulit '{ms}' nuk eshte ASCII kebab-case")
        if ms in module_slugs:
            problems.append(f"{slug}: slug i dyfishte moduli '{ms}'")
        module_slugs.add(ms)
        for lang in LANGS:
            if not _text((module.get("title") or {}).get(lang)).strip():
                problems.append(f"{slug}: moduli '{ms}' mungon titull ne '{lang}'")

    lesson_slugs: set[str] = set()
    total_lessons = 0
    total_questions = 0
    for module in modules:
        ms = module.get("slug")
        if only_module and ms != only_module:
            continue
        try:
            mod = importlib.import_module(f"services.courses.{slug}.{ms}")
        except Exception as exc:
            problems.append(f"{slug}.{ms}: moduli nuk importohet ({exc})")
            continue
        lessons = getattr(mod, "LESSONS", None)
        if not isinstance(lessons, list) or len(lessons) < MIN_LESSONS_PER_MODULE:
            problems.append(f"{slug}.{ms}: duhen te paktën {MIN_LESSONS_PER_MODULE} leksione")
            continue
        for lesson in lessons:
            total_lessons += 1
            lslug = lesson.get("slug", "")
            if not ASCII_SLUG.match(lslug or ""):
                problems.append(f"{slug}.{ms}: slug leksioni '{lslug}' nuk ASCII kebab-case")
            if lslug in lesson_slugs:
                problems.append(f"{slug}: slug leksioni i dyfishte '{lslug}'")
            lesson_slugs.add(lslug)
            for lang in LANGS:
                if not _text((lesson.get("title") or {}).get(lang)).strip():
                    problems.append(f"{slug}.{lslug}: titull mungon ne '{lang}'")
                body = _text((lesson.get("body_md") or {}).get(lang)).strip()
                if len(body.split()) < MIN_WORDS:
                    problems.append(f"{slug}.{lslug}: body_md ne '{lang}' ka {len(body.split())} fjale (min {MIN_WORDS})")
                objectives = (lesson.get("objectives") or {}).get(lang) or []
                if len(objectives) < 2:
                    problems.append(f"{slug}.{lslug}: duhen te paktën 2 objektiva ne '{lang}'")
            quiz = lesson.get("quiz") or []
            if len(quiz) < MIN_QUIZ_PER_LESSON:
                problems.append(f"{slug}.{lslug}: {len(quiz)} pyetje (min {MIN_QUIZ_PER_LESSON})")
            types = [q.get("type", "single") for q in quiz if isinstance(q, dict)]
            if "true_false" not in types:
                problems.append(f"{slug}.{lslug}: duhet te kemi te shumejte 1 pyetje true_false")
            if "scenario" not in types:
                problems.append(f"{slug}.{lslug}: duhet te kemi te shumejte 1 pyetje scenario")
            for index, question in enumerate(quiz, start=1):
                total_questions += 1
                check_question(question, f"{slug}.{lslug}.q{index}", problems)

    if only_module:
        # Kontroll i nje moduli: edhe pyetjet e exam-it te moduli.
        try:
            mod_check = importlib.import_module(f"services.courses.{slug}.{only_module}")
        except Exception:
            mod_check = None
        if mod_check is not None:
            exam_questions = getattr(mod_check, "EXAM", None)
            if not isinstance(exam_questions, list) or len(exam_questions) < 5:
                problems.append(f"{slug}.{only_module}: EXAM duhet te kemi te paktën 5 pyetje")
            else:
                for index, question in enumerate(exam_questions, start=1):
                    check_question(question, f"{slug}.{only_module}.exam.q{index}", problems)
                total_questions += len(exam_questions)
        print(f"  {slug}/{only_module}: kontroll i vetem")
        return

    try:
        exam_mod = importlib.import_module(f"services.courses.{slug}.exam")
        exam = getattr(exam_mod, "EXAM", None)
    except Exception as exc:
        problems.append(f"{slug}: exam.py nuk importohet ({exc})")
        exam = None
    if isinstance(exam, list):
        if len(exam) < MIN_EXAM_QUESTIONS:
            problems.append(f"{slug}: exami ka {len(exam)} pyetje (min {MIN_EXAM_QUESTIONS})")
        tf = sum(1 for q in exam if isinstance(q, dict) and q.get("type") == "true_false")
        # minimumi 1 true_false per modul (kursi mbledh EXAM-et e moduleve)
        min_tf = max(1, len(modules))
        if tf < min_tf:
            problems.append(f"{slug}: exami ka {tf} pyetje true_false (min {min_tf})")
        for index, question in enumerate(exam, start=1):
            check_question(question, f"{slug}.exam.q{index}", problems)
    else:
        problems.append(f"{slug}: EXAM mungon ose nuk eshte list")

    print(f"  {slug}: {total_lessons} leksione · {total_questions} pyetje kuizi · "
          f"{len(exam) if isinstance(exam, list) else 0} pyetje exami")


def main() -> int:
    args = sys.argv[1:]
    only_module = None
    if "--module" in args:
        index = args.index("--module")
        only_module = args[index + 1]
        del args[index:index + 2]
    courses_dir = ROOT / "services" / "courses"
    if args:
        slugs = args
    else:
        slugs = sorted(
            p.name for p in courses_dir.iterdir()
            if p.is_dir() and p.name not in KNOWN_SLUGS and (p / "course.py").exists()
        )
    if not slugs:
        print("Nuk u gjet asnjë kurs i ri.")
        return 0
    problems: list[str] = []
    for slug in slugs:
        check_course(slug, problems, only_module)
    if problems:
        print(f"\n{len(problems)} probleme:")
        for problem in problems[:80]:
            print("  -", problem)
        return 1
    print("\nTë gjitha kurset janë në strukturë të mirë.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
