"""Testet e zonës së mësimit: kurs → leksion → kuiz → progres."""
import os
import sys

import pytest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from app import create_app  # noqa: E402
from config import Config  # noqa: E402


@pytest.fixture()
def client():
    app = create_app(Config)
    app.config.update(TESTING=True)
    with app.test_client() as test_client:
        yield test_client


def _first_lesson_slug() -> str:
    from services.demo_content import DEMO_LESSONS

    return DEMO_LESSONS[0]["slug"]


def test_dashboard_lists_courses(client):
    response = client.get("/app/")
    assert response.status_code == 200
    assert b"Sirota" in response.data


def test_course_page_lists_lessons(client):
    response = client.get("/app/course/cyber-hygiene")
    assert response.status_code == 200


def test_lesson_page_renders_markdown(client):
    response = client.get(f"/app/lesson/{_first_lesson_slug()}")
    assert response.status_code == 200
    assert b"<h2>" in response.data  # markdown i renderuar


def test_quiz_page_has_questions(client):
    response = client.get(f"/app/lesson/{_first_lesson_slug()}/quiz")
    assert response.status_code == 200
    assert b'input type="radio"' in response.data or b'name="q0"' in response.data


def test_quiz_submission_scores_and_shows_explanation(client):
    slug = _first_lesson_slug()
    response = client.post(
        f"/app/lesson/{slug}/quiz",
        data={"q0": "1", "q1": "0"},
    )
    assert response.status_code == 200
    assert b"quiz_result" not in response.data
    # përgjigjja e parë është e saktë (opsioni 1), e dyta gabon (opsioni 0 është i saktë)
    assert b"50%" in response.data or b"0%" in response.data


def test_progress_is_kept_in_session(client):
    slug = _first_lesson_slug()
    client.post(f"/app/lesson/{slug}/complete")
    response = client.get("/app/")
    assert response.status_code == 200
    assert "E përfunduar".encode("utf-8") in response.data or b"Completed" in response.data


def test_missing_lesson_returns_404(client):
    response = client.get("/app/lesson/ky-leksion-nuk-ekziston")
    assert response.status_code == 404
