"""Shtesat e kuizit — pyetje të reja për leksionet e kursit cyber-hygiene.

Kursi originali ka 2–3 pyetje për leksion; standardi i platformës është 5
(1 single, 1 multi, 1 scenario, 1 true_false, +1 single). Pyetjet shtesë janë
të ndara në moduj: `services/courses/cyber-hygiene/extra-m<N>.py`.

Mësim: pyetjet shtesë BASHKOHEN në runtime (services/lessons.py) dhe nuk
shkruhen në DB → asnjë dublikatë, dhe skedari i madh demo_content.py nuk preket.
"""
from __future__ import annotations

import importlib
from typing import Optional

_PACKAGE = "services.courses.cyber-hygiene"
_MODULES = ("extra-m1", "extra-m2", "extra-m3", "extra-m4", "extra-m5")

_cache: dict = {}


def extra_questions(slug: str) -> list:
    """Pyetjet shtesë për një leksion (nuk përsëriten ekzistueshet)."""
    if not slug:
        return []
    if slug not in _cache:
        items: list = []
        for name in _MODULES:
            try:
                module = importlib.import_module(f"{_PACKAGE}.{name}")
            except Exception:  # noqa: BLE001  (moduli nuk ekziston ende)
                continue
            items.extend((getattr(module, "EXTRA", None) or {}).get(slug, []))
        _cache[slug] = items
    return _cache[slug]


def merge_quiz(slug: str, quiz: Optional[list]) -> list:
    """Bashkon kuizin ekzistues me pyetjet shtesë (në fund, pa ndryshuar indeksat)."""
    base = list(quiz or [])
    extras = extra_questions(slug)
    if not extras:
        return base
    known = {
        (item.get("prompt") or {}).get("sq") for item in base
    }
    for item in extras:
        prompt = (item.get("prompt") or {}).get("sq")
        if prompt and prompt in known:
            continue  # mos përsërite
        base.append(item)
    return base


def _pick(value, lang: str) -> str:
    if isinstance(value, dict):
        return value.get(lang) or value.get("sq") or ""
    return value or ""


def localized_extras(slug: str, lang: str = "sq") -> list:
    """Pyetjet shtesë të gatuara në gjuhën e kërkuar (formati i DB-së)."""
    out = []
    for item in extra_questions(slug):
        out.append(
            {
                "type": item.get("type", "single"),
                "points": item.get("points", 10),
                "prompt": _pick(item.get("prompt"), lang),
                "scenario_md": _pick(item.get("scenario_md"), lang),
                "options": [
                    {
                        "label": _pick(option.get("label"), lang),
                        "correct": bool(option.get("correct")),
                    }
                    for option in item.get("options") or []
                ],
                "explanation": _pick(item.get("explanation"), lang),
            }
        )
    return out
