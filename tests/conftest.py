"""Konfigurim i testeve.

Testet duhet te punojne gjithmone ne MODALIT DEMO (pa DB), edhe kur .env lokal
ka nje Supabase reale — perndryshe testet "shfaqin" te dhenat reale dhe bien.

Per te ekzekutuar testet me DB te vertete:
    SIROTA_TEST_WITH_DB=1 python -m pytest tests -q
"""
import os
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
if str(ROOT) not in sys.path:
    sys.path.insert(0, str(ROOT))

if os.environ.get("SIROTA_TEST_WITH_DB") != "1":
    # config.py perdor os.environ.setdefault() per .env, pra vlerat qe vendosim
    # ketu mbeten (kyet nuk mbushen me .env).
    for _key in ("SUPABASE_URL", "SUPABASE_ANON_KEY", "SUPABASE_SERVICE_KEY"):
        os.environ[_key] = ""
    # Testet POSTojne pa token CSRF (testet e sigurise e coverojne vetë).
    os.environ.setdefault("CSRF_ENABLED", "0")
