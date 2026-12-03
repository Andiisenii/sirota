"""Leksionet dhe kuizet — nga DB kur është konfiguruar, përndryshe nga përmbajtja demo."""
from __future__ import annotations

from typing import Any, Optional

import i18n
from services.supabase_client import get_service_client, is_configured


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
            return rows
    return _demo_course_lessons(course_slug, lang)


def _demo_course_lessons(course_slug: str, lang: str) -> list[dict]:
    lessons = [item for item in _demo_lessons() if item.get("course_slug", "cyber-hygiene") == course_slug]
    return sorted(
        lessons,
        key=lambda item: (item.get("module_index", 0), item.get("lesson_index", 0)),
    )


def _db_lessons(course_slug: str, lang: str) -> Optional[list[dict]]:
    client = get_service_client()
    if not client:
        return None
    try:
        response = (
            client.table("lessons")
            .select("id, slug, module_id, sort_order, duration_min, passing_score, is_kids,"
                    " modules!inner(id, sort_order, course_id, courses!inner(slug),"
                    " module_translations(title, lang))")
            .eq("modules.courses.slug", course_slug)
            .order("modules.sort_order", desc=False)
            .order("sort_order", desc=False)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None

    result = []
    for row in rows:
        modules = row.get("modules") or []
        module = modules[0] if modules else {}
        translations = module.get("module_translations") or []
        title = ""
        for item in translations:
            if item.get("lang") == lang:
                title = item.get("title") or ""
                break
        courses = module.get("courses") or []
        course_slug = courses[0].get("slug") if courses else ""
        result.append(
            {
                "id": row.get("id"),
                "slug": row.get("slug"),
                "module_id": row.get("module_id"),
                "course_slug": course_slug,
                "module_title": title,
                "module_index": module.get("sort_order", 0),
                "lesson_index": row.get("sort_order", 0),
                "duration_min": row.get("duration_min", 5),
                "is_kids": row.get("is_kids", False),
                "title": row.get("slug"),
                "objectives": [],
                "body_md": "",
                "quiz": [],
            }
        )
    return result


def get_lesson(slug: str, lang: str = "sq") -> Optional[dict]:
    """Një leksion me kuizin e tij."""
    for item in _demo_lessons():
        if item.get("slug") == slug:
            return _localize_lesson(item, lang)
    if is_configured():
        rows = _db_lessons("", lang)
        for item in rows or []:
            if item.get("slug") == slug:
                return _localize_lesson(item, lang)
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
                "lessons": [],
            }
            index[key] = module
            modules.append(module)
        module["lessons"].append(lesson)
    return modules
