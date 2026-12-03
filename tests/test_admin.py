"""Testet e panelit admin — fallback pa DB, renderim i sigurt dhe payload-et e formës."""
import os
import sys
from types import SimpleNamespace

import pytest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app import create_app  # noqa: E402
from config import Config  # noqa: E402


class FakeTable:
    """Tabelë e rreme që regjistron thirrjet (pa DB)."""

    def __init__(self, client, name):
        self.client = client
        self.name = name

    def select(self, *args, **kwargs):
        self.client.calls.append(("select", self.name))
        return self

    def eq(self, column, value):
        self.client.calls.append(("eq", self.name, column, value))
        return self

    def in_(self, column, values):
        self.client.calls.append(("in_", self.name, column, list(values)))
        return self

    def order(self, *args, **kwargs):
        return self

    def limit(self, *args, **kwargs):
        return self

    def insert(self, rows):
        self.client.calls.append(("insert", self.name, rows))
        return self

    def upsert(self, rows, on_conflict=""):
        self.client.calls.append(("upsert", self.name, rows, on_conflict))
        return self

    def update(self, values):
        self.client.calls.append(("update", self.name, values))
        return self

    def delete(self):
        self.client.calls.append(("delete", self.name))
        return self

    def execute(self):
        return SimpleNamespace(data=self.client.data.get(self.name, []))


class FakeClient:
    """Klient i rremë Supabase — regjistron thirrjet dhe kthen të dhëna të gatshme."""

    def __init__(self, data=None):
        self.data = data or {}
        self.calls = []

    def table(self, name):
        return FakeTable(self, name)

    def kinds(self, kind):
        return [call for call in self.calls if call[0] == kind]


@pytest.fixture()
def app():
    application = create_app(Config)
    application.config.update(TESTING=True)
    return application


@pytest.fixture()
def client(app):
    with app.test_client() as test_client:
        yield test_client


@pytest.fixture()
def fake_db(monkeypatch):
    """DB 'e konfiguruar' por pa klient (service key mungon) — faqet nuk duhet të bien."""
    monkeypatch.setattr("routes.admin.is_configured", lambda: True)
    monkeypatch.setattr("services.admin_service.is_configured", lambda: True)
    monkeypatch.setattr("services.admin_service.get_service_client", lambda: None)


@pytest.fixture()
def fake_admin(fake_db, monkeypatch):
    """fake_db + përdorues si administrator i platformës."""
    monkeypatch.setattr("routes.admin.current_role", lambda: "platform_admin")


ADMIN_PAGES = [
    "/admin",
    "/admin/",
    "/admin/courses",
    "/admin/translations",
    "/admin/courses/kursi-test/edit",
    "/admin/lessons/leksioni-test/edit",
    "/admin/quiz/leksioni-test/edit",
]


# ------------------------------------------------------------------ pa DB
@pytest.mark.parametrize("path", ADMIN_PAGES)
def test_admin_pages_render_without_db(client, path):
    """Pa konfigurim Supabase faqet kthejnë 200 me mesazh të qartë — pa crash."""
    response = client.get(path)
    assert response.status_code == 200, f"{path} -> {response.status_code}"
    html = response.get_data(as_text=True)
    assert "SUPABASE_URL" in html or "Sistemi i databazës" in html


def test_admin_dashboard_shows_summary_without_db(client):
    html = client.get("/admin").get_data(as_text=True)
    assert "Paneli i përmbajtjes" in html


def test_admin_courses_page_is_reachable(client):
    response = client.get("/admin/courses")
    assert response.status_code == 200


# ------------------------------------------------------------------ DB fake
@pytest.mark.parametrize("path", ADMIN_PAGES)
def test_admin_pages_survive_missing_service_client(app, fake_admin, path):
    """Me DB të konfiguruar-fake (pa service client) faqet nuk crashojnë."""
    with app.test_client() as test_client:
        response = test_client.get(path)
    assert response.status_code == 200, f"{path} -> {response.status_code}"


def test_admin_forbidden_for_learner(app, fake_db, monkeypatch):
    """Një përdorues që nuk është admin i platformës nuk ka qasje."""
    monkeypatch.setattr("routes.admin.current_role", lambda: "learner")
    monkeypatch.setattr("routes.admin.current_user", lambda: {"id": "x", "email": "a@b.c"})
    with app.test_client() as test_client:
        response = test_client.get("/admin")
    assert response.status_code == 403


def test_admin_redirects_anonymous_to_login(app, fake_db):
    """Pa sesion, përdoruesi dërgohet në hyrje."""
    with app.test_client() as test_client:
        response = test_client.get("/admin")
    assert response.status_code == 302
    assert "/login" in response.headers["Location"]


# ------------------------------------------------------------------ payload-et (pa DB)
def test_translation_payload_builds_rows_per_language():
    from services.admin_service import build_translation_rows

    rows = build_translation_rows(
        ("title", "summary"),
        {"title_sq": "Siguria", "summary_sq": "Hyrje", "title_en": "Security", "title_mk": "Безбедност"},
    )
    by_lang = {row["lang"]: row for row in rows}
    assert set(by_lang) == {"sq", "en", "mk"}
    assert by_lang["sq"]["title"] == "Siguria"
    assert by_lang["sq"]["summary"] == "Hyrje"
    assert by_lang["en"]["title"] == "Security"
    assert by_lang["en"]["summary"] == ""
    assert by_lang["mk"]["title"] == "Безбедност"


def test_translation_payload_skips_languages_without_title():
    from services.admin_service import build_translation_rows

    rows = build_translation_rows(("title", "summary"), {"title_sq": "Vetëm shqip"})
    assert [row["lang"] for row in rows] == ["sq"]


def test_course_payload_normalizes_fields():
    from services.admin_service import build_course_payload

    payload = build_course_payload(
        {
            "audience": "teachers",
            "level": "advanced",
            "is_published": "1",
            "sort_order": "7",
            "cert_valid_months": "24",
            "title_sq": "Kursi",
        }
    )
    assert payload["fields"]["audience"] == "teachers"
    assert payload["fields"]["level"] == "advanced"
    assert payload["fields"]["is_published"] is True
    assert payload["fields"]["sort_order"] == 7
    assert payload["fields"]["cert_valid_months"] == 24
    assert payload["translations"][0]["lang"] == "sq"
    assert payload["translations"][0]["title"] == "Kursi"


def test_course_payload_falls_back_on_invalid_values():
    from services.admin_service import build_course_payload

    payload = build_course_payload({"audience": "jo-valid", "level": "x", "sort_order": "abc"})
    assert payload["fields"]["audience"] == "employees"
    assert payload["fields"]["level"] == "basics"
    assert payload["fields"]["sort_order"] == 0


def test_lesson_payload_normalizes_fields():
    from services.admin_service import build_lesson_payload

    payload = build_lesson_payload(
        {
            "duration_min": "12",
            "passing_score": "70",
            "content_status": "review",
            "is_kids": "on",
            "title_sq": "Leksioni",
            "body_sq": "## Teksti",
        }
    )
    assert payload["fields"]["duration_min"] == 12
    assert payload["fields"]["passing_score"] == 70
    assert payload["fields"]["content_status"] == "review"
    assert payload["fields"]["is_kids"] is True
    assert payload["translations"][0]["body_md"] == "## Teksti"


def test_quiz_draft_builds_questions_and_options():
    from services.admin_service import build_quiz_draft

    form = {
        "q0_id": "11111111-1111-1111-1111-111111111111",
        "q0_type": "multi",
        "q0_points": "20",
        "q0_sort": "1",
        "q0_prompt_sq": "A jeni të sigurt?",
        "q0_prompt_en": "Are you safe?",
        "q0_explanation_sq": "Kontrolloni lidhjen.",
        "q0_opt0_id": "22222222-2222-2222-2222-222222222222",
        "q0_opt0_label_sq": "Po",
        "q0_opt0_correct": "1",
        "q0_opt1_id": "",
        "q0_opt1_label_sq": "Jo",
        "q1_id": "",
        "q1_type": "single",
        "q1_prompt_sq": "Pyetje e dytë",
    }
    draft = build_quiz_draft(form)
    assert len(draft) == 2

    first = draft[0]
    assert first["id"] == "11111111-1111-1111-1111-111111111111"
    assert first["type"] == "multi"
    assert first["points"] == 20
    assert first["translations"]["sq"]["prompt"] == "A jeni të sigurt?"
    assert first["translations"]["en"]["prompt"] == "Are you safe?"
    assert first["translations"]["mk"]["prompt"] == ""
    assert first["translations"]["sq"]["explanation"] == "Kontrolloni lidhjen."
    assert len(first["options"]) == 2
    assert first["options"][0]["is_correct"] is True
    assert first["options"][0]["translations"]["sq"]["label"] == "Po"
    assert first["options"][1]["is_correct"] is False
    assert first["options"][1]["id"] == ""

    second = draft[1]
    assert second["id"] == ""
    assert second["type"] == "single"
    assert second["translations"]["sq"]["prompt"] == "Pyetje e dytë"


def test_quiz_draft_is_empty_for_empty_form():
    from services.admin_service import build_quiz_draft

    assert build_quiz_draft({}) == []


# ------------------------------------------------------------------ POST pa DB
def test_admin_post_without_db_does_not_crash(client):
    """Një POST kur DB nuk është konfiguruar nuk bie — vetëm flash + redirect."""
    response = client.post(
        "/admin/courses/kursi-test/edit",
        data={"action": "save", "title_sq": "Kursi"},
    )
    assert response.status_code in (302, 200)


def test_quiz_add_option_action_keeps_draft(client):
    """Butoni 'shto opsion' kthen faqen me një opsion më shumë (pa shkrim në DB)."""
    response = client.post(
        "/admin/quiz/leksioni-test/edit",
        data={
            "action": "add_option:0",
            "q0_id": "",
            "q0_type": "single",
            "q0_prompt_sq": "Pyetje",
            "q0_opt0_label_sq": "Opsioni 1",
        },
    )
    html = response.get_data(as_text=True)
    assert response.status_code == 200
    assert html.count('name="q0_opt') >= 4  # dy opsione: hidden id + label për 3 gjuhë


def test_quiz_add_question_action_keeps_draft(client):
    response = client.post(
        "/admin/quiz/leksioni-test/edit",
        data={"action": "add_question", "q0_id": "", "q0_type": "single", "q0_prompt_sq": "Pyetje"},
    )
    html = response.get_data(as_text=True)
    assert response.status_code == 200
    assert 'name="q1_id"' in html


# ------------------------------------------------------------------ shkrimet (klient i rremë)
def _course_data():
    return {
        "courses": [
            {
                "id": "c1",
                "slug": "cyber-hygiene",
                "audience": "employees",
                "level": "basics",
                "duration_min": 45,
                "is_published": True,
                "sort_order": 1,
                "cert_valid_months": 12,
                "course_translations": [
                    {"lang": "sq", "title": "Higjiena kibernetike", "summary": "S", "description_md": "D"}
                ],
            }
        ],
        "modules": [{"id": "m1", "course_id": "c1", "sort_order": 1, "module_translations": []}],
        "lessons": [{"id": "l1", "module_id": "m1", "slug": "emaili", "content_status": "draft"}],
    }


def test_save_course_updates_fields_and_upserts_translations(monkeypatch):
    from services import admin_service

    fake = FakeClient(_course_data())
    monkeypatch.setattr(admin_service, "get_service_client", lambda: fake)

    payload = {
        "fields": {"audience": "teachers", "level": "advanced", "is_published": False,
                   "sort_order": 3, "cert_valid_months": 24},
        "translations": [{"lang": "sq", "title": "Higjiena", "summary": "S", "description_md": "D"}],
    }
    ok, error = admin_service.save_course("c1", payload)
    assert ok, error

    updates = fake.kinds("update")
    assert updates and updates[0][1] == "courses"
    assert updates[0][2]["audience"] == "teachers"

    upserts = fake.kinds("upsert")
    assert upserts and upserts[0][1] == "course_translations"
    assert upserts[0][3] == "course_id,lang"
    assert upserts[0][2][0]["course_id"] == "c1"


def test_save_course_fails_for_unknown_course(monkeypatch):
    from services import admin_service

    fake = FakeClient({"courses": []})
    monkeypatch.setattr(admin_service, "get_service_client", lambda: fake)
    ok, error = admin_service.save_course("nuk-ekziston", {"fields": {}, "translations": []})
    assert ok is False
    assert error == "not_found"


def _quiz_data():
    return {
        "quiz_questions": [
            {
                "id": "q1",
                "type": "single",
                "sort_order": 1,
                "points": 10,
                "quiz_question_translations": [
                    {"lang": "sq", "prompt": "Pyetje?", "scenario_md": "", "explanation": "Shpjegim"}
                ],
                "quiz_options": [
                    {
                        "id": "o1",
                        "is_correct": True,
                        "sort_order": 1,
                        "quiz_option_translations": [{"lang": "sq", "label": "Po"}],
                    },
                    {
                        "id": "o2",
                        "is_correct": False,
                        "sort_order": 2,
                        "quiz_option_translations": [{"lang": "sq", "label": "Jo"}],
                    },
                ],
            }
        ]
    }


def test_save_quiz_updates_options_and_deletes_removed_ones(monkeypatch):
    from services import admin_service

    fake = FakeClient(_quiz_data())
    monkeypatch.setattr(admin_service, "get_service_client", lambda: fake)

    draft = [
        {
            "id": "q1",
            "type": "single",
            "points": 10,
            "sort_order": 1,
            "translations": {"sq": {"prompt": "Pyetje?", "scenario_md": "", "explanation": "Shpjegim"}},
            "options": [
                {
                    "id": "o1",
                    "is_correct": True,
                    "translations": {"sq": {"label": "Po"}},
                }
            ],
        }
    ]
    ok, error = admin_service.save_quiz("l1", draft)
    assert ok, error

    upserts = fake.kinds("upsert")
    conflicts = {call[3] for call in upserts}
    assert "question_id,lang" in conflicts
    assert "option_id,lang" in conflicts

    deletes = fake.kinds("delete")
    assert any(call[1] == "quiz_options" for call in deletes)


def test_save_quiz_deletes_removed_questions(monkeypatch):
    from services import admin_service

    fake = FakeClient(_quiz_data())
    monkeypatch.setattr(admin_service, "get_service_client", lambda: fake)

    ok, error = admin_service.save_quiz("l1", [])
    assert ok, error
    deletes = fake.kinds("delete")
    assert any(call[1] == "quiz_questions" for call in deletes)


def test_save_lesson_updates_fields_and_upserts_translations(monkeypatch):
    from services import admin_service

    fake = FakeClient({
        "lessons": [
            {
                "id": "l1",
                "module_id": "m1",
                "slug": "emaili",
                "duration_min": 5,
                "passing_score": 80,
                "is_kids": False,
                "content_status": "draft",
                "lesson_translations": [
                    {"lang": "sq", "title": "Emaili", "body_md": "B", "objectives_md": "", "source_refs": ""}
                ],
            }
        ],
        "modules": [],
        "courses": [],
    })
    monkeypatch.setattr(admin_service, "get_service_client", lambda: fake)

    payload = {
        "fields": {"duration_min": 9, "passing_score": 60, "content_status": "published", "is_kids": True},
        "translations": [{"lang": "sq", "title": "Emaili", "body_md": "B", "objectives_md": "", "source_refs": ""}],
    }
    ok, error = admin_service.save_lesson("l1", payload)
    assert ok, error
    updates = fake.kinds("update")
    assert updates and updates[0][1] == "lessons"
    assert updates[0][2]["content_status"] == "published"
    upserts = fake.kinds("upsert")
    assert upserts and upserts[0][3] == "lesson_id,lang"


def test_translation_status_marks_missing_languages(monkeypatch):
    from services import admin_service

    fake = FakeClient(_course_data())
    monkeypatch.setattr(admin_service, "get_service_client", lambda: fake)

    rows = admin_service.translation_status()
    assert rows
    course_rows = [row for row in rows if row["kind"] == "course"]
    assert course_rows[0]["missing"] == ["en", "mk"]
    assert "sq" in course_rows[0]["langs"]


# ------------------------------------------------------------------ shabllonat
ADMIN_TEMPLATES = [
    "admin/dashboard.html",
    "admin/courses.html",
    "admin/course_edit.html",
    "admin/lesson_edit.html",
    "admin/quiz_edit.html",
    "admin/translations.html",
]


@pytest.mark.parametrize("path", ADMIN_PAGES)
def test_admin_pages_have_no_inline_style_or_script(client, path):
    html = client.get(path).get_data(as_text=True)
    assert "style=" not in html, f"{path} ka style inline"
    assert "onclick=" not in html, f"{path} ka onclick"
    assert "<script>" not in html, f"{path} ka script inline"


def test_admin_templates_contain_no_inline_style_or_script():
    base = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "templates")
    for name in ADMIN_TEMPLATES:
        with open(os.path.join(base, *name.split("/")), encoding="utf-8") as handle:
            content = handle.read()
        assert "style=" not in content, f"{name} ka style inline"
        assert "onclick=" not in content, f"{name} ka onclick"
        assert "<script>" not in content, f"{name} ka script inline"


def test_admin_i18n_keys_exist_in_three_languages():
    import i18n

    for key in i18n.STRINGS:
        if not key.startswith("admin_"):
            continue
        for lang in ("sq", "en", "mk"):
            assert i18n.t(key, lang=lang) != key, f"{key}/{lang} mungon"
