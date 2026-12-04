"""Rrugët publike: faqja kryesore, katalogu, kursi, verifikimi, gjuha."""
from __future__ import annotations

from flask import Blueprint, redirect, render_template, request, url_for

import i18n
from services import content

bp = Blueprint("public", __name__)

SAFE_NEXT_MAX = 300


def _safe_next(candidate: str | None) -> str:
    """Vetëm rrugë brenda site-it (mbron open-redirect)."""
    if not candidate:
        return url_for("public.index")
    if not candidate.startswith("/") or candidate.startswith("//"):
        return url_for("public.index")
    if len(candidate) > SAFE_NEXT_MAX:
        return url_for("public.index")
    return candidate


@bp.get("/")
def index():
    courses = content.list_courses(i18n.current_lang())
    return render_template(
        "index.html",
        courses=courses[:3],
        stats=content.stats(),
        total_courses=len(courses),
    )


@bp.get("/catalog")
def catalog():
    lang = i18n.current_lang()
    courses = content.list_courses(lang)
    return render_template("catalog.html", courses=courses)


@bp.get("/c/<slug>")
def course(slug: str):
    lang = i18n.current_lang()
    item = content.get_course(slug, lang)
    if not item:
        return render_template("404.html"), 404
    return render_template("course.html", course=item)


@bp.get("/how-it-works")
def how_it_works():
    return render_template("how_it_works.html")


@bp.get("/for-organizations")
def for_organizations():
    return render_template("for_organizations.html")


# ------------------------------------------------------------------ verifikimi
@bp.get("/verify")
def verify():
    code = (request.args.get("code") or "").strip()
    result = None
    if code:
        result = _lookup_certificate(code)
    return render_template("verify.html", code=code, result=result)


@bp.get("/verify/<code>")
def verify_code(code: str):
    result = _lookup_certificate(code)
    return render_template("verify.html", code=code, result=result)


def _lookup_certificate(code: str) -> dict:
    """Kërkon certifikatën në DB; nëse s'ka DB → provon slug-un e nënshkruar (demo)."""
    from services.supabase_client import get_service_client

    client = get_service_client()
    if not client:
        return _lookup_signed(code)
    try:
        response = (
            client.table("certificates")
            .select("code, verify_slug, status, issued_at, expires_at, score, revoked_reason,"
                    " courses(title), profiles(full_name), organizations(name)")
            .eq("verify_slug", code.strip().lower())
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return _lookup_signed(code)
    if not rows:
        return _lookup_signed(code)
    row = rows[0]
    status = row.get("status") or "valid"
    if status == "valid" and row.get("expires_at"):
        try:
            from datetime import datetime, timezone

            expires = datetime.fromisoformat(str(row["expires_at"]).replace("Z", "+00:00"))
            if expires < datetime.now(timezone.utc):
                status = "expired"
        except Exception:
            pass
    return {"status": status, "certificate": row}


def _lookup_signed(code: str) -> dict:
    """Pa databazë: verifikon slug-un e nënshkruar (HMAC) të certifikatës demo."""
    from services.certificates import read_verify_slug

    payload = read_verify_slug((code or "").strip())
    if not payload:
        return {"status": "not_found", "certificate": None}
    return {
        "status": "valid",
        "certificate": {
            "code": "SIROTA-DEMO",
            "verify_slug": code,
            "score": payload.get("s", 0),
            "issued_at": payload.get("d", ""),
            "status": "valid",
            "demo": True,
            "courses": {"title": payload.get("t", "")},
            "profiles": {"full_name": ""},
            "organizations": {"name": ""},
        },
    }


# ------------------------------------------------------------------ gjuha
@bp.get("/lang/<code>")
def set_language(code: str):
    if code not in i18n.LANG_SHORT:
        return redirect(url_for("public.index"))
    response = redirect(_safe_next(request.args.get("next")))
    response.set_cookie("sirota_lang", code, max_age=31536000, samesite="Lax")
    return response
