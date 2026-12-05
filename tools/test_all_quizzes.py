"""Kontroll i TË GJITHA kuizeve: struktura + vlerësimi real (përmes app-it).

Përdorim:
    python tools/test_all_quizzes.py              # demo (pa DB)
    SIROTA_TEST_WITH_DB=1 python tools/test_all_quizzes.py   # me DB-në reale

Çfarë kontrollon për çdo leksion:
  1. Ka saktësisht 5 pyetje.
  2. Tipat: single + multi + scenario + true_false (+ 1 single).
  3. Çdo pyetje: 2–4 opsione; multi → ≥2 të sakta; të tjerat → saktësisht 1.
  4. Përkthimet: sq/en/mk të plotësura (prompt, opsione, shpjegim).
  5. Vlerësimi: duke u përgjigjur saktë → 100% (kërkesa reale te /app/.../quiz).
"""
from __future__ import annotations

import os
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

if os.environ.get("SIROTA_TEST_WITH_DB") != "1":
    for _key in ("SUPABASE_URL", "SUPABASE_ANON_KEY", "SUPABASE_SERVICE_KEY"):
        os.environ[_key] = ""

from app import create_app  # noqa: E402
from config import Config  # noqa: E402

REQUIRED_TYPES = {"single", "multi", "scenario", "true_false"}
LANGS = ("sq", "en", "mk")


def source_questions(slug: str) -> list[dict]:
    """Pyetjet në formatin burimor (me 3 gjuhë) — demo_content + shtesat + modulet e kurseve."""
    from services import quiz_extra
    from services.demo_content import DEMO_LESSONS

    items = []
    for lesson in DEMO_LESSONS:
        if lesson.get("slug") == slug:
            items.extend(lesson.get("quiz") or [])
            break
    if not items:
        # kurset e reja: pyetjet vijnë nga services/courses/<slug>/m*.py
        import importlib
        import os

        base = os.path.join(str(ROOT), "services", "courses")
        for course in sorted(os.listdir(base)):
            folder = os.path.join(base, course)
            if not os.path.isdir(folder) or course.startswith("__"):
                continue
            for name in sorted(os.listdir(folder)):
                if not name.endswith(".py") or name.startswith("__"):
                    continue
                try:
                    module = importlib.import_module(
                        f"services.courses.{course}.{name[:-3]}"
                    )
                except Exception:  # noqa: BLE001
                    continue
                for lesson in getattr(module, "LESSONS", []):
                    if lesson.get("slug") == slug:
                        items.extend(lesson.get("quiz") or [])
    items.extend(quiz_extra.extra_questions(slug))
    return items


def check_structure(slug: str, questions: list[dict]) -> list[str]:
    problems: list[str] = []
    if len(questions) != 5:
        problems.append(f"{slug}: ka {len(questions)} pyetje (duhet 5)")
    types = {q.get("type") for q in questions}
    missing = REQUIRED_TYPES - types
    if missing:
        problems.append(f"{slug}: mungojnë tipat {sorted(missing)}")
    for index, question in enumerate(questions, start=1):
        options = question.get("options") or []
        correct = [o for o in options if o.get("correct")]
        if not (2 <= len(options) <= 6):
            problems.append(f"{slug}#{index}: {len(options)} opsione (duhet 2–6)")
        if question.get("type") == "multi":
            if len(correct) < 2:
                problems.append(f"{slug}#{index}: multi me vetëm {len(correct)} të sakta")
        elif len(correct) != 1:
            problems.append(f"{slug}#{index}: {len(correct)} opsione të sakta (duhet 1)")
        for lang in LANGS:
            prompt = (question.get("prompt") or {}).get(lang) if isinstance(
                question.get("prompt"), dict
            ) else question.get("prompt")
            if not prompt:
                problems.append(f"{slug}#{index}: pa prompt në {lang}")
            explanation = (question.get("explanation") or {}).get(lang) if isinstance(
                question.get("explanation"), dict
            ) else question.get("explanation")
            if not explanation:
                problems.append(f"{slug}#{index}: pa shpjegim në {lang}")
            for option in options:
                label = (option.get("label") or {}).get(lang) if isinstance(
                    option.get("label"), dict
                ) else option.get("label")
                if not label:
                    problems.append(f"{slug}#{index}: opsion pa etiketë në {lang}")
    return problems


def check_grading(app, lessons: list[dict]) -> list[str]:
    """Simulon përgjigjet e sakta dhe kërkon 100% nga faqja e rezultatit."""
    problems: list[str] = []
    with app.test_client() as client:
        for lesson in lessons:
            slug = lesson.get("slug")
            questions = lesson.get("quiz") or []
            if not questions:
                problems.append(f"{slug}: pa pyetje")
                continue
            # merr tokenin CSRF nga faqja e kuizit
            page = client.get(f"/app/lesson/{slug}/quiz")
            token = ""
            match = re.search(r'name="_csrf" value="([^"]+)"', page.data.decode("utf-8", "replace"))
            if match:
                token = match.group(1)
            payload = {}
            for index, question in enumerate(questions):
                correct = [
                    str(position)
                    for position, option in enumerate(question.get("options") or [])
                    if option.get("correct")
                ]
                payload[f"q{index}"] = correct
            if token:
                payload["_csrf"] = token
            response = client.post(f"/app/lesson/{slug}/quiz", data=payload)
            body = response.data.decode("utf-8", "replace")
            if response.status_code != 200:
                problems.append(f"{slug}: POST /quiz -> HTTP {response.status_code}")
            elif "100%" not in body:
                problems.append(f"{slug}: me përgjigjet e sakta nuk doli 100%")
            # kontrollo edhe numrin e opsioneve të shënuara në faqe
            wrong = body.count("Jo saktë") + body.count("Not correct") + body.count("Неточно")
            if wrong:
                problems.append(f"{slug}: {wrong} pyetje u shënuan gabim me përgjigjet e sakta")
    return problems


def main() -> int:
    app = create_app(Config)
    app.config.update(TESTING=True)

    from services import content, lessons as lesson_service

    problems: list[str] = []
    total_lessons = 0
    total_questions = 0
    with app.app_context():
        courses = content.list_courses("sq", published_only=False)
        for course in courses:
            slug = course.get("slug")
            items = lesson_service.get_course_lessons(slug, "sq")
            for lesson in items:
                total_lessons += 1
                source = source_questions(lesson.get("slug"))
                total_questions += len(source)
                problems.extend(check_structure(lesson.get("slug"), source))
                # kuizi i lokalizuar duhet të jetë 5 gjithashtu
                localized = lesson.get("quiz") or []
                if len(localized) != 5:
                    problems.append(
                        f"{lesson.get('slug')}: kuizi i renderuar ka {len(localized)} pyetje (duhet 5)"
                    )
                for question in localized:
                    if question.get("type") == "multi":
                        n = sum(1 for o in question.get("options") or [] if o.get("correct"))
                        if n < 2:
                            problems.append(f"{lesson.get('slug')}: multi pa 2 të sakta (render)")
        print(f"Kurset: {len(courses)} | leksionet: {total_lessons} | pyetjet: {total_questions}")

        # vlerësimi real (për të gjitha kurset)
        for course in courses:
            demo_lessons = lesson_service.get_course_lessons(course.get("slug"), "sq")
            problems.extend(check_grading(app, demo_lessons))

    if problems:
        print("\nPROBLEME:")
        for item in problems:
            print("  -", item)
        return 1
    print("OK: të gjitha kuizet kanë 5 pyetje, tipat e saktë dhe vlerësimi 100%.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
