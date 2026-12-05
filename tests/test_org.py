"""Testet e organizatave: ku çel pas hyrjes dhe si gjendet organizata."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from services.auth import dashboard_route  # noqa: E402
from services.org_service import _org_id_for_user  # noqa: E402


def test_dashboard_route_depends_on_role():
    assert dashboard_route("platform_admin") == "admin.dashboard"
    assert dashboard_route("org_admin") == "org.dashboard"
    assert dashboard_route("learner") == "learner.dashboard"
    assert dashboard_route("") == "learner.dashboard"


class _FakeClient:
    def __init__(self, row):
        self.row = row

    def table(self, name):
        client = self

        class _Query:
            def select(self, *a, **k):
                return self

            def eq(self, *a, **k):
                return self

            def limit(self, *a, **k):
                return self

            def execute(self):
                return type("R", (), {"data": client.row})()

        return _Query()


def test_org_id_is_read_from_profile_when_session_has_none():
    """Sesioni nuk mban organization_id → duhet lexuar nga profili."""
    client = _FakeClient([{"organization_id": "org-123"}])
    assert _org_id_for_user(client, {"id": "u1"}) == "org-123"
    assert _org_id_for_user(client, {"id": "u1", "organization_id": "org-9"}) == "org-9"
    assert _org_id_for_user(client, {}) is None


def test_org_id_is_none_when_profile_has_no_org():
    client = _FakeClient([{"organization_id": None}])
    assert _org_id_for_user(client, {"id": "u1"}) is None
