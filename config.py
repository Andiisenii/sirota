"""Konfigurimi i Sirotës — nga ambienti (env), me vlera të sigurta për zhvillim."""
import os
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent


def _load_dotenv() -> None:
    """Lexon .env pa varësinë python-dotenv (pa varësi të jashtme)."""
    path = BASE_DIR / ".env"
    if not path.exists():
        return
    for raw in path.read_text(encoding="utf-8", errors="replace").splitlines():
        line = raw.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        key = key.strip()
        value = value.strip().strip('"').strip("'")
        os.environ.setdefault(key, value)


_load_dotenv()


class Config:
    SECRET_KEY = os.environ.get("SECRET_KEY", "sirota-dev-secret-ndrysh-me-ne-prod")

    SUPABASE_URL = os.environ.get("SUPABASE_URL", "")
    SUPABASE_ANON_KEY = os.environ.get("SUPABASE_ANON_KEY", "")
    SUPABASE_SERVICE_KEY = os.environ.get("SUPABASE_SERVICE_KEY", "")

    PUBLIC_BASE_URL = os.environ.get("PUBLIC_BASE_URL", "http://localhost:5000")

    # Kontakti i publikuar ne faqen "Kontakt" (nderrohet me env var ne prod)
    CONTACT_EMAIL = os.environ.get("CONTACT_EMAIL", "kontakt@sirota.mk")

    REPORT_FONT_PATH = os.environ.get(
        "REPORT_FONT_PATH", str(BASE_DIR / "static" / "fonts" / "pdf" / "DejaVuSans.ttf")
    )
    REPORT_FONT_BOLD_PATH = os.environ.get(
        "REPORT_FONT_BOLD_PATH", str(BASE_DIR / "static" / "fonts" / "pdf" / "DejaVuSans-Bold.ttf")
    )

    # Seanca e përdoruesit (cookie)
    SESSION_COOKIE_NAME = "sirota_session"
    SESSION_COOKIE_SAMESITE = "Lax"
    SESSION_COOKIE_SECURE = os.environ.get("SESSION_COOKIE_SECURE", "0") == "1"

    # Siguria
    CSRF_ENABLED = os.environ.get("CSRF_ENABLED", "1") == "1"

    # Gjuha
    DEFAULT_LANG = "sq"
    SUPPORTED_LANGS = ("sq", "en", "mk")

    # Përmbajtja
    CONTENT_LANGS = ("sq", "en", "mk")
    CERT_VALID_MONTHS = 12

    # Provi: sa shkelje (ndërrim tabi/dritarje) lejohen para se të vlerësohet
    # "i pavlefshëm". 0 = zero tolerance (çdo shkelje e vret certifikatën).
    # Mësimi nga 06/12: me zero-tolerance çdo false positive shkatërron
    # certifikatën → 2 shkelje lejojnë një gabim njerëzor pa ndërprerë provin.
    EXAM_MAX_VIOLATIONS = int(os.environ.get("EXAM_MAX_VIOLATIONS", "2"))

    # Emituesi i certifikatës (mund të ndryshohet me env var)
    CERT_ISSUER = os.environ.get(
        "CERT_ISSUER", "Sirota — trajnime për sigurinë kibernetike"
    )
    # Emri i personit/organizatës që nënshkruan certifikatën
    CERT_SIGNER_NAME = os.environ.get("CERT_SIGNER_NAME", "")
    # Kontakti i emituesit (shfaqet në PDF)
    CERT_CONTACT = os.environ.get("CERT_CONTACT", CONTACT_EMAIL)
    # Shënimi ligjor në fund të certifikatës (bosh → teksti i parazgjedhur)
    CERT_LEGAL_NOTE = os.environ.get("CERT_LEGAL_NOTE", "")

    MAX_CONTENT_LENGTH = 8 * 1024 * 1024  # 8 MB (ngarkime dëshmish)


class ProdConfig(Config):
    # Në Vercel/https: True. Për teste lokale mbi http: vendos SESSION_COOKIE_SECURE=0
    SESSION_COOKIE_SECURE = os.environ.get("SESSION_COOKIE_SECURE", "1") == "1"


def get_config() -> type:
    env = os.environ.get("FLASK_ENV", "development")
    return ProdConfig if env == "production" else Config
