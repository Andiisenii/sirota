"""Sirota — siguria e HTTP-së: header-at, cookie-t dhe proxy.

Çfarë bën:
  1. ProxyFix  → pas Vercel (nginx pas tij) Flask-i e sheh skemën 'http',
     kështu që URL-të e jashtme dhe `request.is_secure` janë të sakta
     (më parë: http://sirota.vercel.app në linkun e verifikimit).
  2. Header-at e sigurisë → CSP, nosniff, frame-ancestors, referrer, HSTS.
  3. Cookie-ja e sesionit → 'Secure' kur kërkesa vjen mbi HTTPS (e detekton
     dinamikisht, jo vetëm nga config).
  4. Cookie-ja e gjuhës → secure/httponly kur mundet.

Mësim: `SESSION_COOKIE_SECURE` vetëm nga config e prish zhvillimin lokal
(http) dhe e lejon 'Not secure' në browser → e bëjmë dinamike.
"""
from __future__ import annotations

from flask import request
from flask.sessions import SecureCookieSessionInterface
from werkzeug.middleware.proxy_fix import ProxyFix

# CSP: vetëm 'self' (asnjë CDN i jashtëm), pa iframe, pa objekt, form-action vetëm 'self'.
# 'unsafe-inline' për style-et (inline style-at në shabllone/CSS).
CSP = (
    "default-src 'self'; "
    "base-uri 'self'; "
    "form-action 'self'; "
    "frame-ancestors 'none'; "
    "object-src 'none'; "
    "img-src 'self' data: https:; "
    "font-src 'self' data:; "
    "style-src 'self' 'unsafe-inline'; "
    "script-src 'self'; "
    "connect-src 'self'"
)


class DynamicSecureSessionInterface(SecureCookieSessionInterface):
    """Cookie e sesionit: 'Secure' kur kërkesa vjen mbi HTTPS."""

    def get_cookie_secure(self, app) -> bool:  # noqa: D102
        try:
            if request.is_secure:
                return True
        except RuntimeError:
            pass  # jashtë kontekstit të kërkesës
        return bool(app.config.get("SESSION_COOKIE_SECURE"))


def install(app) -> None:
    """Vendos ProxyFix + session interface + header-at e sigurisë."""
    # 1. Proxy: Vercel dërgon X-Forwarded-Proto/Host.
    app.wsgi_app = ProxyFix(app.wsgi_app, x_for=1, x_proto=1, x_host=1, x_prefix=0)

    # 2. Cookie e sesionit: secure dinamikisht.
    app.session_interface = DynamicSecureSessionInterface()

    @app.after_request
    def _security_headers(response):
        response.headers.setdefault("X-Content-Type-Options", "nosniff")
        response.headers.setdefault("X-Frame-Options", "DENY")
        response.headers.setdefault("Referrer-Policy", "strict-origin-when-cross-origin")
        response.headers.setdefault(
            "Permissions-Policy",
            "geolocation=(), camera=(), microphone=(), payment=(), usb=()",
        )
        response.headers.setdefault("Cross-Origin-Opener-Policy", "same-origin")
        response.headers.setdefault("Cross-Origin-Resource-Policy", "same-origin")
        response.headers.setdefault("X-Permitted-Cross-Domain-Policies", "none")
        response.headers.setdefault("Content-Security-Policy", CSP)
        try:
            if request.is_secure:
                response.headers.setdefault(
                    "Strict-Transport-Security",
                    "max-age=63072000; includeSubDomains; preload",
                )
        except RuntimeError:
            pass
        return response


def current_public_url() -> str:
    """URL-ja publike e appit (https në prod) — për linkun e rivendosjes."""
    from flask import current_app

    return public_base_url(current_app.config.get("PUBLIC_BASE_URL", ""))


def public_base_url(configured: str = "") -> str:
    """URL-ja publike e appit — https në prod, hosti i kërkesës në zhvillim.

    Vër re: `request.host_url` pa ProxyFix jep 'http://' pas proxy-t.

    Mësim (2026-12-06): në zhvillim lokal porti i app-it mund të ndryshojë
    (3000, 5055...), prandaj përdoret hosti i kërkesës — ndryshe linku i
    rivendosjes shkon te porti ku s'ka asgjë duke dëgjuar. Por vetëm për
    localhost/127.0.0.1 (mbronjë ndaj host-header injection).
    """
    configured = (configured or "").strip()
    if configured.startswith("https://"):
        return configured.rstrip("/")
    try:
        secure = request.is_secure
        url = request.host_url.rstrip("/")
    except RuntimeError:
        secure = False
        url = ""
    if secure:
        return url
    if url:
        host = request.host.split(":")[0].lower()
        if host in ("localhost", "127.0.0.1", "0.0.0.0", "[::1]"):
            return url  # zhvillim lokal: porti i vërtetë i app-it
    return configured.rstrip("/")
