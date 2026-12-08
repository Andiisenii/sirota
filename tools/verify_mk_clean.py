"""Verifikim pas rregullimit MK: kërkon homoglifë, fjalë të pakthyera dhe terma të mërzitura."""
from __future__ import annotations

import json
import os
import re
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = ROOT / ".tmp" / "mk_verify.md"
PAT = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
if not PAT:
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        PAT = path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
REF = "ezwpdzhqsfwfdkoonvlo"

TABLES = [
    ("public.lesson_translations", "lesson_id", ["title", "body_md", "objectives_md"]),
    ("public.module_translations", "module_id", ["title", "intro_md"]),
    ("public.course_translations", "course_id", ["title", "summary", "description_md"]),
    ("public.quiz_question_translations", "question_id", ["prompt", "scenario_md", "explanation"]),
    ("public.quiz_option_translations", "option_id", ["label"]),
]

BAD_WORDS = [
    "sqemeron", "distancno", "reasonто", "smiri", "Benefit", "summarised", "captive",
    "offsite", "pajisjaта", "Speaker", "plata ", "ограничуarва", "испратaат",
    "поминалo", "надimeкот", "Tajниот", "Koja ", "спокojното", "екранoт",
    "phishing", "backup", "hotspot", "WiFi",
]
# terma që janë OK në MK (teknike/ndërkombëtare)
ALLOWED = {"VPN", "SMS", "USB", "Bluetooth", "BitLocker", "FileVault", "WPA", "QR", "CSV",
           "PDF", "Markdown", "SMTP", "Excel", "WhatsApp", "Gmail", "slug", "Wi-Fi", "МКД-ЦИРТ"}


def sql(query: str, retries: int = 3):
    last = ""
    for attempt in range(retries):
        req = urllib.request.Request(
            f"https://api.supabase.com/v1/projects/{REF}/database/query",
            data=json.dumps({"query": query}).encode(),
            headers={"Authorization": f"Bearer {PAT}", "Content-Type": "application/json"},
            method="POST",
        )
        try:
            with urllib.request.urlopen(req, timeout=180) as r:
                body = r.read().decode()
            return json.loads(body) if body.strip() else []
        except urllib.error.HTTPError as exc:
            last = f"HTTP {exc.code}: {exc.read().decode()[:200]}"
            time.sleep(3 * (attempt + 1))
    raise SystemExit(f"SQL dështoi: {last}")


def main() -> None:
    lines = ["# Verifikim MK (pas rregullimit)", ""]
    total_bad = 0
    total_rows = 0
    for table, id_col, columns in TABLES:
        select = ", ".join([id_col + " as rid"] + [f"{col} as c_{col}" for col in columns])
        rows = sql(f"select {select} from {table} where lang = 'mk'")
        total_rows += len(rows)
        found = []
        for row in rows:
            for col in columns:
                value = row.get(f"c_{col}") or ""
                for word in BAD_WORDS:
                    if word in value:
                        index = value.find(word)
                        snippet = value[max(0, index - 40):index + 60].replace("\n", " ")
                        found.append(f"- {row['rid']} [{col}] „{word}“: …{snippet}…")
        # shkronja latine brenda fjalëve kirilike
        homoglyph = []
        for row in rows:
            for col in columns:
                value = row.get(f"c_{col}") or ""
                for match in re.finditer(r"[а-яА-ЯёЁ]{2,}[a-zA-Z][а-яА-ЯёЁ]{2,}", value):
                    word = match.group(0)
                    if word.strip() in ALLOWED:
                        continue
                    index = match.start()
                    snippet = value[max(0, index - 40):index + 60].replace("\n", " ")
                    homoglyph.append(f"- {row['rid']} [{col}]: …{snippet}…")
        total_bad += len(found) + len(homoglyph)
        lines.append(f"## {table}: rreshta MK {len(rows)} | fjalë të këqija {len(found)} | homoglifë {len(homoglyph)}")
        lines.extend(found[:20])
        lines.extend(homoglyph[:20])
        lines.append("")
    lines.append(f"\nGJITHSEJ: {total_rows} rreshta MK | {total_bad} gjetje të mbetura")
    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"rreshta MK: {total_rows} | gjetje të mbetura: {total_bad} → {OUT}")


if __name__ == "__main__":
    main()
