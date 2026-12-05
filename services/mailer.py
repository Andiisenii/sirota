"""Sirota — dërgimi i email-eve (opsional, me SMTP).

Pa konfigurim SMTP, funksionet kthejnë False dhe admini e kopion manualisht
linkun (e shfaqur në panel). Konfigurimi (në .env ose te Vercel):

    SMTP_HOST=smtp.gmail.com
    SMTP_PORT=587
    SMTP_USER=postmaster@sirota.mk
    SMTP_PASS=...
    SMTP_FROM=Sirota <postmaster@sirota.mk>
    SMTP_STARTTLS=1

Mësim: Supabase-i dërgon email-et e veta (jo nga email-i yt) — prandaj për
"link nga email-i im" duhet SMTP i vet.
"""
from __future__ import annotations

import os
import smtplib
from email.message import EmailMessage
from typing import Optional

from flask import current_app


def _settings() -> dict:
    return {
        "host": (current_app.config.get("SMTP_HOST") or os.environ.get("SMTP_HOST") or "").strip(),
        "port": int(current_app.config.get("SMTP_PORT") or os.environ.get("SMTP_PORT") or 587),
        "user": (current_app.config.get("SMTP_USER") or os.environ.get("SMTP_USER") or "").strip(),
        "password": (current_app.config.get("SMTP_PASS") or os.environ.get("SMTP_PASS") or "").strip(),
        "sender": (current_app.config.get("SMTP_FROM") or os.environ.get("SMTP_FROM") or "").strip(),
        "starttls": str(
            current_app.config.get("SMTP_STARTTLS", os.environ.get("SMTP_STARTTLS", "1"))
        ).lower() in ("1", "true", "yes"),
    }


def is_configured() -> bool:
    settings = _settings()
    return bool(settings["host"] and settings["user"] and settings["password"])


def send(to: str, subject: str, body: str, html: Optional[str] = None) -> bool:
    """Dërgon email-in. Kthen True nëse u dërgua."""
    settings = _settings()
    if not (settings["host"] and settings["user"] and settings["password"] and to):
        return False
    sender = settings["sender"] or settings["user"]
    message = EmailMessage()
    message["From"] = sender
    message["To"] = to
    message["Subject"] = subject
    message.set_content(body)
    if html:
        message.add_alternative(html, subtype="html")
    try:
        with smtplib.SMTP(settings["host"], settings["port"], timeout=30) as server:
            if settings["starttls"]:
                server.starttls()
            server.login(settings["user"], settings["password"])
            server.send_message(message)
    except Exception as exc:  # noqa: BLE001
        try:
            current_app.logger.warning("Sirota: email-i dështoi (%s)", exc)
        except Exception:
            pass
        return False
    return True


def send_password_reset(to: str, link: str, name: str = "") -> bool:
    """Email-i i rivendosjes së fjalëkalimit."""
    import i18n

    lang = "sq"
    try:
        lang = i18n.current_lang()
    except Exception:
        pass
    greetings = {
        "sq": (f"Përshëndetje {name}," if name else "Përshëndetje,",
               "Merrni këtë link për të vendosur fjalëkalimin e ri. Linku vlen 48 orë.",
               "Nëse nuk e keni kërkuar ju, thjesht e injoroni këtë email — asgjë nuk ndryshon."),
        "en": (f"Hello {name}," if name else "Hello,",
               "Use this link to set a new password. The link is valid for 48 hours.",
               "If you did not request this, just ignore this email — nothing changes."),
        "mk": (f"Здраво {name}," if name else "Здраво,",
               "Користете ја врската за поставување нова лозинка. Врската е валидна 48 часа.",
               "Ако не сте го побарале ова, едноставно занемарете го овај мејл — ништо не се менува."),
    }
    greeting, instruction, note = greetings.get(lang, greetings["sq"])
    subject = "Sirota — vendosni fjalëkalimin e ri" if lang == "sq" else (
        "Sirota — set your new password" if lang == "en" else "Сирота — поставете нова лозинка")
    body = (
        f"{greeting}\n\n{instruction}\n\n{link}\n\n{note}\n\n"
        "Sirota — trajnime të sigurisë kibernetike"
    )
    return send(to, subject, body)
