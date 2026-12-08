"""Test: a rrikthen _db_lesson për slug-et kryesorë (me service key, si në app)."""
import sys
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
sys.path.insert(0, str(ROOT))

from app import create_app  # noqa: E402
from services import lessons as lesson_service  # noqa: E402
from services.supabase_client import get_service_client  # noqa: E402

SLUGS = ("cilet-eshte-interneti", "si-behet-nje-fjalekalim-i-forte", "si-njohet-phishing")

app = create_app()
with app.app_context():
    client = get_service_client()
    for slug in SLUGS:
        item = lesson_service.get_lesson(slug, "mk")
        print(f"{slug}: {'OK ' + str(item.get('title'))[:40] if item else 'None'}")
    # query i thjeshtë
    response = (
        client.table("lessons")
        .select("id, slug, module_id")
        .eq("slug", "cilet-eshte-interneti")
        .limit(1)
        .execute()
    )
    print("thjesht:", getattr(response, "data", None))
    # query me embed
    try:
        response = (
            client.table("lessons")
            .select(
                "id, slug, module_id, lesson_translations(lang, title),"
                " modules!inner(id, courses!inner(slug))"
            )
            .eq("slug", "cilet-eshte-interneti")
            .limit(1)
            .execute()
        )
        print("embed:", getattr(response, "data", None))
    except Exception as exc:
        print("embed ERR:", exc)
