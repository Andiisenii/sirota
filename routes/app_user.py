"""Zona e mësimit (/app) — kurset, leksionet, kuizet, progresi."""
from __future__ import annotations

import io

from flask import Blueprint, abort, current_app, redirect, render_template, request, session, url_for

import i18n
from services import content, lessons as lesson_service, progress
from services.auth import current_user

bp = Blueprint("learner", __name__, url_prefix="/app")


@bp.get("/")
def dashboard():
    lang = i18n.current_lang()
    courses = content.list_courses(lang)
    progress_map = progress.get_progress_map()
    rows = []
    for course in courses:
        items = lesson_service.get_course_lessons(course["slug"], lang)
        rows.append(
            {
                "course": course,
                "lessons": items,
                "total": len(items),
                "done": sum(
                    1 for item in items if (progress_map.get(item["slug"]) or {}).get("completed")
                ),
                "percent": progress.course_percent(items, progress_map),
            }
        )
    return render_template(
        "app/dashboard.html",
        rows=rows,
        progress_map=progress_map,
        demo=progress.demo_mode(),
        user=current_user(),
    )


@bp.get("/course/<slug>")
def course(slug: str):
    lang = i18n.current_lang()
    course_item = content.get_course(slug, lang)
    if not course_item:
        abort(404)
    items = lesson_service.get_course_lessons(slug, lang)
    progress_map = progress.get_progress_map()
    modules = lesson_service.group_by_module(items)
    for module in modules:
        module["done"] = sum(
            1 for item in module["lessons"] if (progress_map.get(item["slug"]) or {}).get("completed")
        )
    total = len(items)
    done = sum(1 for item in items if (progress_map.get(item["slug"]) or {}).get("completed"))
    return render_template(
        "app/course.html",
        course=course_item,
        modules=modules,
        progress_map=progress_map,
        percent=progress.course_percent(items, progress_map),
        done=done,
        total=total,
        demo=progress.demo_mode(),
    )


@bp.get("/lesson/<slug>")
def lesson(slug: str):
    lang = i18n.current_lang()
    item = lesson_service.get_lesson(slug, lang)
    if not item:
        return render_template("app/lesson_missing.html"), 404
    progress_map = progress.get_progress_map()
    state = progress_map.get(slug) or {}
    return render_template(
        "app/lesson.html",
        lesson=item,
        state=state,
        demo=progress.demo_mode(),
    )


@bp.post("/lesson/<slug>/complete")
def lesson_complete(slug: str):
    lang = i18n.current_lang()
    item = lesson_service.get_lesson(slug, lang)
    if not item:
        abort(404)
    progress.mark_lesson_complete(item.get("id") or slug, slug)
    return redirect(url_for("learner.quiz", slug=slug))


@bp.get("/lesson/<slug>/quiz")
def quiz(slug: str):
    lang = i18n.current_lang()
    item = lesson_service.get_lesson(slug, lang)
    if not item:
        abort(404)
    questions = item.get("quiz") or []
    if not questions:
        return redirect(url_for("learner.lesson", slug=slug))
    return render_template(
        "app/quiz.html",
        lesson=item,
        questions=questions,
        demo=progress.demo_mode(),
    )


@bp.post("/lesson/<slug>/quiz")
def quiz_submit(slug: str):
    lang = i18n.current_lang()
    item = lesson_service.get_lesson(slug, lang)
    if not item:
        abort(404)
    questions = item.get("quiz") or []
    total = sum(len(q.get("options") or []) for q in questions) or 1
    correct = 0
    results = []
    answers = {}
    for index, question in enumerate(questions):
        chosen = request.form.getlist("q%d" % index)
        expected = [
            str(i) for i, option in enumerate(question.get("options") or []) if option.get("correct")
        ]
        is_right = sorted(chosen) == sorted(expected)
        if is_right:
            correct += 1
        answers[str(index)] = chosen
        results.append(
            {
                "question": question,
                "chosen": chosen,
                "expected": expected,
                "correct": is_right,
            }
        )
    score = int(round(correct * 100 / len(questions))) if questions else 0
    passed = score >= int(item.get("passing_score", 80) or 80)
    progress.record_quiz_attempt(item.get("id") or slug, slug, score, passed, answers)
    return render_template(
        "app/quiz_result.html",
        lesson=item,
        results=results,
        score=score,
        passed=passed,
        total=len(questions),
        correct=correct,
        demo=progress.demo_mode(),
    )


# ------------------------------------------------------------------ certifikatat
@bp.get("/certificates")
def certificates():
    """Certifikatat.

    - Kurs pa provim (ose pa databazë = demo) → certifikata lëshohet nëse kursi përfundoi.
    - Kurs me provim → certifikata lëshohet vetëm pasi admini e verifikon përpjekjen.
    """
    from services import exam as exam_service
    from services.auth import current_user

    lang = i18n.current_lang()
    progress_map = progress.get_progress_map()
    user = current_user()
    rows = []
    for course in content.list_courses(lang):
        items = lesson_service.get_course_lessons(course["slug"], lang)
        percent = progress.course_percent(items, progress_map)
        if percent < 100:
            continue
        certificate = progress.get_certificate(course["slug"], lang)
        attempt = None
        has_exam = exam_service.course_has_exam(course.get("id")) if course.get("id") else False
        if not certificate and not has_exam:
            # Kurs pa provim: certifikata ndiqet automatikisht pas përfundimit.
            certificate = progress.issue_certificate(
                course["slug"], course["title"], percent, lang
            )
        if user and course.get("id") and not certificate and has_exam:
            attempt = exam_service.latest_attempt(user["id"], course["id"])
        rows.append(
            {
                "course": course,
                "certificate": certificate,
                "attempt": attempt,
                "percent": percent,
            }
        )
    return render_template(
        "app/certificates.html",
        rows=rows,
        demo=progress.demo_mode(),
    )


@bp.get("/certificate/<slug>.pdf")
def certificate_pdf(slug: str):
    from flask import send_file

    from services.certificates import build_certificate_pdf

    lang = i18n.current_lang()
    certificate = progress.get_certificate(slug, lang)
    if not certificate:
        abort(404)
    base_url = current_base_url()
    verify_url = f"{base_url}/verify/{certificate['verify_slug']}"
    data = build_certificate_pdf(
        full_name=_demo_name(),
        course_title=certificate["course_title"],
        score=int(certificate.get("score") or 0),
        issued_at=certificate.get("issued_at") or "",
        code=certificate.get("code") or "",
        verify_url=verify_url,
        lang=lang,
    )
    return send_file(
        io.BytesIO(data),
        mimetype="application/pdf",
        as_attachment=True,
        download_name=f"sirota-{certificate.get('code', 'certifikat')}.pdf",
    )


def _demo_name() -> str:
    from services.auth import current_user

    user = current_user()
    if user and user.get("full_name"):
        return user["full_name"]
    return "Përdorues Demo"


def current_base_url() -> str:
    from flask import request

    from config import Config

    configured = current_app_config().get("PUBLIC_BASE_URL")
    if configured and configured.startswith("http"):
        return configured.rstrip("/")
    return request.host_url.rstrip("/")


def current_app_config() -> dict:
    from flask import current_app

    return dict(current_app.config)
