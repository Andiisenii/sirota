"""Testet e zonës së mësimit: kurs → leksion → kuiz → progres → certifikatë."""
import os
import sys

import pytest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app import create_app  # noqa: E402
from config import Config  # noqa: E402

COURSE = "cyber-hygiene"
APP = create_app(Config)
APP.config.update(TESTING=True)


@pytest.fixture()
def client():
    with APP.test_client() as test_client:
        yield test_client


def _lessons() -> list:
    from services.lessons import get_course_lessons

    with APP.app_context():
        return get_course_lessons(COURSE, "sq")


def _lesson(slug: str) -> dict:
    from services.lessons import get_lesson

    with APP.app_context():
        return get_lesson(slug, "sq")


def _first_lesson_slug() -> str:
    items = _lessons()
    assert items, "nuk ka leksione demo"
    return items[0]["slug"]


def test_dashboard_lists_courses(client):
    response = client.get("/app/")
    assert response.status_code == 200


def test_course_page_lists_lessons(client):
    response = client.get(f"/app/course/{COURSE}")
    assert response.status_code == 200
    assert response.data.count(b'class="lesson-row"') >= 1


def test_lesson_page_renders_markdown(client):
    response = client.get(f"/app/lesson/{_first_lesson_slug()}")
    assert response.status_code == 200
    assert b"<h2>" in response.data  # markdown i renderuar


def test_quiz_page_has_questions(client):
    response = client.get(f"/app/lesson/{_first_lesson_slug()}/quiz")
    assert response.status_code == 200
    assert b'name="q0"' in response.data


def _identity_orders(questions: list) -> dict:
    """Renditja identike (pa përzierje) për payload-in e testeve.

    Kuizi përzien gjithmonë pyetjet dhe opsionet dhe dërgon renditjen me
    formën (q_order/o_order). Për testet e vlerësimit përdorim renditjen
    identike, që payload-i të përputhet me pyetjet e leksionit.
    """
    q_order = ",".join(str(i) for i in range(len(questions)))
    o_order = ";".join(
        ",".join(str(i) for i in range(len(q.get("options") or []))) for q in questions
    )
    return {"q_order": q_order, "o_order": o_order}


def test_quiz_with_all_correct_answers_scores_100(client):
    slug = _first_lesson_slug()
    lesson = _lesson(slug)
    questions = lesson["quiz"]
    payload = {}
    for index, question in enumerate(questions):
        correct = [str(i) for i, option in enumerate(question["options"]) if option["correct"]]
        payload[f"q{index}"] = correct
    payload.update(_identity_orders(questions))
    response = client.post(f"/app/lesson/{slug}/quiz", data=payload)
    assert response.status_code == 200
    assert b"100%" in response.data


def test_quiz_with_wrong_answers_shows_explanation(client):
    slug = _first_lesson_slug()
    lesson = _lesson(slug)
    questions = lesson["quiz"]
    payload = {}
    for index, question in enumerate(questions):
        wrong = [
            str(i) for i, option in enumerate(question["options"]) if not option["correct"]
        ]
        payload[f"q{index}"] = wrong or ["0"]
    payload.update(_identity_orders(questions))
    response = client.post(f"/app/lesson/{slug}/quiz", data=payload)
    assert response.status_code == 200
    assert b"0%" in response.data


def test_progress_is_kept_and_course_completes(client):
    items = _lessons()
    for item in items:
        client.post(f"/app/lesson/{item['slug']}/complete")
    response = client.get("/app/")
    assert response.status_code == 200
    assert "E përfunduar".encode("utf-8") in response.data


def test_certificate_is_issued_after_completion(client):
    items = _lessons()
    for item in items:
        client.post(f"/app/lesson/{item['slug']}/complete")
    listing = client.get("/app/certificates")
    assert listing.status_code == 200
    assert b"SIROTA-" in listing.data  # kodi i certifikatës

    pdf = client.get(f"/app/certificate/{COURSE}.pdf")
    assert pdf.status_code == 200
    assert pdf.data.startswith(b"%PDF")
    # Mësim: fonti i PDF-së duhet të jetë në repo (DejaVuSans), jo Helvetica —
    # përndryshe shkronjat sq/mk dalin si katrorë të zinj (tofu) në Linux.
    assert b"DejaVuSans" in pdf.data, "fonti i PDF-së nuk është DejaVuSans nga repo"


def test_missing_lesson_returns_404(client):
    response = client.get("/app/lesson/ky-leksion-nuk-ekziston")
    assert response.status_code == 404


def test_demo_certificate_can_be_verified_publicly(client):
    """Pa databazë, certifikata demo verifikohet me slug-un e nënshkruar (HMAC)."""
    import re

    items = _lessons()
    for item in items:
        client.post(f"/app/lesson/{item['slug']}/complete")
    listing = client.get("/app/certificates")
    assert listing.status_code == 200
    slug = re.search(r"/verify/([A-Za-z0-9_\-\.]+)", listing.get_data(as_text=True))
    assert slug, "faqja e certifikatave duhet të ketë lidhje /verify/<slug>"
    response = client.get(f"/verify/{slug.group(1)}")
    assert response.status_code == 200
    body = response.get_data(as_text=True)
    assert "not_found" not in body, "certifikata demo duhet të verifikohet"
    assert "Higjiena kibernetike" in body or "Cyber Hygiene" in body


def test_certificate_pdf_requires_issued_certificate(client):
    response = client.get("/app/certificate/cyber-hygiene.pdf")
    assert response.status_code == 404


def test_quiz_form_uses_one_name_per_question(client):
    """Çdo pyetje ka emrin e vet (loop i brendshëm nuk duhet të hijeksojë të jashtin)."""
    import re

    slug = _first_lesson_slug()
    lesson = _lesson(slug)
    response = client.get(f"/app/lesson/{slug}/quiz")
    assert response.status_code == 200
    names = re.findall(r'name="(q\d+)"', response.get_data(as_text=True))
    assert len(set(names)) == len(lesson["quiz"]), "emrat e input-eve duhet të jenë unikë për pyetje"
    assert names == sorted(names, key=lambda n: int(n[1:]))  # renditje e qëndrueshme


def test_multi_choice_question_accepts_several_answers(client):
    """Pyetjet 'multi' duhet të pranohen me disa përgjigje të sakta."""
    from services.lessons import get_course_lessons, get_lesson

    slug = None
    with APP.app_context():
        for item in get_course_lessons(COURSE, "sq"):
            for question in item.get("quiz", []):
                if question.get("type") == "multi":
                    slug = item["slug"]
                    break
            if slug:
                break
    assert slug, "ka duhur të ketë pyetje 'multi' në përmbajtjen demo"
    with APP.app_context():
        lesson = get_lesson(slug, "sq")
    payload = {}
    for index, question in enumerate(lesson["quiz"]):
        correct = [str(i) for i, o in enumerate(question["options"]) if o["correct"]]
        payload[f"q{index}"] = correct
    payload.update(_identity_orders(lesson["quiz"]))
    response = client.post(f"/app/lesson/{slug}/quiz", data=payload)
    assert response.status_code == 200
    assert b"100%" in response.data


def test_progress_survives_between_requests(client):
    """Progresi duhet të mbahet pas një kërkese (cookie e sesionit)."""
    slug = _first_lesson_slug()
    client.post(f"/app/lesson/{slug}/complete")
    response = client.get(f"/app/lesson/{slug}")
    assert response.status_code == 200
    assert "E përfunduar".encode("utf-8") in response.data


def test_lesson_links_back_to_its_course(client):
    """Breadcrumb-u i leksionit duhet të çojë te kursi (jo te slug-u i modulit)."""
    import re

    slug = _first_lesson_slug()
    response = client.get(f"/app/lesson/{slug}")
    assert response.status_code == 200
    links = re.findall(r'href="(/app/course/[^"]+)"', response.get_data(as_text=True))
    assert links, "leksioni duhet të ketë lidhje te kursi"
    for link in links:
        assert client.get(link).status_code == 200, f"lidhja {link} është e thyer"


def test_quiz_questions_and_options_are_shuffled(client):
    """Pyetjet dhe opsionet duhet të përzihen çdo herë (jo në të njëjtin vend)."""
    import re

    slug = _first_lesson_slug()
    question_orders = set()
    option_orders = set()
    for _ in range(5):
        body = client.get(f"/app/lesson/{slug}/quiz").get_data(as_text=True)
        q_match = re.search(r'name="q_order" value="([^"]*)"', body)
        o_match = re.search(r'name="o_order" value="([^"]*)"', body)
        assert q_match and o_match, "kuizi duhet të dërgojë renditjen e përzier"
        question_orders.add(q_match.group(1))
        option_orders.add(o_match.group(1))
    assert len(question_orders) > 1, "pyetjet nuk u përzien (q_order njëjtë gjithmonë)"
    assert len(option_orders) > 1, "opsionet nuk u përzien"


def test_quiz_result_does_not_reveal_which_answer_is_correct(client):
    """Rezultati tregon vetëm nëse u gabua — jo cilat janë përgjigjet e sakta."""
    slug = _first_lesson_slug()
    lesson = _lesson(slug)
    questions = lesson["quiz"]
    payload = {}
    for index, question in enumerate(questions):
        wrong = [
            str(i) for i, option in enumerate(question["options"]) if not option["correct"]
        ]
        payload[f"q{index}"] = wrong or ["0"]
    payload.update(_identity_orders(questions))
    response = client.post(f"/app/lesson/{slug}/quiz", data=payload)
    body = response.get_data(as_text=True)
    assert "Përgjigjet e sakta" not in body, "rezultati tregon cilat janë përgjigjet e sakta"
    assert "E saktë \u2014 e zgjedhur" not in body
    assert "E saktë \u2014 nuk e zgjodhe" not in body
    assert "Jo saktë" in body, "rezultati duhet të tregojë nëse përgjigjja ishte gabuar"
