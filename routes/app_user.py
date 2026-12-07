"""Zona e mësimit (/app) — kurset, leksionet, kuizet, progresi."""
from __future__ import annotations

import io
import random

from flask import (
    Blueprint,
    abort,
    current_app,
    flash,
    redirect,
    render_template,
    request,
    session,
    url_for,
)

import i18n
from services import content, lessons as lesson_service, progress
from services.auth import current_user

bp = Blueprint("learner", __name__, url_prefix="/app")


# ------------------------------------------------------------------ kuizi
def _shuffle_quiz(questions: list, q_order=None, o_order=None):
    """Përzien pyetjet DHE opsionet në renditje të rastësishme.

    Kthen (pyetjet e përziera, q_order_str, o_order_str). Renditja dërgohet
    me formën (hidden inputs) që vlerësimi të bëhet mbi të njëjtën renditje
    që pa përdoruesi — ndryshe përgjigjet do t'i shkruajnin te pyetja e gabuar.

    Mësim (2026-12-06): Andi — pyetjet gjithmonë të përziera, jo në të njëjtin
    vend, që të mos mund të mbahen mend nga vendi i pyetjes.
    """
    if not questions:
        return [], "", ""
    count = len(questions)
    if not (
        isinstance(q_order, list)
        and len(q_order) == count
        and sorted(q_order) == list(range(count))
    ):
        q_order = list(range(count))
        random.shuffle(q_order)
    ordered = []
    option_orders = []
    for position, question_index in enumerate(q_order):
        question = questions[question_index]
        options = question.get("options") or []
        size = len(options)
        permutation = None
        if o_order and position < len(o_order):
            candidate = o_order[position]
            if (
                isinstance(candidate, list)
                and len(candidate) == size
                and sorted(candidate) == list(range(size))
            ):
                permutation = candidate
        if permutation is None:
            permutation = list(range(size))
            random.shuffle(permutation)
        shuffled = dict(question)
        shuffled["options"] = [options[i] for i in permutation]
        ordered.append(shuffled)
        option_orders.append(permutation)
    q_order_str = ",".join(str(i) for i in q_order)
    o_order_str = ";".join(",".join(str(i) for i in perm) for perm in option_orders)
    return ordered, q_order_str, o_order_str


def _parse_orders(form) -> tuple[list, list]:
    """Lexon renditjen e përzier nga hidden inputs (q_order / o_order)."""
    q_order = []
    o_order = []
    raw_q = (form.get("q_order") or "").strip()
    raw_o = (form.get("o_order") or "").strip()
    if raw_q:
        try:
            q_order = [int(x) for x in raw_q.split(",") if x.strip()]
        except ValueError:
            q_order = []
    if raw_o:
        for group in raw_o.split(";"):
            group = group.strip()
            if not group:
                continue
            try:
                o_order.append([int(x) for x in group.split(",") if x.strip()])
            except ValueError:
                o_order.append([])
    return q_order, o_order


@bp.get("/")
def dashboard():
    lang = i18n.current_lang()
    courses = content.list_courses(lang)
    progress_map = progress.get_progress_map()
    user = current_user()
    org = None
    if user:
        from services import org_service

        org = org_service.current_org(user)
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
        user=user,
        org=org,
    )


@bp.post("/join")
def join_org():
    """Bashkohet me nj\u00eb organizat\u00ebn me kodin e bashk\u00ebsis\u00eb."""
    user = current_user()
    if not user:
        return redirect(url_for("auth.login", next=request.path))
    from services import org_service

    code = (request.form.get("code") or "").strip()
    ok, result = org_service.join_with_code(code, user["id"])
    if ok:
        flash(i18n.t("org_join_ok", name=result), "ok")
    else:
        flash(i18n.t(f"org_join_error_{result}"), "error")
    return redirect(url_for("learner.dashboard"))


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
    questions, q_order, o_order = _shuffle_quiz(item.get("quiz") or [])
    if not questions:
        return redirect(url_for("learner.lesson", slug=slug))
    return render_template(
        "app/quiz.html",
        lesson=item,
        questions=questions,
        q_order=q_order,
        o_order=o_order,
        demo=progress.demo_mode(),
    )


@bp.post("/lesson/<slug>/quiz")
def quiz_submit(slug: str):
    lang = i18n.current_lang()
    item = lesson_service.get_lesson(slug, lang)
    if not item:
        abort(404)
    questions, _, _ = _shuffle_quiz(
        item.get("quiz") or [], *_parse_orders(request.form)
    )
    total = len(questions) or 1
    correct = 0
    partial = 0
    results = []
    answers = {}
    earned_points = 0.0
    max_points = 0.0
    for index, question in enumerate(questions):
        chosen = request.form.getlist("q%d" % index)
        expected = [
            str(i) for i, option in enumerate(question.get("options") or []) if option.get("correct")
        ]
        expected_set = set(expected)
        chosen_set = set(chosen)
        hits = len(chosen_set & expected_set)
        false_positives = len(chosen_set - expected_set)
        points = float(question.get("points") or 10)
        max_points += points
        if expected_set and not false_positives and hits == len(expected_set):
            is_right = True
            full = True
            fraction = 1.0
        elif expected_set and not false_positives and hits > 0:
            # E di pjesërisht pyetjen → pranohet si "Saktë" me pikë parciale.
            is_right = True
            full = False
            fraction = hits / len(expected_set)
            partial += 1
        else:
            is_right = False
            full = False
            fraction = 0.0
        if is_right:
            correct += 1
        earned_points += points * fraction
        answers[str(index)] = chosen
        results.append(
            {
                "question": question,
                "chosen": chosen,
                "expected": expected,
                "correct": is_right,
                "full": full,
                "partial": fraction > 0 and not full,
                "hits": hits,
                "expected_count": len(expected_set),
                "false_positives": false_positives,
            }
        )
    score = int(round(earned_points * 100 / max_points)) if max_points else 0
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
        partial=partial,
        points_earned=int(round(earned_points)),
        points_max=int(round(max_points)),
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
            if attempt and attempt.get("status") in ("passed", "approved"):
                # Certifikata lëshohet VETËM pas provimit — pa miratim të adminit.
                certificate = progress.issue_certificate(
                    course["slug"], course["title"], int(attempt.get("score") or percent), lang
                )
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
    config = current_app_config()
    signer = (config.get("CERT_SIGNER_NAME") or "").strip() or (certificate.get("sponsor") or "")
    data = build_certificate_pdf(
        full_name=_demo_name(),
        course_title=certificate["course_title"],
        score=int(certificate.get("score") or 0),
        issued_at=certificate.get("issued_at") or "",
        code=certificate.get("code") or "",
        verify_url=verify_url,
        lang=lang,
        sponsor=certificate.get("sponsor") or "",
        signer=signer,
        contact=(config.get("CERT_CONTACT") or config.get("CONTACT_EMAIL") or ""),
        months=int(certificate.get("valid_months") or 12),
        issuer=(config.get("CERT_ISSUER") or "").strip() or None,
        duration_min=int(certificate.get("duration_min") or 0),
        serial=certificate.get("serial") or "",
        cert_type=certificate.get("certificate_type") or "completion",
        legal_note=(config.get("CERT_LEGAL_NOTE") or "").strip(),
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
    """URL-ja publike e appit (gjithmonë https në prod → linku i verifikimit është i sigurt)."""
    from services.http_security import public_base_url

    configured = current_app_config().get("PUBLIC_BASE_URL")
    return public_base_url(configured)


def current_app_config() -> dict:
    from flask import current_app

    return dict(current_app.config)
