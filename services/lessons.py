"""Leksionet dhe kuizet — nga DB kur është konfiguruar, përndryshe nga përmbajtja demo."""
from __future__ import annotations

from typing import Any, Optional

from flask import current_app

import i18n
from services import quiz_extra
from services.supabase_client import as_list, get_service_client, is_configured


def _merge_extras(lesson: dict, lang: str) -> dict:
    """Shton pyetjet shtesë (në fund) te kuizi i leksionit.

    Mësim: indeksat e pyetjeve të mëparshme nuk ndryshohen (shtohen në fund),
    prandaj përpjekjet e vjetra të kuizit mbeten të vlefshme.
    Mësim 2: nuk mutohet dict-i burimor (DEMO_LESSONS) — përndryshe pyetjet
    shtesë do të shtoheshin dy herë (8 në vend të 5).
    """
    slug = lesson.get("slug")
    if not slug:
        return lesson
    extras = quiz_extra.localized_extras(slug, lang)
    if not extras:
        return lesson
    quiz = list(lesson.get("quiz") or [])
    known = {item.get("prompt") for item in quiz if isinstance(item.get("prompt"), str)}
    for item in extras:
        if item.get("prompt") and item.get("prompt") in known:
            continue
        quiz.append(item)
    out = dict(lesson)
    out["quiz"] = quiz
    return out


def _demo_lessons() -> list[dict]:
    try:
        from services.demo_content import DEMO_LESSONS
    except Exception:
        return []
    return DEMO_LESSONS


def _localized(value: Any, lang: str) -> Any:
    """Merr vlerën e saktës gjuhë; nëse mungon → sq."""
    if isinstance(value, dict):
        return value.get(lang) or value.get("sq") or ""
    return value


def get_course_lessons(course_slug: str, lang: str = "sq") -> list[dict]:
    """Leksionet e një kursi, të grupuara sipas modulit (të renditura)."""
    if is_configured():
        rows = _db_lessons(course_slug, lang)
        if rows is not None:
            return [_merge_extras(item, lang) for item in rows]
    items = _demo_course_lessons(course_slug, lang)
    return [_merge_extras(_localize_lesson(item, lang), lang) for item in items]


def _demo_course_lessons(course_slug: str, lang: str) -> list[dict]:
    lessons = [item for item in _demo_lessons() if item.get("course_slug", "cyber-hygiene") == course_slug]
    return sorted(
        lessons,
        key=lambda item: (item.get("module_index", 0), item.get("lesson_index", 0)),
    )


def _pick_lang(items: list, lang: str) -> dict:
    """Zgjedh translation-in e gjuhës së kërkuar (fallback: sq, pastaj i pari)."""
    for item in items or []:
        if item.get("lang") == lang:
            return item
    for item in items or []:
        if item.get("lang") == "sq":
            return item
    return (items or [{}])[0]


def _objectives(md: str) -> list:
    """Markdown-i i objektivave ('- ...') → listë."""
    out = []
    for line in (md or "").splitlines():
        line = line.strip()
        if line.startswith("- "):
            out.append(line[2:].strip())
    return out


def _db_quiz(client, lesson_id: str, lang: str) -> list:
    """Kuizi i leksionit nga DB (is_correct lexohet vetem nga serveri me service key)."""
    try:
        response = (
            client.table("quiz_questions")
            .select("id, type, points, sort_order, case_image_url,"
                    " quiz_question_translations(lang, prompt, scenario_md, explanation),"
                    " quiz_options(id, is_correct, sort_order, quiz_option_translations(lang, label))")
            .eq("lesson_id", lesson_id)
            .order("sort_order", desc=False)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return []

    quiz = []
    for question in rows:
        text = _pick_lang(question.get("quiz_question_translations") or [], lang)
        options = []
        for option in sorted(as_list(question.get("quiz_options")),
                             key=lambda o: o.get("sort_order") or 0):
            label = _pick_lang(option.get("quiz_option_translations") or [], lang)
            options.append(
                {
                    "label": label.get("label") or "",
                    "correct": bool(option.get("is_correct")),
                }
            )
        quiz.append(
            {
                "type": question.get("type") or "single",
                "points": question.get("points") or 10,
                "prompt": text.get("prompt") or "",
                "scenario_md": text.get("scenario_md") or "",
                "options": options,
                "explanation": text.get("explanation") or "",
            }
        )
    return quiz



def _pick_video(videos: list, lang: str) -> dict:
    """Videoja e leksionit për gjuhën aktuale (fallback: sq)."""
    items = [v for v in (videos or []) if v]
    if not items:
        return {}
    for item in items:
        if item.get("lang") == lang:
            return item
    for item in items:
        if item.get("lang") == "sq":
            return item
    return items[0]


def _storyboard(videos: list, lang: str) -> list:
    """Panelet e historisë (storyboard) për gjuhën aktuale."""
    video = _pick_video(videos, lang)
    story = video.get("storyboard") or {}
    if isinstance(story, list):
        return story
    return list(story.get(lang) or story.get("sq") or [])

def _db_lessons(course_slug: str, lang: str) -> Optional[list[dict]]:
    client = get_service_client()
    if not client:
        return None
    try:
        response = (
            client.table("lessons")
            .select("id, slug, module_id, sort_order, duration_min, passing_score, is_kids,"
                    " level, illustration,"
                    " lesson_translations(lang, title, body_md, objectives_md),"
                    " lesson_videos(lang, url, poster, duration_s, title, storyboard),"
                    " modules!inner(id, sort_order, level, course_id, courses!inner(slug),"
                    " module_translations(title, lang))")
            .eq("modules.courses.slug", course_slug)
            # NB: PostgREST nuk pranon 'modules.sort_order' (PGRST100) — duhet 'modules(sort_order)'
            .order("modules(sort_order)", desc=False)
            .order("sort_order", desc=False)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception as exc:  # noqa: BLE001
        current_app.logger.warning("db_lessons: %s (%s)", exc, course_slug)
        return None

    result = []
    for row in rows:
        modules = as_list(row.get("modules"))
        module = modules[0] if modules else {}
        translation = _pick_lang(module.get("module_translations") or [], lang)
        courses = as_list(module.get("courses"))
        lesson_text = _pick_lang(row.get("lesson_translations") or [], lang)
        result.append(
            {
                "id": row.get("id"),
                "slug": row.get("slug"),
                "module_id": row.get("module_id"),
                "course_slug": courses[0].get("slug") if courses else "",
                "module_title": translation.get("title") or "",
                "module_index": module.get("sort_order", 0),
                "lesson_index": row.get("sort_order", 0),
                "duration_min": row.get("duration_min", 5),
                "passing_score": row.get("passing_score", 80),
                "is_kids": row.get("is_kids", False),
                "level": row.get("level") or module.get("level") or "basics",
                "illustration": row.get("illustration") or "",
                "video": _pick_video(row.get("lesson_videos") or [], lang),
                "storyboard": _storyboard(row.get("lesson_videos") or [], lang),
                "title": lesson_text.get("title") or row.get("slug"),
                "objectives": _objectives(lesson_text.get("objectives_md") or ""),
                "body_md": lesson_text.get("body_md") or "",
                "quiz": _db_quiz(client, row.get("id"), lang),
            }
        )
    return result


def _db_lesson(slug: str, lang: str) -> Optional[dict]:
    """Një leksion i vetëm nga DB (me id reale - progresi duhet të shkruajë UUID)."""
    client = get_service_client()
    if not client:
        return None
    try:
        response = (
            client.table("lessons")
            .select("id, slug, module_id, sort_order, duration_min, passing_score, is_kids,"
                    " level, illustration,"
                    " lesson_translations(lang, title, body_md, objectives_md),"
                    " lesson_videos(lang, url, poster, duration_s, title, storyboard),"
                    " modules!inner(id, sort_order, level, course_id, courses!inner(slug),"
                    " module_translations(title, lang))")
            .eq("slug", slug)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception as exc:  # noqa: BLE001
        current_app.logger.warning("db_lesson %s: %s", slug, exc)
        return None
    if not rows:
        return None
    row = rows[0]
    modules = as_list(row.get("modules"))
    module = modules[0] if modules else {}
    translation = _pick_lang(module.get("module_translations") or [], lang)
    courses = as_list(module.get("courses"))
    lesson_text = _pick_lang(row.get("lesson_translations") or [], lang)
    return {
        "id": row.get("id"),
        "slug": row.get("slug"),
        "module_id": row.get("module_id"),
        "course_slug": courses[0].get("slug") if courses else "",
        "module_title": translation.get("title") or "",
        "module_index": module.get("sort_order", 0),
        "lesson_index": row.get("sort_order", 0),
        "duration_min": row.get("duration_min", 5),
        "passing_score": row.get("passing_score", 80),
        "is_kids": row.get("is_kids", False),
        "level": row.get("level") or module.get("level") or "basics",
        "illustration": row.get("illustration") or "",
        "video": _pick_video(row.get("lesson_videos") or [], lang),
        "storyboard": _storyboard(row.get("lesson_videos") or [], lang),
        "title": lesson_text.get("title") or row.get("slug"),
        "objectives": _objectives(lesson_text.get("objectives_md") or ""),
        "body_md": lesson_text.get("body_md") or "",
        "quiz": _db_quiz(client, row.get("id"), lang),
    }


def get_lesson(slug: str, lang: str = "sq") -> Optional[dict]:
    """Një leksion me kuizin e tij.

    Kur DB-ja është e konfiguruar, leksioni vjen nga DB (id reale për progresin);
    ndryshe përdoret përmbajtja demo.
    """
    if is_configured():
        item = _db_lesson(slug, lang)
        if item:
            return _merge_extras(item, lang)
    for item in _demo_lessons():
        if item.get("slug") == slug:
            return _merge_extras(_localize_lesson(item, lang), lang)
    if is_configured():
        rows = _db_lessons("", lang)
        for item in rows or []:
            if item.get("slug") == slug:
                return _merge_extras(_localize_lesson(item, lang), lang)
    return None


def _localize_lesson(item: dict, lang: str) -> dict:
    """Kthen leksionin me tituj/tTekst në gjuhën e zgjedhur."""
    out = dict(item)
    out["title"] = _localized(item.get("title"), lang)
    out["module_title"] = _localized(item.get("module_title"), lang)
    out["course_slug"] = item.get("course_slug") or "cyber-hygiene"
    out["objectives"] = _localized(item.get("objectives"), lang) or []
    out["body_md"] = _localized(item.get("body_md"), lang) or ""
    quiz = []
    for question in item.get("quiz") or []:
        quiz.append(
            {
                "type": question.get("type", "single"),
                "points": question.get("points", 10),
                "prompt": _localized(question.get("prompt"), lang),
                "scenario_md": _localized(question.get("scenario_md"), lang),
                "options": [
                    {
                        "label": _localized(option.get("label"), lang),
                        "correct": bool(option.get("correct")),
                    }
                    for option in question.get("options") or []
                ],
                "explanation": _localized(question.get("explanation"), lang),
            }
        )
    out["quiz"] = quiz
    return out


def group_by_module(lessons: list[dict]) -> list[dict]:
    """Grupon leksionet sipas modulit (ruaj renditjen)."""
    modules: list[dict] = []
    index: dict[str, dict] = {}
    for lesson in lessons:
        key = lesson.get("module_slug") or lesson.get("module_id") or "module"
        module = index.get(key)
        if module is None:
            module = {
                "slug": key,
                "title": lesson.get("module_title") or "",
                "index": lesson.get("module_index", 0),
                "level": lesson.get("level") or "basics",
                "lessons": [],
            }
            index[key] = module
            modules.append(module)
        module["lessons"].append(lesson)
    return modules
