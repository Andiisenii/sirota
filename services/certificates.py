"""Certifikatat PDF me QR + verifikim publik.

Mësimi nga projekti i mëparshëm: fonti duhet të jetë NË REPO (jo i sistemit),
përndryshe në Linux shkronjat sq/mk delin si katrorë të zinj (tofu).
"""
from __future__ import annotations

import io
import secrets
from datetime import datetime, timedelta, timezone
from typing import Optional

from flask import current_app

import i18n

FONTS_REGISTERED = False

CERT_TEXTS = {
    "title": {
        "sq": "Certifikatë e përfundimit të trajnimit",
        "en": "Certificate of Training Completion",
        "mk": "Сертификат за завршено обучение",
    },
    "awarded_to": {"sq": "u lëshua", "en": "awarded to", "mk": "се доделува на"},
    "for_completion": {
        "sq": "për përfundimin e kursit",
        "en": "for completing the course",
        "mk": "за завршување на курсот",
    },
    "score": {"sq": "Rezultati", "en": "Score", "mk": "Резултат"},
    "date": {"sq": "Data e lëshimit", "en": "Date of issue", "mk": "Датум на издавање"},
    "code": {"sq": "Kodi", "en": "Code", "mk": "Код"},
    "verify": {
        "sq": "Verifikoni këtë certifikatë online:",
        "en": "Verify this certificate online:",
        "mk": "Проверете го овој сертификат онлај:",
    },
    "issuer": {"sq": "Sirota — trajnime për sigurinë kibernetike", "en": "Sirota — cyber security training", "mk": "Сирота — обуки за сајбер безбедност"},
    "sponsor": {"sq": "Sponsorizuar nga", "en": "Sponsored by", "mk": "Спонзорирано од"},
    "signature": {"sq": "Drejtori i trajnimeve", "en": "Training Director", "mk": "Директор за обучение"},
    "validity": {
        "sq": "Ky certifikatë është i vlefshëm për {months} muaj.",
        "en": "This certificate is valid for {months} months.",
        "mk": "Овој сертификат важи {months} месеци.",
    },
    "code_hint": {"sq": "Kodi", "en": "Code", "mk": "Код"},
    "contact": {"sq": "Kontakt", "en": "Contact", "mk": "Контакт"},
    "hours": {"sq": "Kohë trajnimi", "en": "Training hours", "mk": "Часови на обука"},
    "serial": {"sq": "Nr. serial", "en": "Serial no.", "mk": "Сериски број"},
    "type_completion": {
        "sq": "Certifikatë përfundimi kursi",
        "en": "Course completion certificate",
        "mk": "Сертификат за завршен курс",
    },
    "type_distinction": {
        "sq": "Certifikatë me dallim",
        "en": "Certificate with distinction",
        "mk": "Сертификат со пофекност",
    },
    "legal_note": {
        "sq": "Certifikata dëshmon përfundimin e kursit dhe nuk zëvendëson trajnimin e detyrueshëm profesional.",
        "en": "This certificate confirms course completion and does not replace mandatory professional training.",
        "mk": "Сертификатот го потврдува завршувањето на курсот и не го заменува задолжителното професионално обучение.",
    },
}

# Llojet e certifikatës
TYPE_COMPLETION = "completion"
TYPE_DISTINCTION = "distinction"
DISTINCTION_SCORE = 90  # >= 90% → "me dallim"


def certificate_type(score: int) -> str:
    """Lloji i certifikatës sipas rezultatit."""
    try:
        value = int(score)
    except (TypeError, ValueError):
        return TYPE_COMPLETION
    return TYPE_DISTINCTION if value >= DISTINCTION_SCORE else TYPE_COMPLETION


def make_serial(code: str, issued: Optional[datetime] = None) -> str:
    """Numri serial i certifikatës: SR-{vite}-{kod pa prefiks}."""
    year = (issued or datetime.now(timezone.utc)).year
    body = (code or "").replace("SIROTA-", "").replace("-", "")
    return f"SR-{year}-{body}" if body else f"SR-{year}"


def register_fonts() -> None:
    """Regjistron DejaVuSans në ReportLab nga skedarët e repo-s."""
    global FONTS_REGISTERED
    if FONTS_REGISTERED:
        return
    from reportlab.pdfbase import pdfmetrics
    from reportlab.pdfbase.ttfonts import TTFont

    regular = _resolve_font(current_app.config.get("REPORT_FONT_PATH"), "DejaVuSans.ttf")
    bold = _resolve_font(current_app.config.get("REPORT_FONT_BOLD_PATH"), "DejaVuSans-Bold.ttf")
    try:
        if regular:
            pdfmetrics.registerFont(TTFont("SirotaSans", regular))
        if bold:
            pdfmetrics.registerFont(TTFont("SirotaSans-Bold", bold))
        from reportlab.pdfbase.pdfmetrics import registerFontFamily

        registerFontFamily(
            "SirotaSans", normal="SirotaSans", bold="SirotaSans-Bold",
            italic="SirotaSans", boldItalic="SirotaSans-Bold",
        )
    except Exception as exc:  # noqa: BLE001
        current_app.logger.warning("Sirota: fonti i PDF-së s'u regjistrua (%s) — do të përdoret Helvetica", exc)
    FONTS_REGISTERED = True


def _resolve_font(path: Optional[str], fallback_name: str) -> Optional[str]:
    """Zgjidh rrugën e fontit: absolute ose relative (ndaj BASE_DIR), me fallback në repo.

    Mësimi: në Linux nuk ka fontet e sistemit; nëse rruga nuk ekziston,
    ReportLab kthehet te Helvetica dhe shkronjat kirilike dalin si katrorë.
    """
    from pathlib import Path

    candidates = []
    if path:
        candidate = Path(path)
        if not candidate.is_absolute():
            candidate = Path(current_app.root_path) / candidate
        candidates.append(candidate)
    candidates.append(Path(current_app.root_path) / "static" / "fonts" / "pdf" / fallback_name)
    for candidate in candidates:
        if candidate.exists():
            return str(candidate)
    return None


def _font(name: str = "SirotaSans") -> str:
    from reportlab.pdfbase import pdfmetrics

    try:
        pdfmetrics.getFont(name)
        return name
    except Exception:
        return "Helvetica"



def organization_name(organization_id: Optional[str]) -> str:
    """Emri i organizatës sponsorizuese (bosh nëse s'ka ose s'ka gabim)."""
    if not organization_id:
        return ""
    try:
        from services.supabase_client import get_service_client

        client = get_service_client()
        if not client:
            return ""
        response = (
            client.table("organizations")
            .select("name")
            .eq("id", organization_id)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return ""
    return (rows[0].get("name") or "") if rows else ""


def make_code() -> str:
    """Kod i lexueshëm: SIROTA-XXXX-XXXX."""
    alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
    part = lambda: "".join(secrets.choice(alphabet) for _ in range(4))  # noqa: E731
    return f"SIROTA-{part()}-{part()}"


def create_certificate(
    user_id: str,
    course_id: str,
    course_title: str,
    course_slug: str = "",
    score: int = 0,
    lang: str = "sq",
    months: int = 12,
    duration_min: int = 0,
    cert_type: str = "",
) -> Optional[dict]:
    """Lëshon certifikatën në DB (service key). Kthen rreshtin ose None.

    Përdoret nga:
      * services/exam.py      → lëshim AUTOMATIK pas provimit
      * services/progress.py  → lëshim pas përfundimit të kursit (pa provim)
      * services/admin_ops.py → lëshim manual nga paneli i adminit

    Mësim: insert-i bëhet me service key (RLS e ndalon shkrimin nga klienti),
    prandaj kërkesa duhet të jetë e lidhur me një përdorues + kurs realë.
    """
    from services.supabase_client import get_service_client

    client = get_service_client()
    if not client or not user_id or not course_id:
        return None
    try:
        response = (
            client.table("certificates")
            .select("id, code, verify_slug, status, issued_at, expires_at, score")
            .eq("user_id", user_id)
            .eq("course_id", course_id)
            .limit(1)
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        rows = []
    if rows:
        return rows[0]  # ekziston tashmë → mos krijo dublikatë

    issued = datetime.now(timezone.utc)
    expires = issued + timedelta(days=31 * (months or 12))
    code = make_code()
    serial = make_serial(code, issued)
    cert_type = cert_type or certificate_type(score)
    verify_slug = make_verify_slug(
        {
            "c": course_slug or course_title,
            "code": code,
            "d": issued.strftime("%d.%m.%Y"),
            "l": lang,
            "s": score,
            "t": course_title,
        }
    )
    try:
        response = (
            client.table("certificates")
            .insert(
                {
                    "code": code,
                    "verify_slug": verify_slug,
                    "user_id": user_id,
                    "course_id": course_id,
                    "issued_at": issued.isoformat(),
                    "expires_at": expires.isoformat(),
                    "status": "valid",
                    "score": score,
                    "duration_min": int(duration_min or 0),
                    "certificate_type": cert_type,
                    "serial": serial,
                }
            )
            .execute()
        )
        rows = getattr(response, "data", None) or []
    except Exception:
        return None
    return rows[0] if rows else None


def make_verify_slug(payload: Optional[dict] = None) -> str:
    """Slug i verifikueshëm.

    Me databazë → slug i rastësishëm (verifikohet duke kërkuar në DB).
    Pa databazë (demo) → slug i nënshkruar: base64(payload) + HMAC-SHA256
    me SECRET_KEY → verifikohet pa asnjë databazë.
    """
    if not payload:
        return secrets.token_urlsafe(12).replace("-", "").replace("_", "").lower()[:16]
    import base64
    import hashlib
    import hmac
    import json

    from flask import current_app

    body = base64.urlsafe_b64encode(
        json.dumps(payload, ensure_ascii=False, sort_keys=True).encode("utf-8")
    ).decode("ascii").rstrip("=")
    secret = (current_app.config.get("SECRET_KEY") or "sirota").encode("utf-8")
    signature = hmac.new(secret, body.encode("ascii"), hashlib.sha256).hexdigest()[:16]
    return f"{body}.{signature}"


def read_verify_slug(slug: str) -> Optional[dict]:
    """Lexon slug-un e nënshkruar (pa DB). Kthen payload-in ose None."""
    if not slug or "." not in slug:
        return None
    import base64
    import hashlib
    import hmac
    import json

    from flask import current_app

    body, _, signature = slug.partition(".")
    if not body or not signature:
        return None
    secret = (current_app.config.get("SECRET_KEY") or "sirota").encode("utf-8")
    expected = hmac.new(secret, body.encode("ascii"), hashlib.sha256).hexdigest()[:16]
    if not hmac.compare_digest(expected, signature):
        return None
    try:
        padding = "=" * (-len(body) % 4)
        raw = base64.urlsafe_b64decode(body + padding).decode("utf-8")
        data = json.loads(raw)
    except Exception:
        return None
    return data if isinstance(data, dict) else None


def build_certificate_pdf(
    full_name: str,
    course_title: str,
    score: int,
    issued_at: str,
    code: str,
    verify_url: str,
    lang: str = "sq",
    sponsor: Optional[str] = None,
    signer: Optional[str] = None,
    contact: Optional[str] = None,
    months: int = 12,
    issuer: Optional[str] = None,
    duration_min: int = 0,
    serial: str = "",
    cert_type: str = "",
    legal_note: str = "",
) -> bytes:
    """Krijon certifikatën PDF (bytes)."""
    from reportlab.lib import colors
    from reportlab.lib.pagesizes import A4, landscape
    from reportlab.lib.units import mm
    from reportlab.pdfgen import canvas

    register_fonts()
    regular = _font("SirotaSans")
    bold = _font("SirotaSans-Bold")

    width, height = landscape(A4)
    buffer = io.BytesIO()
    pdf = canvas.Canvas(buffer, pagesize=(width, height))
    pdf.setTitle(f"Sirota — {code}")

    accent = colors.HexColor("#2F8C7D")
    ink = colors.HexColor("#1A2A31")
    muted = colors.HexColor("#6B7E88")
    paper = colors.HexColor("#FFFFFF")
    cream = colors.HexColor("#F6FAF8")

    # ---- sfondi dhe korniza
    pdf.setFillColor(paper)
    pdf.rect(0, 0, width, height, fill=1, stroke=0)
    pdf.setFillColor(cream)
    pdf.rect(10 * mm, 10 * mm, width - 20 * mm, height - 20 * mm, fill=1, stroke=0)
    pdf.setStrokeColor(accent)
    pdf.setLineWidth(1.2)
    pdf.rect(14 * mm, 14 * mm, width - 28 * mm, height - 28 * mm, fill=0, stroke=1)

    # ---- shiriti i sipërm
    pdf.setFillColor(accent)
    pdf.rect(14 * mm, height - 32 * mm, width - 28 * mm, 8 * mm, fill=1, stroke=0)

    # ---- logo (ylli i thjeshtë: formë e mbrojtjes)
    pdf.setFillColor(accent)
    cx, cy, r = 30 * mm, height - 48 * mm, 11 * mm
    path = pdf.beginPath()
    path.moveTo(cx, cy + r)
    path.lineTo(cx + r * 0.86, cy + r * 0.5)
    path.lineTo(cx + r * 0.86, cy - r * 0.3)
    path.curveTo(cx + r * 0.86, cy - r * 0.95, cx + r * 0.2, cy - r * 1.3, cx, cy - r * 1.45)
    path.curveTo(cx - r * 0.2, cy - r * 1.3, cx - r * 0.86, cy - r * 0.95, cx - r * 0.86, cy - r * 0.3)
    path.lineTo(cx - r * 0.86, cy + r * 0.5)
    path.close()
    pdf.drawPath(path, fill=1, stroke=0)
    pdf.setStrokeColor(colors.white)
    pdf.setLineWidth(2.4)
    pdf.line(cx - r * 0.34, cy + r * 0.05, cx - r * 0.08, cy - r * 0.32)
    pdf.line(cx - r * 0.08, cy - r * 0.32, cx + r * 0.42, cy + r * 0.42)

    # ---- titulli
    pdf.setFillColor(ink)
    pdf.setFont(bold, 22)
    pdf.drawString(46 * mm, height - 46 * mm, "Sirota")
    pdf.setFillColor(muted)
    pdf.setFont(regular, 10)
    pdf.drawString(46 * mm, height - 53 * mm, issuer or CERT_TEXTS["issuer"][lang])

    pdf.setFillColor(accent)
    pdf.setFont(bold, 26)
    pdf.drawCentredString(width / 2, height - 64 * mm, CERT_TEXTS["title"][lang])

    # ---- lloji i certifikatës (përfundim / me dallim) — badge lart djathtas
    type_key = "type_distinction" if cert_type == TYPE_DISTINCTION else "type_completion"
    pdf.setFillColor(accent)
    pdf.setFont(bold, 10)
    pdf.drawRightString(width - 28 * mm, height - 45 * mm, CERT_TEXTS[type_key][lang])

    # ---- emri
    pdf.setFillColor(muted)
    pdf.setFont(regular, 11)
    pdf.drawCentredString(width / 2, height - 80 * mm, CERT_TEXTS["awarded_to"][lang])
    pdf.setFillColor(ink)
    pdf.setFont(bold, 28)
    pdf.drawCentredString(width / 2, height - 94 * mm, full_name)

    # ---- Kursi
    pdf.setFillColor(muted)
    pdf.setFont(regular, 11)
    pdf.drawCentredString(width / 2, height - 106 * mm, CERT_TEXTS["for_completion"][lang])
    pdf.setFillColor(ink)
    pdf.setFont(bold, 17)
    pdf.drawCentredString(width / 2, height - 118 * mm, course_title)

    # ---- të dhënat (kuti)
    box_y = height - 146 * mm
    pdf.setStrokeColor(colors.HexColor("#CFE0DA"))
    pdf.setFillColor(paper)
    pdf.roundRect(70 * mm, box_y, width - 140 * mm, 22 * mm, 3 * mm, fill=1, stroke=1)

    cells = [
        (CERT_TEXTS["score"][lang], f"{score}%"),
        (CERT_TEXTS["date"][lang], issued_at),
    ]
    if duration_min:
        hours = duration_min / 60.0
        hours_text = f"{hours:.1f}".rstrip("0").rstrip(".")
        cells.append((CERT_TEXTS["hours"][lang], f"{hours_text} h"))
    cells.append((CERT_TEXTS["code"][lang], code))
    cell_w = (width - 140 * mm) / len(cells)
    for index, (label, value) in enumerate(cells):
        x = 70 * mm + cell_w * index + cell_w / 2
        pdf.setFillColor(muted)
        pdf.setFont(regular, 8.5)
        pdf.drawCentredString(x, box_y + 13 * mm, label)
        pdf.setFillColor(ink)
        pdf.setFont(bold, 10 if len(value) > 14 else 12)
        pdf.drawCentredString(x, box_y + 6 * mm, value)

    # ---- lloji i certifikatës (përfundim / me dallim) — vendosur lart djathtas

    # ---- QR + linku i verifikimit (i plotë, pa ndërprerje)
    qr_path = _make_qr(verify_url)
    if qr_path:
        pdf.drawImage(qr_path, 22 * mm, 26 * mm, 30 * mm, 30 * mm, preserveAspectRatio=True)
        pdf.setFillColor(muted)
        pdf.setFont(regular, 7.5)
        pdf.drawString(56 * mm, 46 * mm, CERT_TEXTS["verify"][lang])
        pdf.setFillColor(ink)
        pdf.setFont(regular, 9)
        short_link = verify_url.split("/verify/")[0].rstrip("/") + "/verify"
        pdf.drawString(56 * mm, 40 * mm, short_link)
        pdf.setFillColor(muted)
        pdf.setFont(regular, 8)
        pdf.drawString(56 * mm, 35 * mm, f"{CERT_TEXTS['code_hint'][lang]}: {code}")

    # ---- sponsor + kontakt + vlefshmëria
    if sponsor:
        pdf.setFillColor(muted)
        pdf.setFont(regular, 9)
        pdf.drawString(56 * mm, 30 * mm, f"{CERT_TEXTS['sponsor'][lang]}: {sponsor}")
    if contact:
        pdf.setFillColor(muted)
        pdf.setFont(regular, 8)
        pdf.drawString(56 * mm, 25.5 * mm, f"{CERT_TEXTS['contact'][lang]}: {contact}")
    pdf.setFillColor(muted)
    pdf.setFont(regular, 8.5)
    validity_line = CERT_TEXTS["validity"][lang].format(months=months)
    if serial:
        validity_line = f"{validity_line}  ·  {CERT_TEXTS['serial'][lang]}: {serial}"
    pdf.drawString(56 * mm, 22.5 * mm, validity_line)

    # ---- shënimi ligjor (i konfigurueshëm)
    note = legal_note or CERT_TEXTS["legal_note"][lang]
    if note:
        pdf.setFillColor(muted)
        pdf.setFont(regular, 6.5)
        pdf.drawCentredString(width / 2, 16.5 * mm, note)

    # ---- nënshkrimi
    pdf.setStrokeColor(colors.HexColor("#CFE0DA"))
    pdf.line(width - 70 * mm, 28 * mm, width - 28 * mm, 28 * mm)
    if signer:
        pdf.setFillColor(ink)
        pdf.setFont(bold, 11)
        pdf.drawRightString(width - 28 * mm, 31 * mm, signer)
    pdf.setFillColor(muted)
    pdf.setFont(regular, 8.5)
    pdf.drawRightString(width - 28 * mm, 23 * mm, CERT_TEXTS["signature"][lang])

    pdf.showPage()
    pdf.save()
    return buffer.getvalue()


def _make_qr(data: str) -> Optional[str]:
    """Kthen rrugën e skedarit PNG të QR-it (temp) ose None."""
    try:
        import qrcode
        import tempfile
    except ImportError:
        return None
    try:
        image = qrcode.make(data, box_size=8, border=2)
        handle = tempfile.NamedTemporaryFile(suffix=".png", delete=False)
        image.save(handle.name)
        return handle.name
    except Exception:
        return None
