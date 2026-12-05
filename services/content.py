"""Përmbajtja e kurset — nga Supabase nëse është konfiguruar, përndryshe nga të dhënat demo.

Demo-data mundëson që faqja të duket dhe të testohet pa databazë (zhvillim i shpejtë).
"""
from __future__ import annotations

from typing import Any, Optional

from flask import current_app

from services.demo_data import DEMO_COURSES
from services.supabase_client import as_list, get_service_client, is_configured

# kurset demo (përmbajtja vjen nga DB kur ekziston)
def _demo_courses(lang: str) -> list[dict]:
    courses = []
    for item in DEMO_COURSES:
        courses.append(
            {
                "slug": item["slug"],
                "audience": item["audience"],
                "level": item["level"],
                "duration_min": item["duration_min"],
                "modules": item["modules"],
                "lesson_count": item["lesson_count"],
                "is_published": item.get("is_published", True),
                "title": item["title"][lang],
                "summary": item["summary"][lang],
                "source": "demo",
            }
        )
    return courses


def list_courses(lang: str = "sq", published_only: bool = True) -> list[dict]:
    """Kurset për katalogun."""
    if is_configured():
        rows = _fetch_courses(lang, published_only)
        if rows is not None:
            return rows
    return _demo_courses(lang)


def _fetch_courses(lang: str, published_only: bool) -> Optional[list[dict]]:
    client = get_service_client()
    if not client:
        return None
    try:
        query = (
            client.table("courses")
            .select(
                "id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months,"
                " course_translations(title, summary, lang),"
                " modules(id, lessons(id))"
            )
            .eq("course_translations.lang", lang)
            .order("sort_order", desc=False)
        )
        if published_only:
            query = query.eq("is_published", True)
        response = query.execute()
        rows = getattr(response, "data", None) or []
    except Exception:
        return None

    courses = []
    for row in rows:
        translations = row.get("course_translations") or []
        translation = translations[0] if translations else {}
        modules = as_list(row.get("modules"))
        # NB: 'lessons' varet nga 'modules' (nuk ka FK courses->lessons) - numerojmë nëpër module.
        lesson_count = sum(len(as_list(m.get("lessons"))) for m in modules)
        courses.append(
            {
                "id": row.get("id"),
                "slug": row.get("slug"),
                "audience": row.get("audience"),
                "level": row.get("level"),
                "duration_min": row.get("duration_min") or 0,
                "modules": len(modules),
                "lesson_count": lesson_count,
                "cert_valid_months": row.get("cert_valid_months") or 12,
                "title": translation.get("title") or row.get("slug"),
                "summary": translation.get("summary") or "",
                "is_published": row.get("is_published"),
                "source": "db",
            }
        )
    return courses


def get_course(slug: str, lang: str = "sq") -> Optional[dict]:
    """Një kurs i vetëm me modulet dhe leksionet (të grupuara)."""
    for item in list_courses(lang, published_only=False):
        if item["slug"] == slug:
            return item
    return None


def stats() -> dict:
    """Numrat për faqenë kryesore (kurse, mësues, certifikata)."""
    courses = list_courses("sq")
    lessons = sum(c.get("lesson_count", 0) for c in courses)
    return {
        "courses": len(courses),
        "lessons": lessons,
        "languages": 3,
    }
