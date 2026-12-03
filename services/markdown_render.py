"""Renderimi i Markdown → HTML i pastër (pa HTML i hapur nga përdoruesi)."""
from __future__ import annotations

import re
from typing import Optional

try:
    from markdown_it import MarkdownIt
    _MD = MarkdownIt("commonmark", {"html": False, "linkify": True, "typographer": True})
    _MD.enable("table").enable("strikethrough")
except Exception:  # pragma: no cover - paketë e munguar
    _MD = None

_ALLOWED_TAGS = {
    "p", "br", "strong", "em", "s", "a", "ul", "ol", "li", "blockquote",
    "code", "pre", "h1", "h2", "h3", "h4", "h5", "h6", "hr", "table",
    "thead", "tbody", "tr", "th", "td", "img",
}
_ATTRS = {
    "a": {"href", "title", "target", "rel"},
    "img": {"src", "alt", "title"},
    "code": {"class"},
}


def _sanitize(html: str) -> str:
    """Heq çdo tag/atribut që nuk lejohet (mbron XSS nga përmbajtja)."""
    try:
        import bleach
    except ImportError:  # pragma: no cover - pa bleach, hiqen tagjet e rrezikshëm
        return re.sub(r"<(script|style)[^>]*>.*?</\1>", "", html, flags=re.S | re.I)

    def _allow(tag: str, attrs: dict) -> bool:
        if tag not in _ALLOWED_TAGS:
            return False
        allowed = _ATTRS.get(tag, set())
        for key in attrs:
            if key not in allowed:
                return False
        return True

    cleaned = bleach.clean(
        html,
        tags=_ALLOWED_TAGS,
        attributes=_allow,
        strip=True,
    )
    # lidhjet jashtë hapen në tab të ri dhe nuk i ndjekin referer-in
    cleaned = re.sub(
        r"<a\s+href=\"(https?://[^\"]+)\"(\s[^>]*)?>",
        r'<a href="\1" target="_blank" rel="noopener noreferrer">',
        cleaned,
    )
    return cleaned


def render_markdown(text: Optional[str]) -> str:
    """Markdown → HTML i sigurt. Teksti bosh → tekst bosh."""
    if not text:
        return ""
    if _MD is not None:
        html = _MD.render(text)
    else:  # fallback minimal
        escaped = (
            text.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
        )
        html = "<p>" + escaped.replace("\n\n", "</p><p>").replace("\n", "<br>") + "</p>"
    return _sanitize(html)
