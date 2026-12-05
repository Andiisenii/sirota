"""Sirota - shërbimet e panelit të organizatës (B2B).

Organizata sponsorizuese sheh ekipin e vet, progresin dhe "evidence pack"
(CSV/PDF) për auditim. Të gjitha të dhënat vijnë nga DB me service key.
"""
from __future__ import annotations

import csv
import io
from datetime import datetime, timezone
from typing import Optional

from flask import current_app

from services.supabase_client import as_list, get_service_client


def _client():
    return get_service_client()


def join_with_code(code: str, user_id: str) -> tuple[bool, str]:
    """Bashkohet me organizatën me kodin e bashkësisë (voucher).

    Kthen (ok, emri i organizatës) ose (False, kodi i gabimit).
    Kodet: db_missing | code_required | code_invalid | code_expired |
           code_used_up | code_already_used | db_error
    """
    client = _client()
    if not client or not user_id:
        return False, "db_missing"
    code = (code or "").strip().upper()
    if not code:
        return False, "code_required"
    try:
        response = (
            client.table("vouchers")
            .select("id, code, organization_id, quantity, used_count, expires_at")
            .eq("code", code)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return False, "db_error"
    if not rows:
        return False, "code_invalid"
    voucher = rows[0]
    expires = voucher.get("expires_at")
    if expires:
        try:
            deadline = datetime.fromisoformat(str(expires).replace("Z", "+00:00"))
            if deadline.tzinfo is None:
                deadline = deadline.replace(tzinfo=timezone.utc)
            if deadline < datetime.now(timezone.utc):
                return False, "code_expired"
        except ValueError:
            pass
    used = int(voucher.get("used_count") or 0)
    quantity = int(voucher.get("quantity") or 0)
    if quantity and used >= quantity:
        return False, "code_used_up"
    # Një përdorues e kthen një kod vetëm një herë (unique constraint).
    try:
        client.table("voucher_redemptions").insert(
            {"voucher_id": voucher.get("id"), "user_id": user_id}
        ).execute()
    except Exception:
        return False, "code_already_used"
    org_id = voucher.get("organization_id")
    try:
        client.table("profiles").update({"organization_id": org_id}).eq("id", user_id).execute()
    except Exception:
        return False, "db_error"
    try:
        client.table("vouchers").update({"used_count": used + 1}).eq("id", voucher.get("id")).execute()
    except Exception:
        pass
    name = ""
    try:
        response = (
            client.table("organizations").select("name").eq("id", org_id).limit(1).execute()
        )
        rows = getattr(response, "data", None) or []
        name = rows[0].get("name") if rows else ""
    except Exception:
        name = ""
    return True, name or str(org_id)


def _course_titles(course_ids: list) -> dict:
    """course_id -> titulli (pa embed: courses nuk ka kolonen 'title')."""
    client = _client()
    titles = {}
    course_ids = [c for c in course_ids if c]
    if not client or not course_ids:
        return titles
    try:
        response = (
            client.table("courses")
            .select("id, slug, course_translations(lang, title)")
            .in_("id", course_ids)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        rows = []
    for row in rows:
        items = {t.get("lang"): t.get("title") for t in as_list(row.get("course_translations"))}
        titles[row.get("id")] = items.get("sq") or items.get("en") or items.get("mk") or row.get("slug") or ""
    return titles


def join_codes(org_id: str) -> list[dict]:
    """Kodet e bashkësisë (vouchers) e organizatës."""
    from services.admin_ops import list_join_codes

    return list_join_codes(org_id)


def create_join_code(org_id: str, quantity: int = 25) -> tuple[bool, str]:
    """Krijon kod bashkësie për organizatën. Kthen (ok, kodi ose gabim)."""
    from services.admin_ops import create_join_code as _create

    return _create(org_id, quantity)


def _org_id_for_user(client, user: dict) -> Optional[str]:
    """ID-ja e organizatës nga profili në DB.

    Mësim: sesioni e mban vetëm id/email/full_name — jo organization_id.
    Prandaj duhet lexuar nga profili, ndryshe paneli i organizatës del bosh
    për org_admin-in (shfaqet "organizata nuk është e lidhur").
    """
    org_id = user.get("organization_id")
    if org_id:
        return org_id
    user_id = user.get("id")
    if not user_id:
        return None
    try:
        response = (
            client.table("profiles")
            .select("organization_id")
            .eq("id", user_id)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
        if rows:
            return rows[0].get("organization_id")
    except Exception:
        return None
    return None


def current_org(user: dict) -> Optional[dict]:
    """Organizata e përdoruesit (platform_admin e sheh të parën)."""
    client = _client()
    if not client:
        return None
    from services.auth import current_role

    org_id = _org_id_for_user(client, user)
    try:
        if current_role() == "platform_admin" and not org_id:
            response = client.table("organizations").select(
                "id, name, slug, plan, seats_total, seats_used, invoice_email, country"
            ).order("name", desc=False).limit(1).execute()
            rows = getattr(response, "data", None) or []
            return rows[0] if rows else None
        if not org_id:
            return None
        response = client.table("organizations").select(
            "id, name, slug, plan, seats_total, seats_used, invoice_email, country"
        ).eq("id", org_id).limit(1).execute()
        rows = getattr(response, "data", None) or []
        return rows[0] if rows else None
    except Exception:
        return None


def team_rows(org_id: str) -> list[dict]:
    """Ekipi i organizatës: anëtarët + progresi + certifikatat."""
    client = _client()
    if not client or not org_id:
        return []
    try:
        response = (
            client.table("profiles")
            .select("id, full_name, email, role, created_at, is_minor")
            .eq("organization_id", org_id)
            .order("full_name", desc=False)
            .execute()
        )
        members = getattr(response, "data", None) or []
    except Exception:
        return []

    result = []
    for member in members:
        user_id = member.get("id")
        progress = 0
        completed = 0
        try:
            done = (
                client.table("lesson_progress")
                .select("lesson_id, completed_at")
                .eq("user_id", user_id)
                .not_.is_("completed_at", "null")
                .execute()
            )
            done_rows = getattr(done, "data", None) or []
            completed = len(done_rows)
            total = (
                client.table("lessons")
                .select("id")
                .execute()
            )
            total_rows = getattr(total, "data", None) or []
            if total_rows:
                progress = int(round(completed * 100 / len(total_rows)))
        except Exception:
            completed = 0
            progress = 0
        certificates = []
        try:
            response = (
                client.table("certificates")
                .select("code, status, score, issued_at, course_id")
                .eq("organization_id", org_id)
                .eq("user_id", user_id)
                .order("issued_at", desc=False)
                .execute()
            )
            certificates = getattr(response, "data", None) or []
        except Exception:
            certificates = []
        course_titles = _course_titles([c.get("course_id") for c in certificates])
        cert_rows = []
        for cert in certificates:
            cert_rows.append(
                {
                    "code": cert.get("code"),
                    "status": cert.get("status"),
                    "score": cert.get("score") or 0,
                    "issued_at": str(cert.get("issued_at") or "")[:10],
                    "course": course_titles.get(cert.get("course_id"), ""),
                }
            )
        result.append(
            {
                "id": user_id,
                "full_name": member.get("full_name") or member.get("email") or "",
                "email": member.get("email") or "",
                "role": member.get("role") or "learner",
                "created_at": str(member.get("created_at") or "")[:10],
                "completed": completed,
                "progress": progress,
                "certificates": cert_rows,
                "valid_certificates": sum(1 for c in cert_rows if c.get("status") == "valid"),
            }
        )
    return result


def evidence_csv(org: dict, rows: list[dict]) -> str:
    """CSV i evidence pack-ut (për auditim)."""
    buffer = io.StringIO()
    writer = csv.writer(buffer, lineterminator="\n")
    writer.writerow(
        ["organization", "name", "email", "role", "joined", "lessons_completed",
         "progress_percent", "certificate_code", "course", "certificate_status", "score"]
    )
    for row in rows:
        if not row.get("certificates"):
            writer.writerow(
                [org.get("name", ""), row.get("full_name", ""), row.get("email", ""),
                 row.get("role", ""), row.get("created_at", ""), row.get("completed", 0),
                 row.get("progress", 0), "", "", "", ""]
            )
            continue
        for cert in row["certificates"]:
            writer.writerow(
                [org.get("name", ""), row.get("full_name", ""), row.get("email", ""),
                 row.get("role", ""), row.get("created_at", ""), row.get("completed", 0),
                 row.get("progress", 0), cert.get("code", ""), cert.get("course", ""),
                 cert.get("status", ""), cert.get("score", 0)]
            )
    return buffer.getvalue()


def evidence_pdf(org: dict, rows: list[dict], lang: str = "sq") -> bytes:
    """Evidence pack në PDF ( tabela e ekipit me certifikatat)."""
    from reportlab.lib import colors
    from reportlab.lib.pagesizes import A4, landscape
    from reportlab.pdfbase import pdfmetrics
    from reportlab.pdfgen import canvas as pdfcanvas

    from services.certificates import register_fonts

    register_fonts()

    def font(name: str = "SirotaSans") -> str:
        try:
            pdfmetrics.getFont(name)
            return name
        except Exception:
            return "Helvetica"

    titles = {
        "sq": "Evidence pack — trajnime të sigurisë kibernetike",
        "en": "Evidence pack — cyber security training",
        "mk": "Evidence pack — обуки за сајбер безбедност",
    }
    headers = {
        "sq": ["Emri", "Email", "Kursi", "Kodi", "Statusi", "Pikët", "Data"],
        "en": ["Name", "Email", "Course", "Code", "Status", "Score", "Date"],
        "mk": ["Име", "Е-пошта", "Курс", "Код", "Статус", "Поени", "Датум"],
    }
    buffer = io.BytesIO()
    pdf = pdfcanvas.Canvas(buffer, pagesize=landscape(A4))
    width, height = landscape(A4)
    pdf.setFont(font("SirotaSans-Bold"), 16)
    pdf.drawString(40, height - 50, titles.get(lang, titles["sq"]))
    pdf.setFont(font(), 10)
    pdf.drawString(40, height - 68, f"{org.get('name', '')} · {org.get('slug', '')}")
    pdf.setFont(font(), 9)
    pdf.drawString(40, height - 84, f"{org.get('plan', '')} · seats: {org.get('seats_used', 0)}/{org.get('seats_total', 0)}")

    columns = [40, 190, 330, 470, 570, 640, 700]
    top = height - 110
    pdf.setFont(font("SirotaSans-Bold"), 9)
    for index, head in enumerate(headers.get(lang, headers["sq"])):
        pdf.drawString(columns[index], top, head)
    pdf.line(40, top - 4, width - 40, top - 4)

    y = top - 20
    pdf.setFont(font(), 8.5)
    for row in rows:
        certs = row.get("certificates") or []
        if not certs:
            certs = [{"course": "-", "code": "-", "status": "-", "score": "-", "issued_at": "-"}]
        for cert in certs:
            values = [
                (row.get("full_name", "") or "")[:26],
                (row.get("email", "") or "")[:26],
                (cert.get("course", "") or "")[:26],
                cert.get("code", "") or "",
                cert.get("status", "") or "",
                str(cert.get("score", "") or ""),
                cert.get("issued_at", "") or "",
            ]
            for index, value in enumerate(values):
                pdf.drawString(columns[index], y, value)
            y -= 14
            if y < 60:
                pdf.showPage()
                pdf.setFont(font(), 8.5)
                y = height - 60
    pdf.showPage()
    pdf.save()
    return buffer.getvalue()
