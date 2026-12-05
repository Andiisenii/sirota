"""Krijon (ose rikrijon) një llogari platform_admin në Supabase.

Përdorimi:
    python tools/create_admin.py --email admin@sirota.mk --name "Andi"

Çfarë bën:
  1. Krijon user-in në Supabase Auth (me email të konfirmuar) → admin API.
  2. Vendos rolin 'platform_admin' te profili (PostgREST + service key;
     triggeri profiles_guard e lejon vetëm platform_admin/service_role).
  3. Shkruan kredencialet në një skedar lokal (jo në repo, jo në chat).

Mësim: roli 'platform_admin' NUK mund të caktohet me SQL (triggeri
profiles_guard e ndalon), por PostgREST + service key e kalon.
"""
from __future__ import annotations

import argparse
import json
import secrets
import string
import sys
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def load_env() -> dict:
    values: dict[str, str] = {}
    path = ROOT / ".env"
    if not path.exists():
        return values
    for raw in path.read_text(encoding="utf-8", errors="replace").splitlines():
        line = raw.strip()
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        values[key.strip()] = value.strip().strip('"').strip("'")
    return values


def api(method: str, url: str, key: str, body: dict | None = None, extra: dict | None = None):
    data = json.dumps(body).encode("utf-8") if body is not None else None
    headers = {
        "apikey": key,
        "Authorization": f"Bearer {key}",
        "Content-Type": "application/json",
    }
    headers.update(extra or {})
    request = urllib.request.Request(url, method=method, data=data, headers=headers)
    try:
        with urllib.request.urlopen(request, timeout=60) as response:
            text = response.read().decode("utf-8", "replace")
            return response.status, (json.loads(text) if text.strip() else None)
    except urllib.error.HTTPError as exc:
        text = exc.read().decode("utf-8", "replace")
        return exc.code, text


def make_password(length: int = 18) -> str:
    alphabet = string.ascii_letters + string.digits + "!@#%^*_-+="
    return "".join(secrets.choice(alphabet) for _ in range(length))


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--email", required=True)
    parser.add_argument("--name", default="Administrator")
    parser.add_argument("--out", default=str(Path.home() / "Desktop" / "sirota-admin-kredencialet.txt"))
    parser.add_argument("--password", default="")
    args = parser.parse_args()

    env = load_env()
    url = (env.get("SUPABASE_URL") or "").rstrip("/")
    key = env.get("SUPABASE_SERVICE_KEY") or env.get("SUPABASE_ANON_KEY") or ""
    if not url or not key:
        print("Gabim: SUPABASE_URL/SUPABASE_SERVICE_KEY mungojnë në .env", file=sys.stderr)
        return 1

    email = args.email.strip().lower()
    password = args.password or make_password()

    # 1. ekziston tashmë?
    status, users = api(
        "GET", f"{url}/auth/v1/admin/users?page=1&per_page=200", key
    )
    user_id = ""
    if status == 200 and isinstance(users, list):
        for item in users:
            if (item.get("email") or "").lower() == email:
                user_id = item.get("id") or ""
                break

    if user_id:
        print(f"Përdoruesi ekziston tashmë: {email} ({user_id}) — po e përditësoj fjalëkalimin.")
        status, result = api(
            "PUT",
            f"{url}/auth/v1/admin/users/{user_id}",
            key,
            {"password": password, "email_confirm": True},
        )
        if status not in (200, 204):
            print("Gabim: s'u përditësua fjalëkalimi:", result, file=sys.stderr)
            return 1
    else:
        status, result = api(
            "POST",
            f"{url}/auth/v1/admin/users",
            key,
            {
                "email": email,
                "password": password,
                "email_confirm": True,
                "user_metadata": {"full_name": args.name},
            },
        )
        if status not in (200, 201):
            print("Gabim: s'u krijua përdoruesi:", result, file=sys.stderr)
            return 1
        user_id = (result or {}).get("id") or ""
        print(f"Përdoruesi u krijua: {email} ({user_id})")

    # 2. profili me rolin platform_admin
    status, result = api(
        "PATCH",
        f"{url}/rest/v1/profiles?id=eq.{user_id}",
        key,
        {"role": "platform_admin", "email": email, "full_name": args.name},
        {"Prefer": "return=representation"},
    )
    if status not in (200, 204):
        print("Gabim (patch):", result, file=sys.stderr)
    # PATCH mbi rresht që s'ekziston kthen 204 pa asgjë → kontrollo dhe futë (upsert).
    status, rows = api(
        "GET", f"{url}/rest/v1/profiles?id=eq.{user_id}&select=id,role", key
    )
    profile_exists = bool(status == 200 and isinstance(rows, list) and rows)
    if not profile_exists:
        status, result = api(
            "POST",
            f"{url}/rest/v1/profiles",
            key,
            {
                "id": user_id,
                "email": email,
                "full_name": args.name,
                "role": "platform_admin",
                "locale": "sq",
            },
            {"Prefer": "resolution=merge-duplicates,return=representation"},
        )
        if status not in (200, 201):
            print("Gabim (insert):", result, file=sys.stderr)
            return 1

    # 3. verifikim
    status, rows = api("GET", f"{url}/rest/v1/profiles?id=eq.{user_id}&select=id,email,role", key)
    role = ""
    if status == 200 and isinstance(rows, list) and rows:
        role = rows[0].get("role") or ""
    print(f"Roli në DB: {role}")

    out_path = Path(args.out)
    out_path.parent.mkdir(parents=True, exist_ok=True)
    out_path.write_text(
        "\n".join(
            [
                "SIROTA — kredencialet e panelit admin",
                "",
                f"Email:    {email}",
                f"Fjalëkalimi: {password}",
                f"Roli:     {role}",
                f"URL:      https://sirota.vercel.app/admin",
                "",
                "Ndrysho fjalëkalimin pas hyrjes (Supabase Dashboard → Authentication → Users).",
                "Ky skedar nuk është në repo — mbaje private.",
            ]
        ),
        encoding="utf-8",
    )
    print(f"Kredencialet u ruajtën: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
