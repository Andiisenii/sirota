"""Rrugët e provimit të certifikimit (/exam/...).

Fluxi:
  GET  /exam/<slug>                      → rregullat + kushtet (duhet OK)
  POST /exam/<slug>/start                → krijon përpjekjen, kalon te pyetja 1
  GET  /exam/<slug>/a/<attempt_id>/q/<n> → pyetja n (një nga një)
  POST /exam/<slug>/a/<attempt_id>/q/<n> → ruajt përgjigjen → pyetja tjetër
  POST /exam/<slug>/a/<attempt_id>/violation → regjistron shkeljen (nga JS)
  POST /exam/<slug>/a/<attempt_id>/submit   → dorëzimi dhe vlerësimi
"""
from __future__ import annotations

import random

from flask import Blueprint, abort, current_app, redirect, render_template, request, session, url_for

import i18n
from services import content, exam as exam_service
from services.auth import current_user
from services.exam import seconds_left

bp = Blueprint("exam", __name__, url_prefix="/exam")


def _login_required():
    if not current_user():
        return redirect(url_for("auth.login", next=request.path))
    return None


def _course_or_404(slug: str) -> dict:
    for course in content.list_courses(i18n.current_lang(), published_only=False):
        if course.get("slug") == slug:
            return course
    abort(404)


def _attempt_or_404(attempt_id: str) -> dict:
    user = current_user()
    if not user:
        abort(404)
    attempt = exam_service.get_attempt(attempt_id, user["id"])
    if not attempt:
        abort(404)
    return attempt


def _ordered_questions(course_id: str, lang: str, attempt_id: str) -> list[dict]:
    """Pyetjet e provimit në renditje TË PËRZIER (shuffle).

    Renditja ruhet në session (me attempt_id si çelës) që të gjitha kërkesat
    e përpjekjes të shohin të njëjtën renditje — ndryshe përgjigjet do t'i
    shkruajnin te pyetja e gabuar.
    """
    questions = exam_service.course_questions(course_id, lang)
    if not questions:
        return questions
    key = f"exam_order_{attempt_id}"
    order = session.get(key)
    count = len(questions)
    valid = (
        isinstance(order, list)
        and len(order) == count
        and sorted(order) == list(range(count))
    )
    if not valid:
        order = list(range(count))
        random.shuffle(order)
        session[key] = order
    return [questions[i] for i in order]


@bp.get("/<slug>")
def intro(slug: str):
    guard = _login_required()
    if guard:
        return guard
    lang = i18n.current_lang()
    course = _course_or_404(slug)
    user = current_user()
    done, finished, total = exam_service.course_completed(user["id"], course.get("id"))
    questions = exam_service.course_questions(course.get("id"), lang)
    attempts = exam_service.user_attempts(user["id"], course.get("id"))
    return render_template(
        "app/exam_intro.html",
        course=course,
        done=done,
        finished=finished,
        total=total,
        question_count=len(questions),
        time_limit=exam_service.time_limit_minutes(course.get("level")),
        attempts=attempts,
        demo=False,
    )


@bp.post("/<slug>/start")
def start(slug: str):
    guard = _login_required()
    if guard:
        return guard
    lang = i18n.current_lang()
    course = _course_or_404(slug)
    user = current_user()
    done, _, _ = exam_service.course_completed(user["id"], course.get("id"))
    if not done:
        return redirect(url_for("exam.intro", slug=slug))
    existing = exam_service.active_attempt(user["id"], course.get("id"))
    if existing:
        return redirect(
            url_for("exam.question", slug=slug, attempt_id=existing.get("id"), index=1)
        )
    attempt = exam_service.start_attempt(user["id"], course)
    if not attempt:
        return redirect(url_for("exam.intro", slug=slug))
    session[f"exam_attempt_{course.get('id')}"] = attempt.get("id")
    return redirect(url_for("exam.question", slug=slug, attempt_id=attempt.get("id"), index=1))


@bp.get("/<slug>/a/<attempt_id>/q/<int:index>")
def question(slug: str, attempt_id: str, index: int):
    guard = _login_required()
    if guard:
        return guard
    lang = i18n.current_lang()
    attempt = _attempt_or_404(attempt_id)
    if attempt.get("status") == "invalidated":
        return redirect(url_for("exam.result", slug=slug, attempt_id=attempt_id))
    if attempt.get("status") in ("passed", "failed", "approved", "declined"):
        return redirect(url_for("exam.result", slug=slug, attempt_id=attempt_id))
    course = _course_or_404(slug)
    questions = _ordered_questions(course.get("id"), lang, attempt_id)
    if not questions:
        abort(404)
    if index < 1 or index > len(questions):
        return redirect(url_for("exam.result", slug=slug, attempt_id=attempt_id))
    remaining = seconds_left(attempt)
    if remaining <= 0:
        exam_service.submit_attempt(attempt)
        return redirect(url_for("exam.result", slug=slug, attempt_id=attempt_id))
    # Përgjigjet e dhëna më parë (që të mos humbin po u refreshon)
    saved = _saved_answers(attempt_id, questions[index - 1].get("id"))
    return render_template(
        "app/exam_question.html",
        course=course,
        attempt=attempt,
        question=questions[index - 1],
        index=index,
        total=len(questions),
        remaining=remaining,
        saved=saved,
        demo=False,
    )


@bp.post("/<slug>/a/<attempt_id>/q/<int:index>")
def answer(slug: str, attempt_id: str, index: int):
    guard = _login_required()
    if guard:
        return guard
    attempt = _attempt_or_404(attempt_id)
    course = _course_or_404(slug)
    questions = _ordered_questions(course.get("id"), i18n.current_lang(), attempt_id)
    if not questions or index < 1 or index > len(questions):
        return redirect(url_for("exam.result", slug=slug, attempt_id=attempt_id))
    question = questions[index - 1]
    chosen = request.form.getlist("choice")
    if not chosen:
        return redirect(url_for("exam.question", slug=slug, attempt_id=attempt_id, index=index))
    if not exam_service.save_answer(attempt, question.get("id"), chosen):
        exam_service.submit_attempt(attempt)
        return redirect(url_for("exam.result", slug=slug, attempt_id=attempt_id))
    # Tjetra pyetja = pyetja e parë e PA PËRGJIGJUR më pas (për të lejuar
    # kthimin mbrapa dhe ndryshimin e përgjigjeve pa humbur rrjedhën).
    answered = {row.get("question_id") for row in _answer_rows(attempt_id)}
    next_index = None
    for pos in range(index, len(questions)):
        if questions[pos].get("id") not in answered:
            next_index = pos + 1
            break
    if next_index is None:
        return redirect(url_for("exam.confirm", slug=slug, attempt_id=attempt_id))
    return redirect(url_for("exam.question", slug=slug, attempt_id=attempt_id, index=next_index))


@bp.get("/<slug>/a/<attempt_id>/confirm")
def confirm(slug: str, attempt_id: str):
    guard = _login_required()
    if guard:
        return guard
    attempt = _attempt_or_404(attempt_id)
    course = _course_or_404(slug)
    questions = _ordered_questions(course.get("id"), i18n.current_lang(), attempt_id)
    answered = len(_answer_rows(attempt_id))
    return render_template(
        "app/exam_confirm.html",
        course=course,
        attempt=attempt,
        answered=answered,
        total=len(questions),
        remaining=seconds_left(attempt),
        demo=False,
    )


@bp.post("/<slug>/a/<attempt_id>/submit")
def submit(slug: str, attempt_id: str):
    guard = _login_required()
    if guard:
        return guard
    attempt = _attempt_or_404(attempt_id)
    exam_service.submit_attempt(attempt)
    return redirect(url_for("exam.result", slug=slug, attempt_id=attempt_id))


@bp.post("/<slug>/a/<attempt_id>/violation")
def violation(slug: str, attempt_id: str):
    """Regjistron shkeljen (ndërrim tabi / copy-paste). Nuk kthen HTML."""
    attempt = _attempt_or_404(attempt_id)
    kind = (request.form.get("kind") or "unknown")[:40]
    index = request.form.get("index")
    try:
        index = int(index) if index is not None else None
    except (TypeError, ValueError):
        index = None
    attempt = exam_service.record_violation(attempt, kind, index)
    return {
        "status": attempt.get("status"),
        "violations": len(attempt.get("violations") or []),
        "limit": exam_service.max_violations(),
    }


@bp.get("/<slug>/a/<attempt_id>/result")
def result(slug: str, attempt_id: str):
    guard = _login_required()
    if guard:
        return guard
    attempt = _attempt_or_404(attempt_id)
    course = _course_or_404(slug)
    certificate = None
    if attempt.get("passed") or attempt.get("certificate_id"):
        from services import progress

        certificate = progress.get_certificate(course["slug"], i18n.current_lang())
    return render_template(
        "app/exam_result.html",
        course=course,
        attempt=attempt,
        violations=attempt.get("violations") or [],
        certificate=certificate,
        demo=False,
    )


def _answer_rows(attempt_id: str) -> list:
    from services.supabase_client import get_service_client

    client = get_service_client()
    if not client:
        return []
    try:
        response = (
            client.table("exam_answers")
            .select("question_id, chosen")
            .eq("attempt_id", attempt_id)
            .execute()
        )
        return getattr(response, "data", None) or []
    except Exception:
        return []


def _saved_answers(attempt_id: str, question_id: str) -> list:
    for row in _answer_rows(attempt_id):
        if row.get("question_id") == question_id:
            return [str(x) for x in (row.get("chosen") or [])]
    return []
