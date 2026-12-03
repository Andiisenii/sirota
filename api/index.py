"""Sirota — Vercel serverless entry point.

Vercel's @vercel/python builder expects a top-level WSGI callable; the Flask
app instance qualifies. The project root is added to sys.path so that
`app.py`, `i18n.py`, `config.py`, `services/`, `routes/`, `templates/` and
`static/` resolve.

Në mungesë të SUPABASE_URL (p.sh. në preview-t), aplikacioni punon në
modalit demo: përmbajtja vjen nga services/demo_content.py dhe progresi
ruhet në sesion.
"""
import os
import sys

_HERE = os.path.dirname(os.path.abspath(__file__))
_ROOT = os.path.normpath(os.path.join(_HERE, ".."))
if _ROOT not in sys.path:
    sys.path.insert(0, _ROOT)

try:
    from dotenv import load_dotenv

    load_dotenv(os.path.join(_ROOT, ".env"))
except Exception:  # pragma: no cover
    pass

from app import app  # noqa: E402

# Vercel: sistemi i skedarëve është vetëm për lexim, përveç /tmp
os.environ.setdefault("LOCAL_STORE_DIR", "/tmp/sirota-data")
