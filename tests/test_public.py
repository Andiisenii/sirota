"""Testet e Sirotës — kontroll i faqeve publike, i18n dhe i sigurisë bazë."""
import os
import sys

import pytest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app import create_app  # noqa: E402
from config import Config  # noqa: E402


@pytest.fixture()
def client():
    app = create_app(Config)
    app.config.update(TESTING=True)
    with app.test_client() as test_client:
        yield test_client


PUBLIC_PAGES = [
    "/",
    "/catalog",
    "/how-it-works",
    "/for-organizations",
    "/verify",
    "/login",
    "/register",
]


@pytest.mark.parametrize("path", PUBLIC_PAGES)
def test_public_pages_render(client, path):
    response = client.get(path)
    assert response.status_code == 200, f"{path} -> {response.status_code}"


def test_health(client):
    response = client.get("/health")
    assert response.status_code == 200
    assert response.get_json()["status"] == "ok"


def test_404(client):
    response = client.get("/kete-faqe-nuk-ekziston")
    assert response.status_code == 404


def test_language_switch_sets_cookie(client):
    response = client.get("/lang/mk?next=/catalog")
    assert response.status_code == 302
    assert response.headers["Location"].endswith("/catalog")
    assert "sirota_lang=mk" in response.headers["Set-Cookie"]


def test_language_switch_rejects_open_redirect(client):
    response = client.get("/lang/en?next=https://example.com/evil")
    assert response.status_code == 302
    assert "example.com" not in response.headers["Location"]


def test_translations_differ_between_languages(client):
    sq = client.get("/", headers={"Accept-Language": "sq"}).get_data(as_text=True)
    mk = client.get("/", headers={"Accept-Language": "mk"}).get_data(as_text=True)
    assert sq != mk
    assert "Sirota" in sq and "Sirota" in mk


def test_no_inline_styles_or_handlers(client):
    """CSP i fortë: asnjë style= inline, asnjë on*= handler, asnjë <script> inline."""
    for path in PUBLIC_PAGES:
        html = client.get(path).get_data(as_text=True)
        assert "style=" not in html, f"{path} ka style inline"
        assert "onclick=" not in html, f"{path} ka onclick"
        assert "<script>" not in html, f"{path} ka script inline"


def test_course_detail_page(client):
    response = client.get("/c/cyber-hygiene")
    assert response.status_code == 200


def test_markdown_is_sanitized():
    from services.markdown_render import render_markdown

    html = render_markdown("<script>alert(1)</script>\n\n**ok**")
    assert "<script>" not in html
    assert "<strong>ok</strong>" in html


def test_markdown_is_rendered_in_lesson(client):
    from services.demo_content import DEMO_LESSONS

    slug = DEMO_LESSONS[0]["slug"]
    html = client.get(f"/app/lesson/{slug}").get_data(as_text=True)
    assert "<h2>" in html, "markdown-i nuk u renderizua"
    assert "&lt;h2&gt;" not in html, "markdown-i u shfaq si tekst i papërpunuar"


def test_i18n_has_all_three_languages():
    import i18n

    for key in i18n.STRINGS:
        for lang in ("sq", "en", "mk"):
            assert i18n.t(key, lang=lang) != key, f"{key}/{lang} mungon"


class _FakeResponse:
    def __init__(self, data):
        self.data = data


class _FakeQuery:
    """Stub minimal i Supabase-py për të testuar kërkimin e certifikatës."""

    def __init__(self, row):
        self.row = row
        self.filters = {}

    def select(self, *args, **kwargs):
        return self

    def eq(self, key, value):
        self.filters[key] = value
        return self

    def limit(self, count):
        return self

    def execute(self):
        if "verify_slug" in self.filters:
            hit = self.filters["verify_slug"] == self.row["verify_slug"]
            return _FakeResponse([self.row] if hit else [])
        if "code" in self.filters:
            hit = str(self.filters["code"]).upper() == self.row["code"]
            return _FakeResponse([self.row] if hit else [])
        return _FakeResponse([])


class _FakeClient:
    def __init__(self, row):
        self.row = row

    def table(self, name):
        return _FakeQuery(self.row)


def test_certificate_is_verifiable_with_the_human_code(monkeypatch):
    """Kodi SIROTA-XXXX-XXXX (jo vetëm slug-u) duhet të gjëjë certifikatën."""
    from services import supabase_client

    row = {
        "code": "SIROTA-A7K2-P9QX",
        "verify_slug": "payload.signature",
        "status": "valid",
        "issued_at": "2026-12-06T00:00:00+00:00",
        "expires_at": "2027-12-06T00:00:00+00:00",
        "score": 97,
        "revoked_reason": None,
        "user_id": "user-1",
        "course_id": "course-1",
        "organization_id": None,
        "courses": {"id": "course-1", "slug": "cyber-hygiene"},
        "profiles": {"full_name": "Test Person"},
    }
    monkeypatch.setattr(
        supabase_client, "get_service_client", lambda: _FakeClient(row)
    )

    app = create_app(Config)
    app.config.update(TESTING=True)
    with app.test_client() as test_client:
        response = test_client.get("/verify?code=SIROTA-A7K2-P9QX")
        assert response.status_code == 200
        body = response.get_data(as_text=True)
        assert "Test Person" in body, "certifikata nuk u gjet me kodin e lexueshëm"
        assert "cyber-hygiene" in body or "Higjiena" in body


def test_unknown_certificate_code_is_reported(monkeypatch):
    from services import supabase_client

    row = {
        "code": "SIROTA-A7K2-P9QX",
        "verify_slug": "payload.signature",
        "status": "valid",
        "issued_at": "2026-12-06T00:00:00+00:00",
        "expires_at": "2027-12-06T00:00:00+00:00",
        "score": 97,
        "revoked_reason": None,
        "user_id": "user-1",
        "course_id": "course-1",
        "organization_id": None,
        "courses": {"id": "course-1", "slug": "cyber-hygiene"},
        "profiles": {"full_name": "Test Person"},
    }
    monkeypatch.setattr(
        supabase_client, "get_service_client", lambda: _FakeClient(row)
    )

    app = create_app(Config)
    app.config.update(TESTING=True)
    with app.test_client() as test_client:
        response = test_client.get("/verify?code=SIROTA-ZZZZ-ZZZZ")
        assert response.status_code == 200
        body = response.get_data(as_text=True)
        assert "Test Person" not in body, "kodi i panjohur nuk duhet të kthejë certifikatë"
