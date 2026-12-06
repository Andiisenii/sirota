"""Krijon services/courses/<slug>/exam.py (eksami i kursit) nga listat EXAM të moduleve.

Pse: validatori (tools/validate_courses.py) kërkon një skedar exam.py për kursin
me ≥20 pyetje. DB-ja e merr provimin nga listat EXAM të moduleve (gen_course_seeds.py),
ndaj ky skedar është i njëjtë material, i vendosur në një vend.

    python tools/make_course_exam.py            # gjitha kurset
"""
from __future__ import annotations

import importlib
import pathlib
import pprint
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))


def build(course_slug: str) -> int:
    folder = ROOT / "services" / "courses" / course_slug
    meta = importlib.import_module(f"services.courses.{course_slug}.course").COURSE
    exam: list = []
    for module in meta.get("modules") or []:
        try:
            mod = importlib.import_module(f"services.courses.{course_slug}.{module['slug']}")
        except Exception as exc:  # noqa: BLE001
            print(f"  {course_slug}/{module['slug']}: NUK importohet ({exc})")
            continue
        exam.extend(getattr(mod, "EXAM", []) or [])
    if not exam:
        print(f"  {course_slug}: pa pyetje exami — u anashkalua")
        return 0
    body = pprint.pformat(exam, width=96, sort_dicts=False, compact=False)
    text = (
        f'"""Eksami i kursit \u2014 i gjeneruar nga tools/make_course_exam.py.\n\n'
        f"Përmbledhje e listave EXAM t\u00eb moduleve ({len(exam)} pyetje).\n"
        f'Mos e edito me dorë.\n"""\n\nEXAM = '
        + body
        + "\n"
    )
    target = folder / "exam.py"
    target.write_text(text, encoding="utf-8")
    print(f"  {course_slug}: shkrova exam.py me {len(exam)} pyetje")
    return len(exam)


def main() -> int:
    courses_dir = ROOT / "services" / "courses"
    for folder in sorted(courses_dir.iterdir()):
        if not folder.is_dir() or not (folder / "course.py").exists():
            continue
        build(folder.name)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
