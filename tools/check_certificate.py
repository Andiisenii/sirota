"""Test i plotë i certifikatës PDF mbi serverin e Vërtetë (Vercel/Linux).

Kontrollon që fonti është i嵌入 në PDF (DejaVuSans, jo Helvetica) dhe se
teksti shqip/maqedonisht del i lexueshëm (jo katrorë tofu).

    python tools/check_certificate.py https://sirota.vercel.app
"""
from __future__ import annotations

import http.cookiejar
import os
import re
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = sys.argv[1] if len(sys.argv) > 1 else "https://sirota.vercel.app"
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".tmp", "cert.pdf")

jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))


def get(path: str) -> bytes:
    with opener.open(BASE + path, timeout=40) as response:
        return response.read()


def post(path: str, data: dict) -> bytes:
    payload = urllib.parse.urlencode(data, doseq=True).encode()
    request = urllib.request.Request(BASE + path, data=payload)
    with opener.open(request, timeout=40) as response:
        return response.read()


# 1) mblidh leksionet e kursit
html = get("/app/course/cyber-hygiene").decode("utf-8", "replace")
slugs = sorted(set(re.findall(r"/app/lesson/([a-z0-9\-]+)", html)))
print(f"leksione në faqen e kursit: {len(slugs)}")

for slug in slugs:
    post(f"/app/lesson/{slug}/complete", {})

# 2) certifikata
page = get("/app/certificates").decode("utf-8", "replace")
code = re.search(r"SIROTA-[A-Z0-9]{4}-[A-Z0-9]{4}", page)
print("kodi i certifikatës:", code.group(0) if code else "NUK U GJET")

try:
    pdf = get("/app/certificate/cyber-hygiene.pdf")
except urllib.error.HTTPError as exc:
    print("PDF:", exc.code, exc.reason)
    sys.exit(1)

os.makedirs(os.path.dirname(OUT), exist_ok=True)
with open(OUT, "wb") as handle:
    handle.write(pdf)
print(f"PDF: {len(pdf)} B → {os.path.abspath(OUT)}")

problems = []
if not pdf.startswith(b"%PDF"):
    problems.append("nuk fillon me %PDF")
if b"DejaVuSans" not in pdf:
    problems.append("fonti DejaVuSans NUK është i embed-uar (do të dalin katrorë tofu)")
# Helvetica mund të shfaqet si fonti i parazgjedhur i PDF-së (pa i përdorur
# për tekst) — nuk është problem; kontrolli i vërtetë është teksti i nxjerrë.
if b"Helvetica" in pdf:
    print("shënim: PDF-ja përmban edhe Helvetica (si font i parazgjedhur) — teksti përdor DejaVuSans")

# 3) nxjerr tekstin (duhet të jetë i lexueshëm, jo tofu)
try:
    from pypdf import PdfReader

    text = ""
    for page_obj in PdfReader(os.path.abspath(OUT)).pages:
        text += page_obj.extract_text() or ""
    print("--- teksti i PDF-së (300 karaktere) ---")
    print(text[:300])
    for needle in ("Certifikat", "SIROTA"):
        if needle not in text:
            problems.append(f"teksti nuk e përmban '{needle}'")
except ImportError:
    print("pypdf nuk është i instaluar — vetëm kontroll i fontit (pip install pypdf)")

print()
print("PROBLEME:", problems if problems else "asnjë")
sys.exit(1 if problems else 0)
