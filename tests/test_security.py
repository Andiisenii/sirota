"""Testet e sigurisë: CSRF, header-at HTTP, cookie-t dhe skema pas proxy-t."""
import os
import re
import sys

import pytest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app import create_app  # noqa: E402
from config import Config  # noqa: E402


@pytest.fixture()
def app():
    application = create_app(Config)
    application.config.update(TESTING=True, CSRF_ENABLED=True)
    return application


@pytest.fixture()
def client(app):
    with app.test_client() as test_client:
        yield test_client


def _token(html: str) -> str:
    match = re.search(r'name="_csrf" value="([^"]+)"', html)
    assert match, "nuk ka token CSRF ne forme"
    return match.group(1)


def test_login_form_contains_csrf_token(client):
    response = client.get("/login")
    assert response.status_code == 200
    assert _token(response.data.decode("utf-8"))


def test_post_without_csrf_token_is_rejected(client):
    response = client.post("/login", data={"email": "a@b.mk", "password": "x"})
    # Nuk hyhet (400 → ridrejtohet me mesazh), dhe sesioni mbetet bosh.
    assert response.status_code in (302, 400)
    with client.session_transaction() as sess:
        assert "user" not in sess


def test_post_with_valid_csrf_token_is_accepted(client):
    token = _token(client.get("/login").data.decode("utf-8"))
    response = client.post(
        "/login",
        data={"email": "a@b.mk", "password": "x", "_csrf": token},
        follow_redirects=True,
    )
    assert response.status_code == 200
    # Nuk është gabim CSRF (do të jetë gabim i hyrjes në modalit demo).
    assert "sesioni nuk u njoh" not in response.data.decode("utf-8").lower()


def test_wrong_csrf_token_is_rejected(client):
    token = _token(client.get("/login").data.decode("utf-8"))
    response = client.post(
        "/login",
        data={"email": "a@b.mk", "password": "x", "_csrf": token[:-4] + "xxxx"},
        follow_redirects=True,
    )
    assert "sesioni nuk u njoh" in response.data.decode("utf-8").lower()


def test_security_headers_are_present(client):
    response = client.get("/")
    headers = response.headers
    assert headers.get("X-Content-Type-Options") == "nosniff"
    assert headers.get("X-Frame-Options") == "DENY"
    assert "strict-origin-when-cross-origin" in headers.get("Referrer-Policy", "")
    csp = headers.get("Content-Security-Policy", "")
    assert "default-src 'self'" in csp
    assert "frame-ancestors 'none'" in csp


def test_session_cookie_is_httponly_and_samesite(client):
    client.get("/login")
    cookies = client.get_cookie("sirota_session")
    assert cookies is not None
    assert cookies.http_only is True
    assert str(cookies.same_site).lower() == "lax"


def test_language_cookie_is_httponly(client):
    client.get("/lang/en")
    cookies = client.get_cookie("sirota_lang")
    assert cookies is not None
    assert cookies.http_only is True


def test_https_is_detected_behind_proxy(client):
    """Pas proxy-t (Vercel) skema duhet të jetë https — jo http."""
    response = client.get("/lang/en", headers={"X-Forwarded-Proto": "https"})
    cookie = response.headers.get("Set-Cookie", "")
    assert "Secure" in cookie
    assert "HttpOnly" in cookie


def test_public_base_url_never_returns_insecure_in_prod(app):
    with app.test_request_context("/", base_url="https://sirota.vercel.app"):
        from services.http_security import public_base_url

        assert public_base_url("https://sirota.vercel.app") == "https://sirota.vercel.app"
        assert public_base_url("").startswith("https://")
