"""Aplikon rregullimet MK në DB me verifikim: kontrollon tekstin aktual, pastaj e ndryshon.

- nëse ID-ja nuk ekziston (gabim në raport) → e gjen rreshtin me kërkim të tekstit
- pas UPDATE-it kontrollon që teksti u ndryshua vërtet
"""
from __future__ import annotations

import json
import os
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
PAT = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
if not PAT:
    path = Path.home() / ".supabase" / "access-token"
    if path.exists():
        PAT = path.read_text(encoding="utf-8", errors="replace").strip().lstrip("\ufeff")
REF = "ezwpdzhqsfwfdkoonvlo"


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
            last = f"HTTP {exc.code}: {exc.read().decode()[:300]}"
            time.sleep(3 * (attempt + 1))
    raise SystemExit(f"SQL dështoi: {last}")


def q(text: str) -> str:
    assert "$$" not in text
    return "'" + text.replace("'", "''") + "'"


TABLES = {
    "lesson": ("public.lesson_translations", "lesson_id",
               ["title", "body_md", "objectives_md"]),
    "question": ("public.quiz_question_translations", "question_id",
                 ["prompt", "scenario_md", "explanation"]),
    "option": ("public.quiz_option_translations", "option_id", ["label"]),
}

# (tipi, id, kolona, gabim -> saktë)
FIXES = [
    ("lesson", "01ac74a3-9728-540b-a194-f373983864f4", "body_md",
     "користe само познат провајдер", "користи само познат провајдер"),
    ("lesson", "59a7c535-072c-5d71-b1a1-16267f28b508", "body_md",
     "me të qarta ограничуarва", "со јасни ограничувања"),
    ("lesson", "59a7c535-072c-5d71-b1a1-16267f28b508", "body_md",
     "како телевизор или Speaker", "како телевизор или звучник"),
    ("question", "11bcb7cb-31be-5deb-ada3-7457ef97ec7e", "explanation",
     "екранoт го нема тонот на гласот", "Екранот го нема тонот на гласот"),
    ("question", "6d045577-32fd-5117-ba5e-bde5077c0299", "scenario_md",
     "се бара платa.", "се бара плата."),
    ("question", "cf0c27cb-cd06-5edb-8c16-818a44868bcd", "explanation",
     "спокojното известување", "спокојното известување"),
    ("question", "c182f240-9b25-512a-953a-0b1ecc349104", "prompt",
     "Koja е главната причина", "Која е главната причина"),
    ("option", "4a1f2aa7-a1ed-5f97-8cd1-ad0145670d7d", "label",
     "испратaат", "испратаат"),
    ("option", "46eca893-c442-54e2-b889-00af38d027aa", "label",
     "поминалo", "поминало"),
    ("option", "e61dcd96-db94-5d56-b483-78cef51d314d", "label",
     "надimeкот", "надимекот"),
    ("option", "386addac-ce68-59a7-9b70-7a9b1ee42d5b", "label",
     "Тajниот код", "Тајниот код"),
    ("option", "87f1e363-a47e-5738-9735-7cb3e8995d4d", "label",
     "и да му го објаснат reasonто на детето", "и да му ја објаснат причината на детето"),
    ("option", "c4207a2b-941b-5047-99c7-c4906a8a2561", "label",
     "да го smiri и да не му каже на никој", "да го утеши и да не му каже на никому"),
    ("lesson", "0cfffe3f-c404-5c3d-8b1c-ff9648608b2f", "body_md",
     "Ако нешто не се sqemeron", "Ако нешто не е во ред"),
    ("lesson", "5d044396-9941-5139-8263-8c575adadb02", "body_md",
     "да се оневозможи distancno", "да се оневозможи оддалечено"),
    ("lesson", "5d044396-9941-5139-8263-8c575adadb02", "body_md",
     "Ова се вика credential phishing", "Ова се вика фишинг со креденцијали"),
    ("lesson", "5d044396-9941-5139-8263-8c575adadb02", "body_md",
     "со фалшива phishing порака", "со фалшива фишинг порака"),
    ("lesson", "5d044396-9941-5139-8263-8c575adadb02", "body_md",
     "треба да се третира како phishing", "треба да се третира како фишинг"),
    ("lesson", "5d044396-9941-5139-8263-8c575adadb02", "objectives_md",
     "Да го препознае phishing пораката", "Да го препознае фишинг пораката"),
    ("lesson", "2b872d5-8823-5fcc-a042-00428de998a0", "body_md",
     "Кога понужениот Benefit", "Кога понудетата награда"),
    ("lesson", "36434493-db64-5099-9040-64f6bbe3626c", "body_md",
     "тоа се вика captive портал", "тоа се вика каптивен портал"),
    ("lesson", "761d657e-a7bd-5400-aef2-3ea8d71ac839", "body_md",
     "„Device encryption“", "„Шифрирање на уредот“"),
    ("lesson", "761d657e-a7bd-5400-aef2-3ea8d71ac839", "body_md",
     "Settings > Privacy & security > Device encryption",
     "Поставки > Приватност и безбедност > Шифрирање на уредот"),
    ("lesson", "761d657e-a7bd-5400-aef2-3ea8d71ac839", "body_md",
     "„Secure boot“", "„Безбедно стартување“"),
    ("lesson", "761d657e-a7bd-5400-aef2-3ea8d71ac839", "objectives_md",
     "Да ја заштитите pajisјата и батеријата кога сте надвор од неа",
     "Да ја заштитите уредот и батеријата кога сте надвор од него"),
    ("question", "37dc3fb9-49e1-56f0-aa6c-b04881783a7f", "scenario_md",
     "Во мислите мислите дека", "Мислите дека"),
    ("question", "b644b77f-c637-50dc-9372-c252038af0a7", "prompt",
     "нападувачот од phishing порака што го имитира пронајдувањето уред",
     "нападувачот од фишинг порака што го имитира пронајдувањето на уредот"),
    ("question", "149c3824-3105-5901-ab0a-154725ce6362", "explanation",
     "и една offsite копија", "и една копија надвор од просторијата"),
]

GLOBAL = [
    ("public.lesson_translations", ["title", "body_md", "objectives_md"]),
    ("public.module_translations", ["title", "intro_md"]),
    ("public.course_translations", ["title", "summary", "description_md"]),
    ("public.quiz_question_translations", ["prompt", "scenario_md", "explanation"]),
    ("public.quiz_option_translations", ["label"]),
]
GLOBAL_REPLACEMENTS = [
    ("### О summarised", "### Обобрување"),
    ("phishing", "фишинг"), ("Phishing", "Фишинг"),
    ("hotspot-от", "хотспотот"), ("hotspot", "хотспот"), ("Hotspot", "Хотспот"),
    ("backup", "бекап"), ("Backup", "Бекап"),
    ("WiFi", "Wi-Fi"), ("SMS", "СМС"),
]


def find_id(kind: str, column: str, old: str) -> list[str]:
    """Gjen ID-të e rreshtave ku ndodhet teksti (për id të pasaktë)."""
    table, id_col, columns = TABLES[kind]
    if column not in columns:
        return []
    where = " or ".join(f"{col} like {q('%' + old + '%')}" for col in columns)
    rows = sql(f"select {id_col} as rid from {table} where lang = 'mk' and ({where})")
    return [row["rid"] for row in rows]


def main() -> None:
    changed, skipped, failed = 0, 0, 0
    for kind, row_id, column, old, new in FIXES:
        table, id_col, _ = TABLES[kind]
        ids = [row_id]
        try:
            rows = sql(f"select {column} as v from {table} where {id_col} = {q(row_id)} "
                       f"and lang = 'mk'")
        except SystemExit:
            rows = []
        if not rows:
            ids = find_id(kind, column, old)
            if not ids:
                print(f"NUK U GJET [{kind} {column}] {old[:50]}")
                failed += 1
                continue
        for rid in ids:
            current = sql(f"select {column} as v from {table} where {id_col} = {q(rid)} "
                          f"and lang = 'mk'")
            if not current or not current[0].get("v"):
                skipped += 1
                continue
            if old not in current[0]["v"]:
                print(f"tashmë OK [{kind} {rid[:8]}] {old[:45]}")
                skipped += 1
                continue
            sql(f"update {table} set {column} = replace({column}, {q(old)}, {q(new)}) "
                f"where {id_col} = {q(rid)} and lang = 'mk'")
            after = sql(f"select {column} as v from {table} where {id_col} = {q(rid)} "
                        f"and lang = 'mk'")
            if after and new in after[0]["v"]:
                changed += 1
            else:
                print(f"PROBLEM [{kind} {rid[:8]}] {old[:45]}")
                failed += 1
    print(f"\nU ndryshuan: {changed} | tashmë OK: {skipped} | dështuan: {failed}")

    for table, columns in GLOBAL:
        for old, new in GLOBAL_REPLACEMENTS:
            sets = ", ".join(f"{col} = replace({col}, {q(old)}, {q(new)})" for col in columns)
            sql(f"update {table} set {sets} where lang = 'mk'")
    print("konsistencë terminologjike: aplikuar")


if __name__ == "__main__":
    main()
