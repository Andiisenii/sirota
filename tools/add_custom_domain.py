"""Shton domenin real (psh. sirota.mk) + www te projekti Vercel me certifikatë automatike.

Pse: 'www.sirota.vercel.app' NUK mund të përdoret — Vercel i rezervon subdominët e
apex-it *.vercel.app llogarisë që e zotëron apex-in, ndaj Chrome (HSTS preload)
e bllokon me "your connection is not private". Zgjidhja e vetme: domeni real.

    python tools/add_custom_domain.py sirota.mk

Pas kësaj:
  1) te regjistruari i domenit: A -> 76.76.21.21 (Vercel), CNAME www -> cname.vercel-dns.com
  2) certifikata lëshohet automatikisht nga Vercel (SSL Let's Encrypt)
  3) www -> redirect te apex (opsional, shih mesazhet pas ekzekutimit)
"""
from __future__ import annotations

import json
import os
import pathlib
import sys
import time
import urllib.error
import urllib.request

AUTH = pathlib.Path(os.environ.get("APPDATA", "")) / "com.vercel.cli" / "Data" / "auth.json"
PROJECT_ID = "prj_226Xw8ksN0s0xdZNmzXXmF4yjxdY"


def token() -> str:
    return json.loads(AUTH.read_text(encoding="utf-8")).get("token") or ""


def headers() -> dict:
    return {"Authorization": "Bearer " + token(), "Content-Type": "application/json"}


def call(method: str, url: str, payload=None):
    data = json.dumps(payload).encode() if payload is not None else None
    req = urllib.request.Request(url, data=data, headers=headers(), method=method)
    try:
        with urllib.request.urlopen(req, timeout=90) as resp:
            return resp.status, json.loads(resp.read().decode("utf-8") or "{}")
    except urllib.error.HTTPError as exc:
        body = exc.read().decode("utf-8", "replace")
        try:
            return exc.code, json.loads(body)
        except Exception:
            return exc.code, {"raw": body[:300]}
    except Exception as exc:  # noqa: BLE001
        return 0, {"err": str(exc)[:200]}


def main() -> int:
    domain = (sys.argv[1] if len(sys.argv) > 1 else "").strip().lower()
    if not domain:
        print("përdorim: python tools/add_custom_domain.py sirota.mk")
        return 1
    base = f"https://api.vercel.com/v9/projects/{PROJECT_ID}/domains"

    for name in (domain, f"www.{domain}"):
        status, res = call("POST", base, {"name": name})
        print(f"POST {name} -> {status}: {json.dumps(res, ensure_ascii=False)[:220]}")

    print("\nPO PRITAJ DNS-në + certifikatën (deri 5 min)...")
    for attempt in range(30):
        status, res = call("GET", base)
        info = {d.get("name"): d for d in (res.get("domains") or [])}
        line = []
        for name in (domain, f"www.{domain}"):
            d = info.get(name) or {}
            line.append(f"{name}: verified={d.get('verified')} misconfigured={d.get('misconfigured')}")
        print(f"  [{attempt}] " + " | ".join(line))
        if all((info.get(n) or {}).get("verified") for n in (domain, f"www.{domain}")):
            break
        time.sleep(10)

    print("\nNë regjistruarin e domenit vendos:")
    print(f"  A     {domain}      -> 76.76.21.21")
    print(f"  CNAME www.{domain} -> cname.vercel-dns.com")
    print("\nPastaj: redirect www -> apex (opsional):")
    print(f"  vercel domains add www.{domain}  # ose paneli: Settings > Domains > www > Redirect")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
