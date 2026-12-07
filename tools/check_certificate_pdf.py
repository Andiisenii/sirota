"""Gjeneron një certifikatë PDF (me metadatat e reja) dhe kontrollon tekstin."""
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
sys.path.insert(0, str(ROOT))

from app import create_app  # noqa: E402
from services.certificates import (  # noqa: E402
    build_certificate_pdf,
    certificate_type,
    make_serial,
)

app = create_app()
OUT = ROOT / ".tmp" / "cert_test.pdf"
OUT.parent.mkdir(exist_ok=True)

with app.app_context():
    data = build_certificate_pdf(
        full_name="Test Person",
        course_title="Siguria Kibernetike - Higjiena Dixhitale",
        score=95,
        issued_at="07.12.2026",
        code="SIROTA-E9T3-Z2NB",
        verify_url="https://sirota.vercel.app/verify/abc123",
        lang="sq",
        sponsor="MKD-CIRT",
        signer="Drejtori i Trajnimeve",
        contact="kontakt@sirota.mk",
        months=12,
        issuer="Sirota - trajnime për sigurinë kibernetike",
        duration_min=150,
        serial=make_serial("SIROTA-E9T3-Z2NB"),
        cert_type=certificate_type(95),
    )

OUT.write_bytes(data)
print("PDF:", len(data), "bytes ->", OUT)
print("lloji:", certificate_type(95), "| serial:", make_serial("SIROTA-E9T3-Z2NB"))

import pymupdf  # noqa: E402

doc = pymupdf.open(OUT)
print("---- teksti i PDF ----")
print(doc[0].get_text())
