"""Rrugët e panelit të organizatës (/org/...).

Aksesi: org_admin (i organizatës së vet) ose platform_admin.
"""
from __future__ import annotations

import io

from flask import Blueprint, abort, redirect, render_template, request, url_for

import i18n
from services import org_service
from services.auth import current_role, current_user

bp = Blueprint("org", __name__, url_prefix="/org")


def _guard():
    user = current_user()
    if not user:
        return redirect(url_for("auth.login", next=request.path))
    if current_role() not in ("org_admin", "platform_admin"):
        return None, None, redirect(url_for("public.index"))
    org = org_service.current_org(user)
    if not org:
        return user, None, render_template("org/no_org.html", demo=False)
    return user, org, None


@bp.get("/")
def dashboard():
    user, org, guard = _guard()
    if guard:
        return guard
    rows = org_service.team_rows(org.get("id"))
    total_certs = sum(len(row.get("certificates") or []) for row in rows)
    valid_certs = sum(row.get("valid_certificates", 0) for row in rows)
    return render_template(
        "org/dashboard.html",
        org=org,
        rows=rows,
        members=len(rows),
        total_certs=total_certs,
        valid_certs=valid_certs,
        demo=False,
    )


@bp.get("/team")
def team():
    user, org, guard = _guard()
    if guard:
        return guard
    rows = org_service.team_rows(org.get("id"))
    return render_template("org/team.html", org=org, rows=rows, demo=False)


@bp.get("/evidence.csv")
def evidence_csv():
    user, org, guard = _guard()
    if guard:
        return guard
    rows = org_service.team_rows(org.get("id"))
    data = org_service.evidence_csv(org, rows)
    name = f"sirota-evidence-{org.get('slug', 'org')}.csv"
    return _download(data.encode("utf-8-sig"), name, "text/csv; charset=utf-8")


@bp.get("/evidence.pdf")
def evidence_pdf():
    user, org, guard = _guard()
    if guard:
        return guard
    rows = org_service.team_rows(org.get("id"))
    data = org_service.evidence_pdf(org, rows, i18n.current_lang())
    name = f"sirota-evidence-{org.get('slug', 'org')}.pdf"
    return _download(data, name, "application/pdf")


@bp.get("/seats")
def seats():
    user, org, guard = _guard()
    if guard:
        return guard
    rows = org_service.team_rows(org.get("id"))
    used = len(rows)
    total = int(org.get("seats_total") or 0)
    return render_template(
        "org/seats.html",
        org=org,
        rows=rows,
        used=used,
        total=total,
        free=max(0, total - used),
        demo=False,
    )


def _download(data: bytes, filename: str, mimetype: str):
    from flask import send_file

    return send_file(
        io.BytesIO(data),
        mimetype=mimetype,
        as_attachment=True,
        download_name=filename,
    )
