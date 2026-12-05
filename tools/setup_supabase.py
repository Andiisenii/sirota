"""
setup_supabase.py - krijon projektin Supabase per Sirota dhe lidh aplikacionin.

Krijon projektin, pret qe te provizionohet, merr key-t (anon + service_role),
ekzekuton skedaret SQL (001 -> 004), shkruan .env lokal dhe i vendos env var-at ne Vercel.

Perdorimi (PAT nga https://supabase.com/dashboard/account/tokens):
    set SUPABASE_ACCESS_TOKEN=sbp_xxxx
    python tools/setup_supabase.py --name sirota --region eu-central-1

    # vetem raport (pa kServersho): liston orgat/projektet ekzistuese
    python tools/setup_supabase.py --list

    # vetem SQL-et (nese projekti ekziston tashmte):
    python tools/setup_supabase.py --ref <project-ref> --sql-only

Shenime:
  - PAT-i ruhet NE QENDERR, vetem ne .env (qe .gitignore e mbulon) dhe ne env var-et e Vercel-it.
  - db_passphrase gjenerohet rastesisht dhe ruhet ne .env (nevojitet per lidhje te drejte te DB).
"""
from __future__ import annotations

import argparse
import base64
import json
import os
import secrets
import string
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
MGMT = "https://api.supabase.com/v1"
DEFAULT_REGION = "eu-central-1"
SQL_FILES = ["db/001_schema.sql", "db/002_rls.sql", "db/003_seed.sql", "db/004_content_seed.sql"]


def _req(method: str, url: str, body=None, token: str = None, timeout: int = 60):
    data = None
    headers = {"Accept": "application/json"}
    if body is not None:
        data = json.dumps(body).encode("utf-8")
        headers["Content-Type"] = "application/json"
    if token:
        headers["Authorization"] = f"Bearer {token}"
    req = urllib.request.Request(url, data=data, headers=headers, method=method)
    try:
        with urllib.request.urlopen(req, timeout=timeout) as resp:
            raw = resp.read().decode("utf-8", errors="replace")
            try:
                return resp.status, json.loads(raw)
            except json.JSONDecodeError:
                return resp.status, raw
    except urllib.error.HTTPError as e:
        raw = e.read().decode("utf-8", errors="replace")
        try:
            return e.code, json.loads(raw)
        except json.JSONDecodeError:
            return e.code, raw
    except urllib.error.URLError as e:
        return 0, f"network error: {e.reason}"


def token() -> str:
    t = os.environ.get("SUPABASE_ACCESS_TOKEN", "").strip()
    if not t:
        t = _read_local_token()
    if not t:
        sys.exit(
            "Mungon SUPABASE_ACCESS_TOKEN.\n"
            "  1) https://supabase.com/dashboard/account/tokens -> Generate new token\n"
            "  2) $env:SUPABASE_ACCESS_TOKEN='sbp_...'   (ps)  ose  export (bash)"
        )
    return t


def _read_local_token() -> str:
    for p in (BASE_DIR / ".env", Path.home() / ".supabase" / "access-token"):
        if p.exists():
            txt = p.read_text(encoding="utf-8", errors="replace")
            for line in txt.splitlines():
                line = line.strip()
                if line.startswith("SUPABASE_ACCESS_TOKEN="):
                    return line.split("=", 1)[1].strip().strip('"').strip("'").lstrip("\ufeff")
            if p.name == "access-token":
                return txt.strip().lstrip("\ufeff")
    return ""


def passphrase() -> str:
    alphabet = string.ascii_letters + string.digits + "!@#$%^&*_-"
    return "".join(secrets.choice(alphabet) for _ in range(24))


def list_all(tok: str) -> dict:
    status, orgs = _req("GET", f"{MGMT}/organizations", token=tok)
    if status != 200:
        print(f"  (organizatat nuk u lexuan: {status} - PAT pa organizations_read; vazhdoj)")
        orgs = []
    status, projects = _req("GET", f"{MGMT}/projects", token=tok)
    if status not in (200,):
        sys.exit(f"Nuk u lexuan projektet: {status} {projects}")
    print(f"Orgat ({len(orgs)}):")
    for o in orgs:
        print(f"  - {o.get('name')}  id={o.get('id')}  slug={o.get('slug')}")
    print(f"Projektet ({len(projects)}):")
    for p in projects:
        print(
            f"  - {p.get('name'):22} ref={p.get('id'):20} "
            f"region={p.get('region'):14} status={p.get('status')}"
        )
    return {"orgs": orgs, "projects": projects}


def create_project(tok: str, name: str, region: str, org_slug: str) -> tuple:
    """Krijon projektin. Kthen (ref, db_pass).

    API aktuale: POST /v1/projects me db_pass + name + organization_slug + region + plan.
    """
    db_pass = passphrase()
    body = {
        "name": name,
        "organization_slug": org_slug,
        "db_pass": db_pass,
        "region": region,
        "plan": "free",
    }
    status, resp = _req("POST", f"{MGMT}/projects", body=body, token=tok, timeout=120)
    if status not in (200, 201):
        sys.exit(f"Projekti s'u krijua: {status} {json.dumps(resp)[:800]}")
    ref = resp.get("id")
    print(f"Krijova projektin '{name}' ref={ref} (region {region})")
    (BASE_DIR / ".tmp").mkdir(exist_ok=True)
    (BASE_DIR / ".tmp" / "db_passphrase.txt").write_text(db_pass, encoding="utf-8")
    return ref, db_pass


def wait_ready(tok: str, ref: str, timeout: int = 300) -> bool:
    end = time.time() + timeout
    while time.time() < end:
        status, resp = _req("GET", f"{MGMT}/projects/{ref}/health", token=tok, timeout=30)
        if status == 200:
            db = resp.get("database", {})
            if db.get("status") in ("ACTIVE_HEALTHY", "ACTIVE"):
                print(f"  DB gati ({db.get('status')})")
                return True
            print(f"  DB: {db.get('status')} ...")
        else:
            print(f"  health: {status}")
        time.sleep(10)
    return False


def api_keys(tok: str, ref: str) -> dict:
    """Merr anon (publishable) + service_role (secret).

    API aktuale: POST /v1/projects/{ref}/api-keys me {type: publishable|secret, name}
    Fallback: GET .../api-keys?reveal=true (listë emrat e vjetër anon/service_role).
    """
    keys = {}
    status, resp = _req("GET", f"{MGMT}/projects/{ref}/api-keys?reveal=true", token=tok, timeout=30)
    if status == 200 and isinstance(resp, list):
        for k in resp:
            name = (k.get("name") or "").lower()
            val = k.get("api_key") or k.get("key")
            if not val:
                continue
            if "anon" in name or "publishable" in name:
                keys.setdefault("anon", val)
            elif "service" in name or "secret" in name:
                keys.setdefault("service_role", val)
    if len(keys) < 2:
        for ktype, label in (("publishable", "anon"), ("secret", "service_role")):
            status, resp = _req(
                "POST",
                f"{MGMT}/projects/{ref}/api-keys",
                body={"type": ktype, "name": f"sirota_{label}"},
                token=tok,
                timeout=30,
            )
            if status in (200, 201) and isinstance(resp, dict) and resp.get("api_key"):
                keys[label] = resp["api_key"]
    return keys


def run_sql(ref: str, pat: str, files: list[str]) -> bool:
    """Kujdes: endpoint-i /database/query pranon PAT-in (management token), jo service_role key."""
    ok = True
    for f in files:
        path = BASE_DIR / f
        if not path.exists():
            print(f"  ! mungon {f}")
            ok = False
            continue
        sql = path.read_text(encoding="utf-8")
        status, resp = _req(
            "POST",
            f"{MGMT}/projects/{ref}/database/query",
            body={"query": sql},
            token=pat,
            timeout=180,
        )
        if status in (200, 201):
            print(f"  OK  {f}")
        else:
            ok = False
            msg = resp if isinstance(resp, str) else json.dumps(resp)[:400]
            print(f"  ERR {f}: {status} {msg}")
    return ok


def write_env(values: dict, db_pass: str = "") -> None:
    env_path = BASE_DIR / ".env"
    lines = [
        "# Sirota - konfigurimi lokal (te gjeneruar nga tools/setup_supabase.py)",
        f"FLASK_ENV=development",
        f"SECRET_KEY={secrets.token_urlsafe(32)}",
        "",
        "# Supabase",
        f"SUPABASE_URL={values['url']}",
        f"SUPABASE_ANON_KEY={values['anon']}",
        f"SUPABASE_SERVICE_KEY={values['service_role']}",
        "",
        "# Lidhje e drejte te Postgres (psql / supabase link)",
    ]
    if db_pass:
        lines.append(f"SUPABASE_DB_PASSWORD={db_pass}")
    lines += ["", "# Publikimi", "PUBLIC_BASE_URL=http://localhost:5000", ""]
    env_path.write_text("\n".join(lines), encoding="utf-8")
    print(f"  shkruaj {env_path}")


def vercel_env(pairs: list[tuple[str, str]], project: str = "sirota") -> None:
    import subprocess

    for k, v in pairs:
        r = subprocess.run(
            ["npx", "--yes", "vercel", "env", "add", k, "--force", "--project", project],
            input=v + "\n",
            capture_output=True,
            text=True,
            cwd=str(BASE_DIR),
        )
        ok = "Added" in (r.stdout + r.stderr) or "created" in (r.stdout + r.stderr).lower()
        print(f"  vercel env {k}: {'OK' if ok else 'PROBLEM'} ({r.stdout.strip()[:80]})")


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--list", action="store_true", help="vetem listo orgat/projektet")
    ap.add_argument("--name", default="sirota")
    ap.add_argument("--region", default=DEFAULT_REGION)
    ap.add_argument("--org-id", default="")
    ap.add_argument("--ref", default="", help="project-ref ekzistues (skips krijimin)")
    ap.add_argument("--sql-only", action="store_true")
    ap.add_argument("--no-vercel", action="store_true")
    args = ap.parse_args()

    tok = token()

    if args.list:
        list_all(tok)
        return 0

    orgs = list_all(tok)["orgs"]
    org_slug = ""
    if orgs:
        org = next((o for o in orgs if o.get("id") == args.org_id), orgs[0])
        org_slug = org.get("slug") or org.get("name")
    print(f"\nOrganizata: {org_slug or '(PAT pa organizations_read)'}\n")

    ref = args.ref
    db_pass = ""
    if not ref:
        if not org_slug:
            print("Nuk mund te krijohet projekt pa organization_slug (PAT pa organizations_read).")
            return 1
        try:
            ref, db_pass = create_project(tok, args.name, args.region, org_slug)
        except SystemExit as e:
            print(str(e))
            return 1
        print("  Po pres provizionimin e DB-së ...", end="", flush=True)
        if wait_ready(tok, ref):
            print(" OK")
        else:
            print(" TIMEOUT")
            return 1

    print("\nPo marr key-t...")
    keys = api_keys(tok, ref)
    if not keys.get("anon") or not keys.get("service_role"):
        print(f"Nuk u morën key-t: {keys}")
        return 1
    url = f"https://{ref}.supabase.co"
    print(f"  anon OK, service_role OK -> {url}")

    print("\nPo ekzekutoj skedaret SQL:")
    run_sql(ref, tok, SQL_FILES)

    values = {"url": url, "anon": keys["anon"], "service_role": keys["service_role"]}
    write_env(values, db_pass)

    if not args.no_vercel:
        print("\nPo i vendos env var-at ne Vercel (projekti 'sirota'):")
        vercel_env(
            [
                ("SUPABASE_URL", url),
                ("SUPABASE_ANON_KEY", keys["anon"]),
                ("SUPABASE_SERVICE_KEY", keys["service_role"]),
                ("PUBLIC_BASE_URL", "https://sirota.vercel.app"),
            ]
        )

    print("\nDone. Kontrollo me: python tools/check_supabase.py")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
