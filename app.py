"""Sirota — aplikacioni Flask (app factory)."""
from __future__ import annotations

import os

from flask import Flask, g, redirect, render_template, request, url_for

import i18n
from config import get_config

__version__ = "0.1.0"


def create_app(config: type | None = None) -> Flask:
    app = Flask(__name__, template_folder="templates", static_folder="static")
    app.config.from_object(config or get_config())
    app.config["TEMPLATES_AUTO_RELOAD"] = True

    i18n.register_jinja(app)
    _register_blueprints(app)
    _register_hooks(app)
    _register_errors(app)
    _register_filters(app)

    @app.get("/health")
    def health():
        return {"status": "ok", "app": "sirota", "version": __version__}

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

    @app.context_processor
    def _context():
        from services import content
        from services.auth import current_user

        user = current_user()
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
            "lang": i18n.current_lang(),
            "langs": app.config["SUPPORTED_LANGS"],
            "version": __version__,
            "year": __import__("datetime").datetime.now().year,
        }


# ------------------------------------------------------------------ gabime
def _register_errors(app: Flask) -> None:
    @app.errorhandler(404)
    def _not_found(error):
        return render_template("404.html"), 404

    @app.errorhandler(500)
    def _server_error(error):
        return render_template("500.html"), 500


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
