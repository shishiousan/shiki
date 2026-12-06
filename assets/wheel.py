"""Seasonal hue wheels (四季相環): assets/wheel-<season>.svg (Japanese labels) and
assets/wheel-<season>-en.svg (English labels), one per season.

    python3 assets/wheel.py   # also run by assets/gen.py

Angle is OKLCH hue (0° at the top, clockwise). The dotted ring holds the season's traditional
colors at the hue actually used; a dashed arc and small circle show any shift away from the
traditional hue. The four inner bands are morning, day, evening and night: each band is that
variant's background and its dots are the implemented accent colors. The signature color is
drawn larger.
"""
import html
import math
import pathlib

from palette import ACCENTS, SEASONS, TIMES, TRADITIONAL, all_palettes, oklch2hex, separated_hues

ROOT = pathlib.Path(__file__).resolve().parent.parent
P = all_palettes()
SIZE = 900                      # the SVG is SIZE x SIZE
C = SIZE / 2
R_REF = 400                     # reference hue ring
R_TRAD = 300                    # traditional colors
R_TIME = {'asa': 240, 'hiru': 195, 'yuu': 150, 'yoru': 105}
BAND = 44


def pt(r, hue):
    """Point at radius r and hue angle (0° at the top, clockwise)."""
    a = math.radians(hue - 90)
    return C + r * math.cos(a), C + r * math.sin(a)


def arc_path(r, h0, h1):
    """SVG path along the circle of radius r from hue h0 to h1 (the shorter way)."""
    d = ((h1 - h0 + 180) % 360) - 180
    (x0, y0), (x1, y1) = pt(r, h0), pt(r, h0 + d)
    return f'M{x0:.1f},{y0:.1f} A{r},{r} 0 0,{1 if d > 0 else 0} {x1:.1f},{y1:.1f}'


def widest_gap(hues):
    """Middle of the largest empty hue interval (for placing ring labels)."""
    hs = sorted(h % 360 for h in hues)
    gaps = [((hs[(i + 1) % len(hs)] - h) % 360, h) for i, h in enumerate(hs)]
    g, h = max(gaps)
    return (h + g / 2) % 360


def wheel(s, lang='ja'):
    """SVG source of the wheel for season s, labelled in lang ('ja' or 'en')."""
    en = lang == 'en'
    S = SEASONS[s]; hues = separated_hues(s); base = S['base_hues']
    cx, cy = pt(0, 0)
    o = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{SIZE}" height="{SIZE}" viewBox="0 0 {SIZE} {SIZE}" '
         'font-family="Noto Sans JP, Hiragino Sans, Yu Gothic, sans-serif">',
         f'<rect width="{SIZE}" height="{SIZE}" rx="16" fill="#F4F2EE"/>']
    for h in range(0, 360, 2):
        o.append(f'<path d="{arc_path(R_REF, h, h + 2.4)}" stroke="{oklch2hex(0.72, 0.13, h)}" stroke-width="10" fill="none"/>')
    for h in range(0, 360, 30):
        x, y = pt(R_REF + 20, h)
        o.append(f'<text x="{x:.1f}" y="{y + 4:.1f}" font-size="11" fill="#6B6964" text-anchor="middle">{h}°</text>')
    # time-of-day bands, outer to inner
    for t, r in R_TIME.items():
        o.append(f'<circle cx="{cx}" cy="{cy}" r="{r + BAND / 2}" fill="{P[f"{s}-{t}"]["bg"]}"/>')
    o.append(f'<circle cx="{cx}" cy="{cy}" r="{R_TIME["yoru"] - BAND / 2}" fill="#F4F2EE"/>')
    o.append(f'<circle cx="{cx}" cy="{cy}" r="{R_TRAD}" fill="none" stroke="#CFCAC2" stroke-dasharray="2 4"/>')
    # shift arcs + traditional colors
    for k in ACCENTS:
        romaji, name, hx, _ = TRADITIONAL[s][k]
        name = romaji if en else name
        shift = ((hues[k] - base[k] + 180) % 360) - 180
        if abs(shift) >= 1:
            o.append(f'<path d="{arc_path(R_TRAD, base[k], hues[k])}" stroke="#8A8781" stroke-width="2" fill="none" stroke-dasharray="3 3"/>')
            bx, by = pt(R_TRAD, base[k])
            o.append(f'<circle cx="{bx:.1f}" cy="{by:.1f}" r="4" fill="none" stroke="#8A8781"/>')
        sig = k == S['sig']
        rad = 15 if sig else 11
        x, y = pt(R_TRAD, hues[k])
        o.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{rad}" fill="{hx}" stroke="{"#2A2A2A" if sig else "#FFFFFF"}" stroke-width="{2.5 if sig else 2}"/>')
        lx, ly = pt(R_TRAD + rad + 6, hues[k])
        dx, dy = math.sin(math.radians(hues[k])), -math.cos(math.radians(hues[k]))
        anchor = 'start' if dx > 0.35 else 'end' if dx < -0.35 else 'middle'
        ly += 4 + (6 * dy if anchor == 'middle' else 0)
        label = name + (f' {shift:+.0f}°' if abs(shift) >= 1 else '')
        o.append(f'<text x="{lx:.1f}" y="{ly:.1f}" font-size="13" fill="#3A3835" text-anchor="{anchor}">{html.escape(label)}</text>')
    # implemented colors per time of day
    for t, r in R_TIME.items():
        p = P[f'{s}-{t}']
        for k in ACCENTS:
            x, y = pt(r, hues[k])
            rad = 10 if k == S['sig'] else 8
            o.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="{rad}" fill="{p[k]}" stroke="{p["bg"]}" stroke-width="1.5"/>')
    # time labels in the widest empty hue gap
    # ring labels in the widest empty hue gap; the longer English ones are written along the ring
    # (kept upright) so they don't run into each other
    gap = widest_gap(hues.values())
    turn = (gap if not 90 < gap < 270 else gap + 180) if en else 0

    def ring_label(r, text, size, color, weight='600'):
        x, y = pt(r, gap)
        o.append(f'<text x="{x:.1f}" y="{y:.1f}" font-size="{size}" font-weight="{weight}" fill="{color}" '
                 f'text-anchor="middle" dominant-baseline="central" transform="rotate({turn:.1f} {x:.1f} {y:.1f})">'
                 f'{text}</text>')

    for t, r in R_TIME.items():
        ring_label(r, TIMES[t]['en' if en else 'ja'], 12, P[f'{s}-{t}']['fg_dim'])
    ring_label(R_TRAD, 'Traditional' if en else '伝統色', 11, '#6B6964', '400')
    # center
    o.append(f'<text x="{cx}" y="{cy - 6}" font-size="30" font-weight="600" fill="#2A2A2A" text-anchor="middle">{S["en"] if en else S["ja"]}</text>')
    o.append(f'<text x="{cx}" y="{cy + 18}" font-size="12" fill="#6B6964" text-anchor="middle">{f"{s} · {S['ja']}" if en else f"{S['en']} · {s}"}</text>')
    o.append('</svg>')
    return '\n'.join(o)


def main():
    """Write assets/wheel-<season>.svg and assets/wheel-<season>-en.svg for every season."""
    for s in SEASONS:
        (ROOT / f'assets/wheel-{s}.svg').write_text(wheel(s), encoding='utf-8')
        (ROOT / f'assets/wheel-{s}-en.svg').write_text(wheel(s, 'en'), encoding='utf-8')


if __name__ == '__main__':
    main()
    print('wrote assets/wheel-*.svg (ja and en)')
