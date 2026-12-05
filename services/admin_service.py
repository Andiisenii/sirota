"""Sirota — shërbimi i panelit të administratorit (CRUD i përmbajtjes).

Rregullat:
- Të gjitha shkruarjet bëhen me klientin e shërbimit (service key), jo me anon key.
- Përkthimet (sq/en/mk) ruhen me ``upsert(..., on_conflict=...)``.
- Opsionet që hiqen fshihen me ``delete()``.
- Kur Supabase s'është konfiguruar, asnjë funksion nuk bën crash: kthen vlera bosh.

Ky modul nuk prek ``services/content.py`` as ``services/lessons.py`` — ai është
shtresa e dedikuar e panelit admin.
"""
from __future__ import annotations

from typing import Any, Iterable, Mapping, Optional, Sequence

from services.supabase_client import as_list, get_service_client
from services.supabase_client import is_configured as _supabase_is_configured

# ------------------------------------------------------------------ konstantet
LANGS: tuple[str, ...] = ("sq", "en", "mk")

COURSE_FIELDS: tuple[str, ...] = ("title", "summary", "description_md")
LESSON_FIELDS: tuple[str, ...] = ("title", "body_md", "objectives_md", "source_refs")
QUESTION_FIELDS: tuple[str, ...] = ("prompt", "scenario_md", "explanation")
OPTION_FIELDS: tuple[str, ...] = ("label",)

# Emri i fushës në formë (pa gjuhën) për kolonat që nuk përputhen me të.
FORM_NAMES: dict[str, str] = {
    "description_md": "description",
    "body_md": "body",
    "objectives_md": "objectives",
    "scenario_md": "scenario",
}

AUDIENCES: tuple[str, ...] = ("employees", "parents", "teachers", "kids_6_10", "kids_11_14")
LEVELS: tuple[str, ...] = ("basics", "intermediate", "advanced")
CONTENT_STATUSES: tuple[str, ...] = ("draft", "review", "published")
QUIZ_TYPES: tuple[str, ...] = ("single", "multi", "scenario", "true_false")

DEFAULT_AUDIENCE = "employees"
DEFAULT_LEVEL = "basics"
DEFAULT_STATUS = "draft"
DEFAULT_DURATION = 5
DEFAULT_PASSING_SCORE = 80
DEFAULT_CERT_MONTHS = 12


# ------------------------------------------------------------------ baza
def is_configured() -> bool:
    """True kur Supabase ka URL + anon key (përmbajtja reale)."""
    from services import supabase_client

    checker = getattr(supabase_client, "is_configured", _supabase_is_configured)
    return bool(checker())


def service_client():
    """Klienti i shërbimit (ose None nëse s'është konfiguruar)."""
    return get_service_client()


def db_reachable() -> bool:
    """True kur klienti i shërbimit ekziston (DB e lidhur dhe e përdorshme)."""
    return service_client() is not None


def status() -> dict:
    """Gjendja e DB-së për panelin."""
    client = service_client()
    return {
        "configured": is_configured(),
        "service": client is not None,
    }


def _fetch(build):
    """Ndërton dhe ekzekuton një query; kthen rreshtat ose None (pa klient/gabim)."""
    client = service_client()
    if client is None:
        return None
    try:
        response = build(client).execute()
    except Exception:
        return None
    return getattr(response, "data", None) or []


def _insert(table: str, values: dict) -> Optional[dict]:
    client = service_client()
    if client is None:
        return None
    try:
        response = client.table(table).insert(values).execute()
    except Exception:
        return None
    rows = getattr(response, "data", None) or []
    return rows[0] if rows else None


def _update(table: str, row_id: str, values: dict) -> bool:
    client = service_client()
    if client is None or not row_id:
        return False
    try:
        client.table(table).update(values).eq("id", row_id).execute()
    except Exception:
        return False
    return True


def _upsert(table: str, rows: list[dict], on_conflict: str) -> bool:
    client = service_client()
    if client is None or not rows:
        return False
    try:
        client.table(table).upsert(rows, on_conflict=on_conflict).execute()
    except Exception:
        return False
    return True


def _delete(table: str, row_id: str) -> bool:
    client = service_client()
    if client is None or not row_id:
        return False
    try:
        client.table(table).delete().eq("id", row_id).execute()
    except Exception:
        return False
    return True


# ------------------------------------------------------------------ ndihmësit e payload-it
def _to_bool(value: Any) -> bool:
    return str(value or "").strip().lower() in ("1", "on", "true", "yes", "po")


def _to_int(value: Any, default: int = 0) -> int:
    try:
        return int(str(value).strip())
    except (TypeError, ValueError):
        return default


def _clean(value: Any) -> str:
    return str(value or "").strip()


def build_translation_rows(
    fields: Sequence[str],
    data: Mapping[str, str],
    required: Optional[str] = None,
) -> list[dict]:
    """Normalizon payload-in e formës në rreshta përkthimi (një rresht për gjuhë).

    Emrat e fushave: ``<field>_<lang>`` (sq/en/mk). Rreshti shtohet vetëm nëse
    fusha e detyrueshme (default: e para) ka vlerë — që të mos krijohen tituj
    bosh në DB.
    """
    fields = tuple(fields)
    if not fields:
        return []
    required = required or fields[0]
    rows: list[dict] = []
    for lang in LANGS:
        row: dict[str, Any] = {"lang": lang}
        for field in fields:
            form_name = FORM_NAMES.get(field, field)
            row[field] = _clean(data.get(f"{form_name}_{lang}"))
        if row.get(required):
            rows.append(row)
    return rows


# alias i mbajtur për lehtësi referimi
_translation_payload = build_translation_rows


def build_course_payload(form: Mapping[str, str]) -> dict:
    """Payload-i i formës së kursit (fusha e kursit + përkthimet)."""
    audience = _clean(form.get("audience")) or DEFAULT_AUDIENCE
    level = _clean(form.get("level")) or DEFAULT_LEVEL
    if audience not in AUDIENCES:
        audience = DEFAULT_AUDIENCE
    if level not in LEVELS:
        level = DEFAULT_LEVEL
    fields = {
        "audience": audience,
        "level": level,
        "is_published": _to_bool(form.get("is_published")),
        "sort_order": _to_int(form.get("sort_order"), 0),
        "cert_valid_months": _to_int(form.get("cert_valid_months"), DEFAULT_CERT_MONTHS),
    }
    return {"fields": fields, "translations": build_translation_rows(COURSE_FIELDS, form)}


def build_lesson_payload(form: Mapping[str, str]) -> dict:
    """Payload-i i formës së leksionit (fushat + përkthimet)."""
    status_value = _clean(form.get("content_status")) or DEFAULT_STATUS
    if status_value not in CONTENT_STATUSES:
        status_value = DEFAULT_STATUS
    fields = {
        "duration_min": _to_int(form.get("duration_min"), DEFAULT_DURATION),
        "passing_score": _to_int(form.get("passing_score"), DEFAULT_PASSING_SCORE),
        "content_status": status_value,
        "is_kids": _to_bool(form.get("is_kids")),
    }
    return {"fields": fields, "translations": build_translation_rows(LESSON_FIELDS, form)}


def _blank_translations(fields: Sequence[str]) -> dict:
    return {lang: {field: "" for field in fields} for lang in LANGS}


def blank_question(index: int = 0) -> dict:
    """Një pyetje e re (bosh) për draft-in e kuizit."""
    return {
        "id": "",
        "type": "single",
        "points": 10,
        "sort_order": index + 1,
        "case_image_url": "",
        "explanation_key": "",
        "translations": _blank_translations(QUESTION_FIELDS),
        "options": [blank_option(0)],
    }


def blank_option(index: int = 0) -> dict:
    """Një opsion i ri (bosh) për draft-in e kuizit."""
    return {
        "id": "",
        "is_correct": False,
        "sort_order": index + 1,
        "translations": _blank_translations(OPTION_FIELDS),
    }


def _indices(pattern: str, form: Mapping[str, str]) -> list[int]:
    """Gjen indekset numerikë në emrat e fushave (pa DB)."""
    found: set[int] = set()
    prefix_len = len(pattern)
    for name in form.keys():
        if not name.startswith(pattern):
            continue
        head = name[prefix_len:].split("_", 1)[0]
        if head.isdigit():
            found.add(int(head))
    return sorted(found)


def build_quiz_draft(form: Mapping[str, str]) -> list[dict]:
    """Ndërton draft-in e kuizit nga payload-i i formës (funksion i pastër, pa DB)."""
    draft: list[dict] = []
    for q_index in _indices("q", form):
        translations = _blank_translations(QUESTION_FIELDS)
        for lang in LANGS:
            translations[lang]["prompt"] = _clean(form.get(f"q{q_index}_prompt_{lang}"))
            translations[lang]["scenario_md"] = _clean(form.get(f"q{q_index}_scenario_{lang}"))
            translations[lang]["explanation"] = _clean(form.get(f"q{q_index}_explanation_{lang}"))

        options: list[dict] = []
        for o_index in _indices(f"q{q_index}_opt", form):
            option_translations = _blank_translations(OPTION_FIELDS)
            for lang in LANGS:
                option_translations[lang]["label"] = _clean(
                    form.get(f"q{q_index}_opt{o_index}_label_{lang}")
                )
            options.append(
                {
                    "id": _clean(form.get(f"q{q_index}_opt{o_index}_id")),
                    "is_correct": _to_bool(form.get(f"q{q_index}_opt{o_index}_correct")),
                    "sort_order": o_index + 1,
                    "translations": option_translations,
                }
            )

        q_type = _clean(form.get(f"q{q_index}_type")) or "single"
        if q_type not in QUIZ_TYPES:
            q_type = "single"
        draft.append(
            {
                "id": _clean(form.get(f"q{q_index}_id")),
                "type": q_type,
                "points": _to_int(form.get(f"q{q_index}_points"), 10),
                "sort_order": _to_int(form.get(f"q{q_index}_sort"), q_index + 1),
                "case_image_url": _clean(form.get(f"q{q_index}_case_image_url")),
                "explanation_key": _clean(form.get(f"q{q_index}_explanation_key")),
                "translations": translations,
                "options": options,
            }
        )
    return draft


# ------------------------------------------------------------------ leximi
def list_courses() -> list[dict]:
    """Kurset me gjuhët e përkthira, numrin e moduleve dhe leksioneve."""
    rows = _fetch(
        lambda c: c.table("courses")
        .select(
            "id, slug, audience, level, duration_min, is_published, sort_order,"
            " cert_valid_months, course_translations(lang, title)"
        )
        .order("sort_order", desc=False)
    )
    if rows is None:
        return []
    modules = _fetch(
        lambda c: c.table("modules").select("id, course_id")
    ) or []
    lessons = _fetch(
        lambda c: c.table("lessons").select("id, module_id")
    ) or []
    lessons_per_module: dict[str, int] = {}
    for lesson in lessons:
        key = lesson.get("module_id") or ""
        lessons_per_module[key] = lessons_per_module.get(key, 0) + 1
    modules_per_course: dict[str, int] = {}
    for module in modules:
        key = module.get("course_id") or ""
        modules_per_course[key] = modules_per_course.get(key, 0) + 1

    result = []
    for row in rows:
        translations = row.get("course_translations") or []
        titles = {}
        for item in translations:
            lang = item.get("lang")
            if lang:
                titles[lang] = item.get("title") or ""
        langs = sorted(titles.keys())
        result.append(
            {
                "id": row.get("id"),
                "slug": row.get("slug"),
                "audience": row.get("audience"),
                "level": row.get("level"),
                "duration_min": row.get("duration_min") or 0,
                "is_published": bool(row.get("is_published")),
                "sort_order": row.get("sort_order") or 0,
                "cert_valid_months": row.get("cert_valid_months") or 0,
                "langs": langs,
                "titles": titles,
                "title": titles.get("sq") or titles.get("en") or titles.get("mk") or row.get("slug"),
                "modules_count": modules_per_course.get(row.get("id") or "", 0),
                "lessons_count": sum(
                    lessons_per_module.get(module.get("id") or "", 0)
                    for module in modules
                    if (module.get("course_id") or "") == (row.get("id") or "")
                ),
            }
        )
    return result


def get_course(course_id: str) -> Optional[dict]:
    """Një kurs me përkthimet, modulet dhe leksionet e tij."""
    rows = _fetch(
        lambda c: c.table("courses")
        .select(
            "id, slug, audience, level, duration_min, is_published, sort_order,"
            " cert_valid_months, course_translations(id, lang, title, summary, description_md)"
        )
        .eq("id", course_id)
        .limit(1)
    )
    if not rows:
        return None
    row = rows[0]

    translations: dict[str, dict] = {}
    for item in row.get("course_translations") or []:
        lang = item.get("lang")
        if not lang:
            continue
        translations[lang] = {
            "id": item.get("id"),
            "title": item.get("title") or "",
            "summary": item.get("summary") or "",
            "description_md": item.get("description_md") or "",
        }

    module_rows = _fetch(
        lambda c: c.table("modules")
        .select("id, course_id, sort_order, module_translations(lang, title)")
        .eq("course_id", course_id)
        .order("sort_order", desc=False)
    ) or []
    module_ids = [m.get("id") for m in module_rows if m.get("id")]
    lesson_rows = _fetch(
        lambda c: c.table("lessons")
        .select(
            "id, module_id, slug, sort_order, duration_min, passing_score, is_kids,"
            " content_status, lesson_translations(lang)"
        )
        .in_("module_id", module_ids)
        .order("sort_order", desc=False)
    ) if module_ids else []
    lesson_rows = lesson_rows or []
    for lesson in lesson_rows:
        lesson["langs"] = sorted(
            {item.get("lang") for item in (lesson.get("lesson_translations") or []) if item.get("lang")}
        )

    modules = []
    for module in module_rows:
        module_title = ""
        for item in module.get("module_translations") or []:
            if item.get("lang") == "sq" and item.get("title"):
                module_title = item["title"]
                break
        modules.append(
            {
                "id": module.get("id"),
                "sort_order": module.get("sort_order") or 0,
                "title": module_title,
                "lessons": [
                    lesson for lesson in lesson_rows if lesson.get("module_id") == module.get("id")
                ],
            }
        )

    return {
        "id": row.get("id"),
        "slug": row.get("slug"),
        "audience": row.get("audience") or DEFAULT_AUDIENCE,
        "level": row.get("level") or DEFAULT_LEVEL,
        "duration_min": row.get("duration_min") or 0,
        "is_published": bool(row.get("is_published")),
        "sort_order": row.get("sort_order") or 0,
        "cert_valid_months": row.get("cert_valid_months") or 0,
        "translations": translations,
        "langs": sorted(translations.keys()),
        "modules": modules,
        "lessons": lesson_rows,
    }


def list_lessons(course_id: Optional[str] = None) -> list[dict]:
    """Leksionet (me titujt e përkthirë dhe kursin përkatës)."""
    def build(client):
        query = (
            client.table("lessons")
            .select(
                "id, module_id, slug, sort_order, duration_min, passing_score, is_kids,"
                " content_status, lesson_translations(lang, title),"
                " modules!inner(id, sort_order, course_id, courses!inner(id, slug),"
                " module_translations(lang, title))"
            )
            .order("sort_order", desc=False)
        )
        if course_id:
            query = query.eq("modules.course_id", course_id)
        return query

    rows = _fetch(build)
    if rows is None:
        return []
    result = []
    for row in rows:
        translations = row.get("lesson_translations") or []
        titles = {t.get("lang"): (t.get("title") or "") for t in translations if t.get("lang")}
        modules = as_list(row.get("modules"))
        module = modules[0] if modules else {}
        courses = as_list(module.get("courses"))
        course = courses[0] if courses else {}
        module_titles = {t.get("lang"): (t.get("title") or "") for t in (module.get("module_translations") or []) if t.get("lang")}
        result.append(
            {
                "id": row.get("id"),
                "slug": row.get("slug"),
                "module_id": row.get("module_id"),
                "module_title": module_titles.get("sq") or module_titles.get("en") or "",
                "course_id": course.get("id") or module.get("course_id"),
                "course_slug": course.get("slug") or "",
                "duration_min": row.get("duration_min") or 0,
                "passing_score": row.get("passing_score") or 0,
                "is_kids": bool(row.get("is_kids")),
                "content_status": row.get("content_status") or DEFAULT_STATUS,
                "langs": sorted(titles.keys()),
                "titles": titles,
                "title": titles.get("sq") or titles.get("en") or titles.get("mk") or row.get("slug"),
            }
        )
    return result


def get_lesson(lesson_id: str) -> Optional[dict]:
    """Një leksion me përkthimet, modulin dhe kursin."""
    rows = _fetch(
        lambda c: c.table("lessons")
        .select(
            "id, module_id, slug, sort_order, duration_min, passing_score, is_kids,"
            " is_required, content_status,"
            " lesson_translations(id, lang, title, body_md, objectives_md, source_refs)"
        )
        .eq("id", lesson_id)
        .limit(1)
    )
    if not rows:
        return None
    row = rows[0]

    translations: dict[str, dict] = {}
    for item in row.get("lesson_translations") or []:
        lang = item.get("lang")
        if not lang:
            continue
        translations[lang] = {
            "id": item.get("id"),
            "title": item.get("title") or "",
            "body_md": item.get("body_md") or "",
            "objectives_md": item.get("objectives_md") or "",
            "source_refs": item.get("source_refs") or "",
        }

    module_rows = _fetch(
        lambda c: c.table("modules").select("id, course_id, sort_order").eq("id", row.get("module_id")).limit(1)
    ) or []
    module = module_rows[0] if module_rows else {}
    course_rows = _fetch(
        lambda c: c.table("courses").select("id, slug").eq("id", module.get("course_id")).limit(1)
    ) if module.get("course_id") else []
    course_rows = course_rows or []
    course = course_rows[0] if course_rows else {}

    return {
        "id": row.get("id"),
        "slug": row.get("slug"),
        "module_id": row.get("module_id"),
        "sort_order": row.get("sort_order") or 0,
        "duration_min": row.get("duration_min") or DEFAULT_DURATION,
        "passing_score": row.get("passing_score") or DEFAULT_PASSING_SCORE,
        "is_kids": bool(row.get("is_kids")),
        "is_required": bool(row.get("is_required")),
        "content_status": row.get("content_status") or DEFAULT_STATUS,
        "translations": translations,
        "langs": sorted(translations.keys()),
        "module": module,
        "course": course,
    }


def get_quiz(lesson_id: str) -> list[dict]:
    """Pyetjet e kuizit (me përkthime dhe opsione) — i njëjtas format si draft-i."""
    rows = _fetch(
        lambda c: c.table("quiz_questions")
        .select(
            "id, type, sort_order, points, case_image_url, explanation_key,"
            " quiz_question_translations(id, lang, prompt, scenario_md, explanation),"
            " quiz_options(id, is_correct, sort_order, quiz_option_translations(id, lang, label))"
        )
        .eq("lesson_id", lesson_id)
        .order("sort_order", desc=False)
    )
    if rows is None:
        return []
    questions = []
    for row in rows:
        translations = _blank_translations(QUESTION_FIELDS)
        for item in row.get("quiz_question_translations") or []:
            lang = item.get("lang")
            if not lang:
                continue
            translations[lang] = {
                "prompt": item.get("prompt") or "",
                "scenario_md": item.get("scenario_md") or "",
                "explanation": item.get("explanation") or "",
            }
        options = []
        for option in row.get("quiz_options") or []:
            option_translations = _blank_translations(OPTION_FIELDS)
            for item in option.get("quiz_option_translations") or []:
                lang = item.get("lang")
                if not lang:
                    continue
                option_translations[lang] = {"label": item.get("label") or ""}
            options.append(
                {
                    "id": option.get("id"),
                    "is_correct": bool(option.get("is_correct")),
                    "sort_order": option.get("sort_order") or 0,
                    "translations": option_translations,
                }
            )
        questions.append(
            {
                "id": row.get("id"),
                "type": row.get("type") or "single",
                "points": row.get("points") or 10,
                "sort_order": row.get("sort_order") or 0,
                "case_image_url": row.get("case_image_url") or "",
                "explanation_key": row.get("explanation_key") or "",
                "translations": translations,
                "options": options,
            }
        )
    return questions


def translation_status(
    courses: Optional[list] = None,
    lessons: Optional[list] = None,
) -> list[dict]:
    """Statusi i përkthimeve: çdo kurs/leksion dhe gjuhët që mungojnë."""
    courses = list_courses() if courses is None else courses
    lessons = list_lessons() if lessons is None else lessons
    rows: list[dict] = []
    for course in courses:
        rows.append(
            {
                "kind": "course",
                "id": course["id"],
                "title": course["title"],
                "subtitle": course["slug"],
                "langs": course["langs"],
                "missing": [lang for lang in LANGS if lang not in course["langs"]],
            }
        )
    for lesson in lessons:
        rows.append(
            {
                "kind": "lesson",
                "id": lesson["id"],
                "title": lesson["title"],
                "subtitle": lesson["course_slug"],
                "langs": lesson["langs"],
                "missing": [lang for lang in LANGS if lang not in lesson["langs"]],
            }
        )
    return rows


def overview() -> dict:
    """Përmbledhja për panelin: numrat dhe listat e shpejta."""
    courses = list_courses()
    lessons = list_lessons()
    question_rows = _fetch(lambda c: c.table("quiz_questions").select("id")) or []
    status_rows = translation_status(courses, lessons)
    return {
        "courses": len(courses),
        "published": sum(1 for course in courses if course["is_published"]),
        "modules": sum(course["modules_count"] for course in courses),
        "lessons": len(lessons),
        "questions": len(question_rows),
        "missing": [row for row in status_rows if row["missing"]],
        "course_list": courses[:5],
        "lesson_list": lessons[:5],
    }


# ------------------------------------------------------------------ shkrimi
def save_course(course_id: str, payload: Mapping[str, Any]) -> tuple[bool, str]:
    """Ruan fushat e kursit + përkthimet (upsert me on_conflict)."""
    if get_course(course_id) is None:
        return False, "not_found"
    fields = dict(payload.get("fields") or {})
    if not _update("courses", course_id, fields):
        return False, "update_failed"
    rows = []
    for row in payload.get("translations") or []:
        item = {"course_id": course_id, "lang": row.get("lang")}
        for field in COURSE_FIELDS:
            item[field] = row.get(field) or ""
        rows.append(item)
    if rows and not _upsert("course_translations", rows, "course_id,lang"):
        return False, "translations_failed"
    return True, ""


def save_lesson(lesson_id: str, payload: Mapping[str, Any]) -> tuple[bool, str]:
    """Ruan fushat e leksionit + përkthimet (upsert me on_conflict)."""
    if get_lesson(lesson_id) is None:
        return False, "not_found"
    fields = dict(payload.get("fields") or {})
    if not _update("lessons", lesson_id, fields):
        return False, "update_failed"
    rows = []
    for row in payload.get("translations") or []:
        item = {"lesson_id": lesson_id, "lang": row.get("lang")}
        for field in LESSON_FIELDS:
            item[field] = row.get(field) or ""
        rows.append(item)
    if rows and not _upsert("lesson_translations", rows, "lesson_id,lang"):
        return False, "translations_failed"
    return True, ""


def save_quiz(lesson_id: str, draft: Sequence[Mapping[str, Any]]) -> tuple[bool, str]:
    """Ruan kuizin: krijon/përditëson pyetjet dhe opsionet, heq ato që nuk ekzistojnë më."""
    existing = get_quiz(lesson_id)
    existing_by_id = {question.get("id"): question for question in existing}
    kept_questions: set[str] = set()

    for index, question in enumerate(draft or []):
        values = {
            "lesson_id": lesson_id,
            "type": question.get("type") or "single",
            "sort_order": _to_int(question.get("sort_order"), index + 1),
            "points": _to_int(question.get("points"), 10),
        }
        qid = question.get("id") or ""
        if qid and qid in existing_by_id:
            if not _update("quiz_questions", qid, values):
                return False, "question_failed"
        else:
            created = _insert("quiz_questions", values)
            if not created or not created.get("id"):
                return False, "question_failed"
            qid = created["id"]
        kept_questions.add(qid)

        translation_rows = []
        for lang in LANGS:
            item = (question.get("translations") or {}).get(lang) or {}
            prompt = _clean(item.get("prompt"))
            if not prompt:
                continue
            translation_rows.append(
                {
                    "question_id": qid,
                    "lang": lang,
                    "prompt": prompt,
                    "scenario_md": item.get("scenario_md") or "",
                    "explanation": item.get("explanation") or "",
                }
            )
        if translation_rows and not _upsert(
            "quiz_question_translations", translation_rows, "question_id,lang"
        ):
            return False, "question_translations_failed"

        old_options = {
            option.get("id"): option
            for option in (existing_by_id.get(qid, {}).get("options") or [])
        }
        kept_options: set[str] = set()
        for o_index, option in enumerate(question.get("options") or []):
            option_values = {
                "question_id": qid,
                "is_correct": bool(option.get("is_correct")),
                "sort_order": o_index + 1,
            }
            oid = option.get("id") or ""
            if oid and oid in old_options:
                if not _update("quiz_options", oid, option_values):
                    return False, "option_failed"
            else:
                created = _insert("quiz_options", option_values)
                if not created or not created.get("id"):
                    return False, "option_failed"
                oid = created["id"]
            kept_options.add(oid)

            label_rows = []
            for lang in LANGS:
                item = (option.get("translations") or {}).get(lang) or {}
                label = _clean(item.get("label"))
                if not label:
                    continue
                label_rows.append({"option_id": oid, "lang": lang, "label": label})
            if label_rows and not _upsert("quiz_option_translations", label_rows, "option_id,lang"):
                return False, "option_translations_failed"

        for old_id in old_options:
            if old_id and old_id not in kept_options:
                _delete("quiz_options", old_id)

    for question in existing:
        qid = question.get("id")
        if qid and qid not in kept_questions:
            _delete("quiz_questions", qid)

    return True, ""
