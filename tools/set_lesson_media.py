"""Regjistron median e leksioneve (histori/storyboard + poster) te tabela lesson_videos.

Pse: historia e leksionit (4 panele me narracion) është përmbajtje e ruajtur në DB,
jo në kod. Kur vijnë videot reale MP4, plotësohet vetëm kolona `url`.

    python tools/set_lesson_media.py
"""
from __future__ import annotations

import importlib
import os
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
os.chdir(ROOT)

from app import create_app  # noqa: E402
from config import Config  # noqa: E402
from services.supabase_client import get_service_client  # noqa: E402

LANGS = ("sq", "en", "mk")


def pick(value, lang):
    if isinstance(value, dict):
        return value.get(lang) or value.get("sq") or ""
    return value or ""


def main() -> int:
    app = create_app(Config)
    with app.app_context():
        client = get_service_client()
        if not client:
            print("pa databazë")
            return 1
        return _fill(client)


def _fill(client) -> int:
    courses_dir = ROOT / "services" / "courses"
    total = 0
    for folder in sorted(courses_dir.iterdir()):
        if not (folder / "course.py").exists():
            continue
        slug = folder.name
        meta = importlib.import_module(f"services.courses.{slug}.course").COURSE
        rows = client.table("courses").select("id").eq("slug", slug).limit(1).execute().data
        if not rows:
            print(f"  {slug}: kursi nuk është në DB (u anashkalua)")
            continue
        course_id = rows[0]["id"]

        for index, module in enumerate(meta.get("modules") or [], start=1):
            try:
                mod = importlib.import_module(f"services.courses.{slug}.{module['slug']}")
            except Exception:  # noqa: BLE001
                continue
            mod_rows = (
                client.table("modules").select("id")
                .eq("course_id", course_id).eq("sort_order", index).limit(1).execute().data
            )
            if not mod_rows:
                continue
            module_id = mod_rows[0]["id"]
            for lesson in getattr(mod, "LESSONS", []) or []:
                found = (
                    client.table("lessons").select("id")
                    .eq("module_id", module_id).eq("slug", lesson["slug"]).limit(1).execute().data
                )
                if not found:
                    print(f"  {slug}/{lesson['slug']}: leksioni nuk është në DB (u anashkalua)")
                    continue
                lesson_id = found[0]["id"]
                storyboard = lesson.get("storyboard") or {}
                for lang in LANGS:
                    panels = storyboard.get(lang) or storyboard.get("sq") or []
                    payload = {
                        "lesson_id": lesson_id,
                        "lang": lang,
                        "url": "",
                        "poster": lesson.get("illustration") or "",
                        "duration_s": None,
                        "title": pick(lesson.get("title"), lang),
                        "storyboard": list(panels),
                    }
                    try:
                        client.table("lesson_videos").upsert(
                            payload, on_conflict="lesson_id,lang"
                        ).execute()
                        total += 1
                    except Exception as exc:  # noqa: BLE001
                        print(f"  {slug}/{lesson['slug']}/{lang}: {str(exc)[:90]}")
    print(f"u regjistruan {total} rreshta lesson_videos")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
