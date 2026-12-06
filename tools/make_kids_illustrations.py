"""Gjeneron ilustrimet SVG për kurset e fëmijëve (stil i sheshtë, i dashur).

Ndalohet tekst brenda SVG-së (teksti shqirohet në faqe) → vetëm forma.
Skedaret: static/media/kids/<segment>/<lesson-slug>.svg
"""
from __future__ import annotations

import pathlib

ROOT = pathlib.Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
OUT = ROOT / "static" / "media" / "kids"

# paletë (e njëjta si faqet: teal #2F8C7D, ink #1A2A31, cream #F6FAF8 …)
TEAL = "#2F8C7D"
TEAL_D = "#1F6B60"
INK = "#1A2A31"
MUTED = "#6B7E88"
CREAM = "#F6FAF8"
YELLOW = "#F4B942"
CORAL = "#E2725B"
SKY = "#7FB3D5"
PLUM = "#8C6BB1"
GREEN = "#6BBF8A"
PAPER = "#FFFFFF"


STYLE = """  <style>
    .anim-bob { animation: bob 3.2s ease-in-out infinite; transform-box: fill-box; transform-origin: center; }
    .anim-spin { animation: spin 14s linear infinite; transform-box: fill-box; transform-origin: center; }
    .anim-pulse { animation: pulse 2.6s ease-in-out infinite; transform-box: fill-box; transform-origin: center; }
    .anim-arm { animation: wave 2.4s ease-in-out infinite; transform-box: fill-box; transform-origin: 0% 50%; }
    .anim-twinkle { animation: twinkle 2.2s ease-in-out infinite; transform-box: fill-box; transform-origin: center; }
    .anim-glow { animation: glow 3.6s ease-in-out infinite; }
    @keyframes bob { 0%,100% { transform: translateY(0); } 50% { transform: translateY(-7px); } }
    @keyframes spin { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }
    @keyframes pulse { 0%,100% { opacity: .5; transform: scale(1); } 50% { opacity: 1; transform: scale(1.04); } }
    @keyframes wave { 0%,100% { transform: rotate(-10deg); } 50% { transform: rotate(16deg); } }
    @keyframes twinkle { 0%,100% { opacity: .55; transform: scale(.9) rotate(0deg); } 50% { opacity: 1; transform: scale(1.1) rotate(12deg); } }
    @keyframes glow { 0%,100% { opacity: .95; } 50% { opacity: .7; } }
    @media (prefers-reduced-motion: reduce) {
      .anim-bob, .anim-spin, .anim-pulse, .anim-arm, .anim-twinkle, .anim-glow { animation: none; }
    }
  </style>
"""


def head(bg=CREAM):
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" '
        f'role="img" aria-label="Ilustrim mësimi">\n'
        f'  <rect width="800" height="450" fill="{bg}"/>\n'
        + STYLE
    )


def kid(x, y, scale=1.0, color=YELLOW, shirt=TEAL, flip=False):
    """Një fëmijë me stil i sheshtë (kokë, trup, krahë, këmbë)."""
    s = f' transform="translate({x},{y}) scale({-scale if flip else scale},{scale})"'
    return (
        f'  <g class="anim-bob"><g{s}>\n'
        f'    <rect x="-26" y="46" width="20" height="46" rx="9" fill="{INK}"/>\n'
        f'    <rect x="6" y="46" width="20" height="46" rx="9" fill="{INK}"/>\n'
        f'    <rect x="-34" y="-6" width="68" height="58" rx="20" fill="{shirt}"/>\n'
        f'    <rect class="anim-arm" x="-44" y="4" width="14" height="40" rx="7" fill="{color}"/>\n'
        f'    <rect x="30" y="4" width="14" height="40" rx="7" fill="{color}"/>\n'
        f'    <circle cx="0" cy="-34" r="30" fill="{color}"/>\n'
        f'    <path d="M-30 -40 q30 -26 60 0 q-30 -12 -60 0Z" fill="{INK}"/>\n'
        f'    <circle cx="-10" cy="-34" r="3.6" fill="{INK}"/>\n'
        f'    <circle cx="10" cy="-34" r="3.6" fill="{INK}"/>\n'
        f'    <path d="M-9 -22 q9 8 18 0" stroke="{INK}" stroke-width="3" fill="none" stroke-linecap="round"/>\n'
        f'  </g></g>\n'
    )


def device(x, y, w=90, h=60, color=INK, screen=SKY, label=""):
    return (
        f'  <g>\n'
        f'    <rect x="{x}" y="{y}" width="{w}" height="{h}" rx="8" fill="{color}"/>\n'
        f'    <rect class="anim-glow" x="{x + 6}" y="{y + 6}" width="{w - 12}" height="{h - 12}" rx="5" fill="{screen}"/>\n'
        f'    <rect x="{x + w // 3}" y="{y + h}" width="{w // 3}" height="8" rx="4" fill="{MUTED}"/>\n'
        f'  </g>\n'
    )


def bubble(x, y, w, h, fill=PAPER, stroke=TEAL, lines=3):
    out = (f'  <rect x="{x}" y="{y}" width="{w}" height="{h}" rx="14" fill="{fill}" stroke="{stroke}" stroke-width="3"/>\n')
    for i in range(lines):
        out += (f'  <rect x="{x + 14}" y="{y + 16 + i * 16}" width="{int(w * (0.72 - 0.12 * i))}" height="7" '
                f'rx="3.5" fill="{stroke}" opacity="0.35"/>\n')
    return out


def cloud(x, y, s=1.0, fill=PAPER, stroke=TEAL):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <ellipse cx="0" cy="0" rx="62" ry="42" fill="{fill}" stroke="{stroke}" stroke-width="3"/>\n'
        f'    <ellipse cx="-42" cy="14" rx="30" ry="24" fill="{fill}" stroke="{stroke}" stroke-width="3"/>\n'
        f'    <ellipse cx="42" cy="14" rx="30" ry="24" fill="{fill}" stroke="{stroke}" stroke-width="3"/>\n'
        f'  </g>\n'
    )


def lock(x, y, s=1.0, color=TEAL):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <path d="M-26 -4 v-14 a26 26 0 0 1 52 0 v14" fill="none" stroke="{MUTED}" stroke-width="8" stroke-linecap="round"/>\n'
        f'    <rect x="-38" y="-6" width="76" height="60" rx="12" fill="{color}"/>\n'
        f'    <circle cx="0" cy="20" r="8" fill="{PAPER}"/>\n'
        f'    <rect x="-4" y="24" width="8" height="16" rx="4" fill="{PAPER}"/>\n'
        f'  </g>\n'
    )


def shield(x, y, s=1.0, color=TEAL):
    return (
        f'  <g class="anim-bob"><path d="M0 -60 L46 -42 V2 q0 44 -46 62 q-46 -18 -46 -62 V-42 Z" '
        f'transform="translate({x},{y}) scale({s})" fill="{color}"/>\n'
        f'  <path d="M-16 0 l12 14 l24 -28" transform="translate({x},{y}) scale({s})" '
        f'fill="none" stroke="{PAPER}" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>\n'
    )


def check_circle(x, y, s=1.0, color=GREEN):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <circle r="28" fill="{color}"/>\n'
        f'    <path d="M-12 0 l9 10 l17 -20" fill="none" stroke="{PAPER}" stroke-width="6" '
        f'stroke-linecap="round" stroke-linejoin="round"/>\n'
        f'  </g>\n'
    )


def cross_circle(x, y, s=1.0, color=CORAL):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <circle r="28" fill="{color}"/>\n'
        f'    <path d="M-11 -11 l22 22 M11 -11 l-22 22" fill="none" stroke="{PAPER}" stroke-width="6" '
        f'stroke-linecap="round"/>\n'
        f'  </g>\n'
    )


def question(x, y, s=1.0, color=PLUM):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <circle r="30" fill="{color}"/>\n'
        f'    <path d="M-11 -8 a11 11 0 1 1 11 11 v6" fill="none" stroke="{PAPER}" stroke-width="6" '
        f'stroke-linecap="round"/>\n'
        f'    <circle cx="0" cy="19" r="4" fill="{PAPER}"/>\n'
        f'  </g>\n'
    )


def star(x, y, s=1.0, color=YELLOW):
    pts = "0,-26 8,-9 26,-8 12,4 17,23 0,12 -17,23 -12,4 -26,-8 -8,-9"
    return f'  <g class="anim-twinkle"><polygon points="{pts}" transform="translate({x},{y}) scale({s})" fill="{color}"/></g>\n'


def globe(x, y, s=1.0):
    return (
        f'  <g class="anim-spin"><g transform="translate({x},{y}) scale({s})">\n'
        f'    <circle r="56" fill="{SKY}" stroke="{TEAL_D}" stroke-width="4"/>\n'
        f'    <ellipse rx="24" ry="56" fill="none" stroke="{TEAL_D}" stroke-width="3"/>\n'
        f'    <path d="M-56 0 h112 M-48 -26 h96 M-48 26 h96" stroke="{TEAL_D}" stroke-width="3" fill="none"/>\n'
        f'  </g></g>\n'
    )


def waves(x, y, s=1.0, color=TEAL):
    out = ""
    for i in range(3):
        out += (f'  <path class="anim-pulse" style="animation-delay:{i * 0.4}s" d="M{-60 + i * 6} {i * 18} q30 -18 60 0 q30 18 60 0" transform="translate({x},{y}) scale({s})" '
                f'fill="none" stroke="{color}" stroke-width="4" stroke-linecap="round" opacity="{0.9 - i * 0.2}"/>\n')
    return out


def envelope(x, y, s=1.0, color=YELLOW):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <rect x="-46" y="-32" width="92" height="64" rx="8" fill="{color}" stroke="{INK}" stroke-width="3"/>\n'
        f'    <path d="M-46 -32 L0 8 L46 -32" fill="none" stroke="{INK}" stroke-width="3" stroke-linejoin="round"/>\n'
        f'  </g>\n'
    )


def fishhook(x, y, s=1.0, color=CORAL):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <path d="M0 -34 v42 a20 20 0 1 0 20 20" fill="none" stroke="{color}" stroke-width="6" stroke-linecap="round"/>\n'
        f'    <circle cx="20" cy="30" r="7" fill="{color}"/>\n'
        f'  </g>\n'
    )


def folder(x, y, s=1.0, color=YELLOW):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <path d="M-48 -26 h34 l10 12 h52 a8 8 0 0 1 8 8 v34 a8 8 0 0 1 -8 8 h-88 a8 8 0 0 1 -8 -8 '
        f'v-46 a8 8 0 0 1 8 -8Z" fill="{color}" stroke="{INK}" stroke-width="3" stroke-linejoin="round"/>\n'
        f'  </g>\n'
    )


def hand(x, y, s=1.0, color=YELLOW):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <path d="M-18 40 v-46 a8 8 0 0 1 16 0 v-14 a8 8 0 0 1 16 0 v-6 a8 8 0 0 1 16 0 v50 '
        f'a20 20 0 0 1 -20 20 h-18 a12 12 0 0 1 -10 -4Z" fill="{color}" stroke="{INK}" stroke-width="3" '
        f'stroke-linejoin="round"/>\n'
        f'  </g>\n'
    )


def clock(x, y, s=1.0, color=TEAL):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <circle r="40" fill="{PAPER}" stroke="{color}" stroke-width="5"/>\n'
        f'    <path d="M0 -22 v24 l16 10" fill="none" stroke="{INK}" stroke-width="5" stroke-linecap="round"/>\n'
        f'  </g>\n'
    )


def wifi(x, y, s=1.0, color=TEAL):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <circle r="7" fill="{color}"/>\n'
        f'    <path d="M-26 -6 a38 38 0 0 1 52 0" fill="none" stroke="{color}" stroke-width="5" stroke-linecap="round"/>\n'
        f'    <path d="M-44 -24 a62 62 0 0 1 88 0" fill="none" stroke="{color}" stroke-width="5" stroke-linecap="round" opacity="0.7"/>\n'
        f'    <path d="M-62 -42 a88 88 0 0 1 124 0" fill="none" stroke="{color}" stroke-width="5" stroke-linecap="round" opacity="0.45"/>\n'
        f'  </g>\n'
    )


def mask(x, y, s=1.0, color=CORAL):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <path d="M-40 -12 q40 -22 80 0 q-6 30 -40 30 q-34 0 -40 -30Z" fill="{color}" opacity="0.9"/>\n'
        f'    <circle cx="-16" cy="0" r="5" fill="{PAPER}"/>\n'
        f'    <circle cx="16" cy="0" r="5" fill="{PAPER}"/>\n'
        f'    <path d="M-14 16 q14 8 28 0" fill="none" stroke="{PAPER}" stroke-width="4" stroke-linecap="round"/>\n'
        f'  </g>\n'
    )


def footprints(x, y, s=1.0, color=MUTED):
    out = ""
    for i, (dx, dy) in enumerate(((-16, 0), (10, 26), (-8, 52), (18, 78))):
        out += (f'  <ellipse cx="{x + dx}" cy="{y + dy}" rx="11" ry="17" transform="rotate({-20 + i * 12} {x + dx} {y + dy})" '
                f'fill="{color}" opacity="0.55"/>\n')
    return out


def id_card(x, y, s=1.0):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <rect x="-64" y="-40" width="128" height="80" rx="10" fill="{PAPER}" stroke="{INK}" stroke-width="3"/>\n'
        f'    <circle cx="-34" cy="-6" r="18" fill="{SKY}"/>\n'
        f'    <path d="M-52 28 q18 -18 36 0Z" fill="{SKY}"/>\n'
        f'    <rect x="-6" y="-18" width="52" height="8" rx="4" fill="{MUTED}" opacity="0.5"/>\n'
        f'    <rect x="-6" y="-2" width="40" height="8" rx="4" fill="{MUTED}" opacity="0.5"/>\n'
        f'    <rect x="-6" y="14" width="46" height="8" rx="4" fill="{CORAL}" opacity="0.55"/>\n'
        f'  </g>\n'
    )


def megaphone(x, y, s=1.0, color=TEAL):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <path d="M-30 -18 L30 -34 v68 L-30 14Z" fill="{color}" stroke="{INK}" stroke-width="3" stroke-linejoin="round"/>\n'
        f'    <rect x="-44" y="-14" width="18" height="28" rx="6" fill="{MUTED}"/>\n'
        f'    <path d="M40 -20 q14 20 0 40" fill="none" stroke="{color}" stroke-width="4" stroke-linecap="round"/>\n'
        f'    <path d="M52 -30 q22 30 0 60" fill="none" stroke="{color}" stroke-width="4" stroke-linecap="round" opacity="0.6"/>\n'
        f'  </g>\n'
    )


def plant(x, y, s=1.0):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <path d="M0 30 q-4 -34 -26 -46 q26 -2 30 40Z" fill="{GREEN}"/>\n'
        f'    <path d="M2 30 q6 -36 30 -44 q-28 0 -34 40Z" fill="{GREEN}" opacity="0.8"/>\n'
        f'    <path d="M-24 30 h48 l-6 30 h-36Z" fill="{CORAL}"/>\n'
        f'  </g>\n'
    )


SCENES = {
    # --- 6–10
    "cilet-eshte-interneti": lambda: head() + cloud(400, 130, 1.25) + globe(400, 150, 0.62) + waves(400, 330, 1.1) +
        kid(150, 250, 1.15) + device(210, 300, 80, 54) + device(560, 300, 80, 54) + star(690, 90, 0.7) +
        '  </svg>\n',
    "fjalekalimi-im-sekret": lambda: head() + kid(200, 250, 1.2) + lock(430, 240, 1.15) + shield(640, 220, 0.85) +
        bubble(300, 330, 230, 70, lines=2) + '  </svg>\n',
    "kush-eshte-miku-im": lambda: head() + kid(190, 250, 1.15) + kid(610, 250, 1.15, color=SKY, shirt=CORAL, flip=True) +
        bubble(300, 120, 200, 70, lines=2) + check_circle(400, 250, 0.9) + '  </svg>\n',
    "rregullat-e-ekranit": lambda: head() + clock(180, 190, 1.0) + kid(400, 250, 1.2) + device(520, 290, 96, 64) +
        check_circle(650, 180, 0.9) + bubble(220, 300, 170, 64, lines=3) + '  </svg>\n',
    "te-rriturit-dhe-miqte": lambda: head() + kid(180, 250, 1.15) + kid(420, 235, 1.35, color=SKY, shirt=PLUM) +
        envelope(620, 180, 0.9) + question(660, 300, 0.8) + '  </svg>\n',
    "kur-dicka-me-ngjan": lambda: head() + kid(250, 250, 1.2) + bubble(340, 120, 250, 90, lines=3) +
        shield(640, 220, 0.9) + hand(640, 330, 0.8) + '  </svg>\n',
    "te-panjohurit-dhe-te-prishurit": lambda: head() + envelope(230, 170, 1.0) + question(230, 300, 0.9) +
        kid(560, 250, 1.15) + cross_circle(660, 300, 0.85) + '  </svg>\n',
    "informacioni-personal": lambda: head() + id_card(240, 200, 1.05) + kid(560, 255, 1.15) +
        bubble(430, 340, 250, 70, lines=2) + '  </svg>\n',
    "si-i-mbaj-fjalekalimet": lambda: head() + lock(220, 220, 1.1) + folder(470, 230, 1.0) +
        check_circle(470, 330, 0.85) + kid(660, 250, 1.05) + '  </svg>\n',
    "bashkesia-me-prindin": lambda: head() + kid(230, 250, 1.2) + kid(520, 235, 1.35, color=SKY, shirt=CORAL) +
        bubble(330, 110, 240, 80, lines=3) + check_circle(660, 300, 0.85) + '  </svg>\n',
    "ne-shkollen-dhe-mesuesi": lambda: head() + device(210, 200, 110, 74) + clock(210, 320, 0.8) +
        kid(470, 255, 1.15) + bubble(560, 120, 200, 70, lines=3) + shield(680, 300, 0.75) + '  </svg>\n',
    "si-te-luaj-me-miku": lambda: head() + kid(200, 250, 1.15) + kid(600, 250, 1.15, color=SKY, shirt=CORAL, flip=True) +
        device(380, 250, 110, 74, screen=YELLOW) + check_circle(400, 340, 0.8) + star(400, 90, 0.7) + '  </svg>\n',
    # --- 11–14
    "mesazhet-qe-mashtrojne": lambda: head() + envelope(300, 190, 1.1) + fishhook(400, 210, 1.0) +
        question(610, 170, 0.95) + kid(160, 270, 1.0) + '  </svg>\n',
    "kur-ndihem-i-frikesuar": lambda: head() + kid(250, 255, 1.15) + bubble(360, 110, 260, 90, lines=3) +
        hand(640, 260, 0.95) + shield(640, 130, 0.8) + '  </svg>\n',
    "si-ta-raportoj-mesazhin": lambda: head() + megaphone(250, 200, 1.05) + envelope(430, 170, 0.95) +
        kid(640, 250, 1.1) + check_circle(620, 110, 0.85) + '  </svg>\n',
    "bllokimi-dhe-azhurnimet": lambda: head() + device(220, 200, 120, 80) + lock(220, 310, 0.75) +
        kid(480, 255, 1.15) + star(660, 170, 0.85) + id_card(660, 300, 0.75) + '  </svg>\n',
    "wi-fi-publik-dhe-te-dhenat": lambda: head() + wifi(200, 190, 1.2) + device(430, 220, 110, 74) +
        folder(620, 240, 0.9) + lock(620, 330, 0.7) + '  </svg>\n',
    "krijimi-i-nje-kopje": lambda: head() + folder(220, 220, 1.05) + folder(430, 220, 1.05, color=GREEN) +
        arrow(600, 220) + check_circle(620, 320, 0.85) + '  </svg>\n',
    "privatësia-ne-internet": lambda: head() + footprints(200, 150, 1.0) + kid(430, 250, 1.1) +
        cloud(620, 150, 0.85) + eye(620, 290, 0.9) + '  </svg>\n',
    "dikush-mund-te-imitoje": lambda: head() + mask(230, 190, 1.05) + id_card(430, 190, 0.9) +
        question(620, 190, 0.95) + '  </svg>\n',
    "kujt-ta-flas-pas-ndihme": lambda: head() + hand(200, 240, 1.05) + bubble(340, 120, 250, 90, lines=3) +
        kid(520, 255, 1.15) + shield(660, 200, 0.85) + '  </svg>\n',
}


def arrow(x, y):
    return (f'  <g transform="translate({x},{y})">\n'
            f'    <rect x="-22" y="-6" width="44" height="12" rx="6" fill="{MUTED}"/>\n'
            f'    <path d="M22 0 l-14 -10 v20Z" fill="{MUTED}"/>\n'
            f'  </g>\n')


def eye(x, y, s=1.0):
    return (
        f'  <g transform="translate({x},{y}) scale({s})">\n'
        f'    <path d="M-34 0 q34 -26 68 0 q-34 26 -68 0Z" fill="{PAPER}" stroke="{INK}" stroke-width="3"/>\n'
        f'    <circle r="12" fill="{TEAL}"/>\n'
        f'    <circle r="5" fill="{INK}"/>\n'
        f'  </g>\n'
    )


def main() -> int:
    written = []
    for slug, builder in SCENES.items():
        segment = "6-10" if slug in {
            "cilet-eshte-interneti", "fjalekalimi-im-sekret", "kush-eshte-miku-im",
            "rregullat-e-ekranit", "te-rriturit-dhe-miqte", "kur-dicka-me-ngjan",
            "te-panjohurit-dhe-te-prishurit", "informacioni-personal", "si-i-mbaj-fjalekalimet",
            "bashkesia-me-prindin", "ne-shkollen-dhe-mesuesi", "si-te-luaj-me-miku",
        } else "11-14"
        folder = OUT / segment
        folder.mkdir(parents=True, exist_ok=True)
        target = folder / f"{slug}.svg"
        target.write_text(builder(), encoding="utf-8")
        written.append(str(target.relative_to(ROOT)).replace("\\", "/"))
    print(f"shkrova {len(written)} ilustrime:")
    for item in written:
        print("  ", item)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
