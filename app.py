"""Sirota — aplikacioni Flask (app factory)."""
from __future__ import annotations

import os

from flask import Flask, flash, g, redirect, render_template, request, url_for

import i18n
from config import get_config
from services import csrf as csrf_service
from services import http_security

__version__ = "0.1.0"


def create_app(config: type | None = None) -> Flask:
    app = Flask(__name__, template_folder="templates", static_folder="static")
    app.config.from_object(config or get_config())
    app.config["TEMPLATES_AUTO_RELOAD"] = True

    i18n.register_jinja(app)
    http_security.install(app)
    csrf_service.init_app(app)
    _register_blueprints(app)
    _register_hooks(app)
    _register_errors(app)
    _register_filters(app)
    _register_lang_links(app)

    @app.get("/health")
    def health():
        return {"status": "ok", "app": "sirota", "version": __version__}

    @app.get("/sw.js")
    def service_worker():
        """Service worker në rrënjë → scope "/" (me header Service-Worker-Allowed)."""
        response = app.send_static_file("sw.js")
        response.headers["Service-Worker-Allowed"] = "/"
        response.headers["Cache-Control"] = "no-cache"
        return response

    return app


# ------------------------------------------------------------------ rrugët
def _register_blueprints(app: Flask) -> None:
    from routes.public import bp as public_bp
    from routes.auth import bp as auth_bp
    from routes.app_user import bp as learner_bp
    from routes.admin import bp as admin_bp
    from routes.exam import bp as exam_bp
    from routes.org import bp as org_bp

    app.register_blueprint(public_bp)
    app.register_blueprint(auth_bp)
    app.register_blueprint(learner_bp)
    app.register_blueprint(admin_bp)
    app.register_blueprint(exam_bp)
    app.register_blueprint(org_bp)

    from services import content  # noqa: F401  (për testimet)


# ------------------------------------------------------------------ hooks
def _register_hooks(app: Flask) -> None:
    @app.before_request
    def _before():
        g.lang = i18n.detect_language()

    @app.after_request
    def _lang_cookie(response):
        """Nëse linku ka ?lang=xx, ruaj gjuhën në cookie (që të vazhdojë)."""
        code = (request.args.get("lang") or "").strip().lower()[:2]
        if code not in i18n._BY_LANG:
            return response
        already = any(
            "sirota_lang=" in value for value in response.headers.getlist("Set-Cookie")
        )
        if already:
            return response  # /lang/<code> e ka vendosur vetë
        response.set_cookie(
            "sirota_lang",
            code,
            max_age=31536000,
            samesite="Lax",
            secure=request.is_secure,
            httponly=True,
        )
        return response

    @app.context_processor
    def _canonical():
        # URL-ja kanonike e faqes (psh. https://sirota.vercel.app) per footer/kontakt.
        # Me 'www.' Chrome e bllokon (HSTS preload + domen i panjohur), ndaj
        # URL-ja e sakte duhet te jete e shenuar qe klientet ta kopjojne.
        from services.http_security import public_base_url

        try:
            base = public_base_url(app.config.get('PUBLIC_BASE_URL', ''))
        except Exception:
            base = ''
        return {'canonical_url': base}

    @app.context_processor
    def _context():
        from services import content
        from services.auth import current_role, current_user

        user = current_user()
        role = current_role() if user else ""
        nav_items = [
            {"key": "nav_courses", "href": url_for("public.catalog"), "endpoint": "public.catalog"},
            {"key": "nav_how", "href": url_for("public.how_it_works"), "endpoint": "public.how_it_works"},
            {"key": "nav_for_org", "href": url_for("public.for_organizations"), "endpoint": "public.for_organizations"},
            {"key": "nav_verify", "href": url_for("public.verify"), "endpoint": "public.verify"},
        ]
        # Kurset e publikuara per footer-in (mos shfaq te shpejta/skerp)
        try:
            footer_courses = [
                item for item in content.list_courses(i18n.current_lang()) if item.get("is_published")
            ][:4]
        except Exception:
            footer_courses = []
        return {
            "nav_items": nav_items,
            "footer_courses": footer_courses,
            "contact_email": app.config.get("CONTACT_EMAIL", ""),
            "user": user,
            "user_role": role,
            "lang": i18n.current_lang(),
            "langs": app.config["SUPPORTED_LANGS"],
            "version": __version__,
            "year": __import__("datetime").datetime.now().year,
        }


def _register_lang_links(app: Flask) -> None:
    """Linket e brendshme e mbajnë gjuhën aktuale (?lang=xx).

    Pa këtë: faqja në anglisht + link në shqip (ose anasjelltas) → pasi preket
    cookieja, faqja kthehet në gjuhën e parë.
    """
    origin = app.jinja_env.globals.get("url_for")

    def _url_for(endpoint, **values):
        try:
            if endpoint != "static" and not str(endpoint).startswith("public.set_language"):
                if "lang" not in values:
                    values["lang"] = i18n.current_lang()
        except Exception:  # noqa: BLE001
            pass
        return origin(endpoint, **values)

    app.jinja_env.globals["url_for"] = _url_for


# ------------------------------------------------------------------ gabime
def _register_errors(app: Flask) -> None:
    @app.errorhandler(404)
    def _not_found(error):
        return render_template("404.html"), 404

    @app.errorhandler(400)
    def _bad_request(error):
        """Kërkesë e pavlefshme — zakonisht CSRF i pavlefshëm ose sesion i skaduar."""
        if request.method == "POST":
            flash(i18n.t("csrf_error"), "error")
            target = _safe_back()
            if target:
                return redirect(target)
        return render_template("404.html"), 400

    @app.errorhandler(500)
    def _server_error(error):
        return render_template("500.html"), 500


def _safe_back() -> str:
    """Vetëm URL brenda site-it (asnjë redirect i hapur)."""
    referrer = request.referrer or ""
    host = request.host
    if referrer.startswith("/"):
        return referrer
    if host and referrer.startswith(f"http://{host}") or referrer.startswith(f"https://{host}"):
        return referrer
    return ""


# ------------------------------------------------------------------ filtra
def _register_filters(app: Flask) -> None:
    from markupsafe import Markup

    from services.markdown_render import render_markdown

    def _markdown(value):
        return Markup(render_markdown(value))

    app.jinja_env.filters["markdown"] = _markdown


app = create_app()


if __name__ == "__main__":
    port = int(os.environ.get("PORT", "5000"))
    app.run(host="127.0.0.1", port=port, debug=os.environ.get("FLASK_ENV") != "production")
