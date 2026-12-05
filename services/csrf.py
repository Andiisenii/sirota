"""Sirota — mbrojtje CSRF për format (POST).

Si funksionon:
  * Tokeni gjenerohet me `secrets.token_urlsafe(32)` dhe mbahet në SESION
    (cookie httpOnly i nënshkruar me SECRET_KEY → përdoruesi nuk mund ta ndryshojë).
  * Kontrolli bëhet vetëm për kërkesa "form" (application/x-www-form-urlencoded
    ose multipart/form-data). Këto janë të vetmet që një faqe tjetër mund t'i
    dërgojë pa CORS.
  * Kërkesat JSON (application/json) NUK kontrollohen me token: një form
    cross-origin nuk mund të dërgojë JSON pa preflight CORS → browseri e bllokon
    kërkesën para se të arrijë te serveri.

Mësim: tokeni nuk lidhet me IP-në (prishet me proxy/mobile/VPN) dhe nuk ruan
referer-in (ndryshon shumë). Vetëm sesioni + krahasim me `hmac.compare_digest`.
"""
from __future__ import annotations

import hmac
import secrets

from flask import abort, current_app, request, session

SESSION_KEY = "_csrf_token"
FORM_TYPES = ("application/x-www-form-urlencoded", "multipart/form-data")


def enabled() -> bool:
    return bool(current_app.config.get("CSRF_ENABLED", True))


def get_token() -> str:
    """Tokeni i sesionit (krijohet nëse nuk ekziston)."""
    token = session.get(SESSION_KEY)
    if not token:
        token = secrets.token_urlsafe(32)
        session[SESSION_KEY] = token
    return token


def valid_token(candidate: str | None) -> bool:
    if not candidate:
        return False
    expected = session.get(SESSION_KEY) or ""
    if not expected:
        return False
    return hmac.compare_digest(str(candidate), str(expected))


def _is_form_request() -> bool:
    content_type = (request.content_type or "").split(";")[0].strip().lower()
    return content_type in FORM_TYPES


def protect() -> None:
    """Ndalon POST-et pa token valid (called nga before_request)."""
    if not enabled():
        return
    if request.method in ("GET", "HEAD", "OPTIONS", "TRACE"):
        return
    if request.is_json:
        return  # mbrojtje nga CORS preflight
    if not _is_form_request():
        return
    token = request.form.get("_csrf") or request.headers.get("X-CSRF-Token") or ""
    if not valid_token(token):
        current_app.logger.warning(
            "Sirota: CSRF i pavlefshem per %s %s (content-type=%s)",
            request.method,
            request.path,
            request.content_type,
        )
        abort(400, description="CSRF token missing or invalid.")


def init_app(app) -> None:
    @app.before_request
    def _csrf_before():
        protect()

    @app.context_processor
    def _csrf_context():
        return {"csrf_token": get_token}
