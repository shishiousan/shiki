"""
Shiki (四季) palette generator.

The season sets hue, saturation and background tint; the time of day sets lightness,
color temperature and light/dark. Colors are designed in OKLCH (perceptually uniform),
mapped into the sRGB gamut, and checked against WCAG contrast ratios.

    python3 assets/palette.py   # print contrast ratios and color differences for all 16 variants

Colors are passed around as '#RRGGBB' strings. Lightness L is in 0..1, chroma C is OKLCH
chroma (about 0..0.37), hue H is in degrees.
"""
import math
import sys


# ---------- color math (OKLab / OKLCH <-> sRGB) ----------
def _lin(c):
    """sRGB component (0..1) -> linear light."""
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def _gam(c):
    """Linear light -> sRGB component (0..1)."""
    return 12.92 * c if c <= 0.0031308 else 1.055 * c ** (1 / 2.4) - 0.055


def _clamp01(x):
    return min(1.0, max(0.0, x))


def hex2rgb(h):
    """'#RRGGBB' -> (r, g, b) with components in 0..1."""
    h = h.lstrip('#')
    return tuple(int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))


def rgb2hex(rgb):
    """(r, g, b) in 0..1 -> '#RRGGBB' (components are clamped)."""
    return '#' + ''.join(f'{round(_clamp01(c) * 255):02X}' for c in rgb)


def oklab2lin(L, a, b):
    """OKLab -> linear sRGB (may fall outside 0..1 for out-of-gamut colors)."""
    l_ = L + 0.3963377774*a + 0.2158037573*b
    m_ = L - 0.1055613458*a - 0.0638541728*b
    s_ = L - 0.0894841775*a - 1.2914855480*b
    l, m, s = l_**3, m_**3, s_**3
    return (4.0767416621*l - 3.3077115913*m + 0.2309699292*s,
            -1.2684380046*l + 2.6097574011*m - 0.3413193965*s,
            -0.0041960863*l - 0.7034186147*m + 1.7076147010*s)

def lin2oklab(r, g, b):
    """Linear sRGB -> OKLab."""
    l = 0.4122214708*r + 0.5363325363*g + 0.0514459929*b
    m = 0.2119034982*r + 0.6806995451*g + 0.1073969566*b
    s = 0.0883024619*r + 0.2817188376*g + 0.6299787005*b
    l_, m_, s_ = (math.copysign(abs(x) ** (1/3), x) for x in (l, m, s))
    return (0.2104542553*l_ + 0.7936177850*m_ - 0.0040720468*s_,
            1.9779984951*l_ - 2.4285922050*m_ + 0.4505937099*s_,
            0.0259040371*l_ + 0.7827717662*m_ - 0.8086757660*s_)

def hex2oklab(h):
    """'#RRGGBB' -> OKLab (L, a, b)."""
    return lin2oklab(*(_lin(c) for c in hex2rgb(h)))


def oklab2hex(L, a, b):
    """OKLab -> '#RRGGBB', clipping each channel into gamut."""
    return rgb2hex(tuple(_gam(_clamp01(x)) for x in oklab2lin(L, a, b)))


def hex2oklch(h):
    """'#RRGGBB' -> OKLCH (L, C, H)."""
    L, a, b = hex2oklab(h)
    return L, math.hypot(a, b), math.degrees(math.atan2(b, a)) % 360

def oklch2hex(L, C, H):
    """OKLCH -> hex. Out-of-gamut colors are brought in by lowering chroma, keeping lightness and hue."""
    cos_h, sin_h = math.cos(math.radians(H)), math.sin(math.radians(H))

    def in_gamut(c):
        return all(-1e-5 <= x <= 1 + 1e-5 for x in oklab2lin(L, c * cos_h, c * sin_h))

    if not in_gamut(C):   # bisect for the largest chroma that fits
        lo, hi = 0.0, C
        for _ in range(30):
            mid = (lo + hi) / 2
            lo, hi = (mid, hi) if in_gamut(mid) else (lo, mid)
        C = lo
    return oklab2hex(L, C * cos_h, C * sin_h)

def max_chroma(L, H):
    """Largest OKLCH chroma that stays inside the sRGB gamut at lightness L and hue H."""
    cos_h, sin_h = math.cos(math.radians(H)), math.sin(math.radians(H))
    lo, hi = 0.0, 0.4
    for _ in range(25):
        mid = (lo + hi) / 2
        ok = all(-1e-5 <= x <= 1 + 1e-5 for x in oklab2lin(L, mid * cos_h, mid * sin_h))
        lo, hi = (mid, hi) if ok else (lo, mid)
    return lo


def relative_chroma(h):
    """Chroma of '#RRGGBB' as a fraction (0..1) of the most the gamut allows at its lightness and hue."""
    L, C, H = hex2oklch(h)
    return min(1.0, C / max(max_chroma(L, H), 1e-6))


def luminance(h):
    """WCAG relative luminance of '#RRGGBB'."""
    r, g, b = (_lin(c) for c in hex2rgb(h))
    return 0.2126*r + 0.7152*g + 0.0722*b

def contrast(a, b):
    """WCAG contrast ratio between two colors (1..21)."""
    x, y = sorted((luminance(a), luminance(b)), reverse=True)
    return (x + 0.05) / (y + 0.05)

def mix(a, b, t):
    """Mix b into a by fraction t in OKLab."""
    A, B = hex2oklab(a), hex2oklab(b)
    return oklab2hex(*(x * (1 - t) + y * t for x, y in zip(A, B)))

def delta_e(a, b):
    """Color difference ΔE_OK (Euclidean distance in OKLab, scaled by 100)."""
    return math.dist(hex2oklab(a), hex2oklab(b)) * 100

def hue_toward(h, target, t):
    """Rotate hue h toward target by fraction t, along the shorter way around the circle."""
    d = ((target - h + 180) % 360) - 180
    return (h + d * t) % 360

def solve_L(C, H, bg, target, light, L0):
    """Find the lightness closest to L0 that reaches contrast ratio target against background bg.

    Steps away from the background in increments of 0.005, so results are reproducible.
    Raises ValueError if the target cannot be reached at all.
    """
    if contrast(oklch2hex(L0, C, H), bg) >= target:
        return L0
    step = -0.005 if light else 0.005
    L = L0
    while 0.02 < L < 0.98:
        L += step
        if contrast(oklch2hex(L, C, H), bg) >= target:
            return L
    raise ValueError(f'contrast {target}:1 against {bg} is unreachable for C={C:.3f} H={H:.0f}')

def solve_L_exact(C, H, bg, target, light):
    """Lightness giving a contrast ratio close to target (for subdued colors such as comments).

    Bisects between the background lightness and black (light themes) or white (dark themes).
    """
    bg_L = hex2oklch(bg)[0]
    lo, hi = (0.0, bg_L) if light else (bg_L, 1.0)
    for _ in range(40):
        mid = (lo + hi) / 2
        cr = contrast(oklch2hex(mid, C, H), bg)
        if light:   # darker means more contrast
            lo, hi = (lo, mid) if cr < target else (mid, hi)
        else:
            lo, hi = (mid, hi) if cr < target else (lo, mid)
    return (lo + hi) / 2

# ---------- design parameters ----------
ACCENTS = ['red', 'orange', 'yellow', 'green', 'cyan', 'blue', 'purple', 'pink']

# Traditional colors. Each accent takes its OKLCH *hue* from a traditional Japanese color; its
# lightness and chroma are then set by the time of day so the contrast targets always hold.
# Each season's colors come from the monthly lists of 543life.com "日本の色 配色パレット"
# (month in parentheses). Hex sources: W = ja.wikipedia.org "日本の色の一覧",
# cd = colordic.org 和色大辞典, ic = irocore.com 伝統色のいろは (chosen where its 誕辰色 date or the
# month lists fit the season and the hue needs no adjustment), u = supplied by the project owner.
#   (romanized name, Japanese name, hex, source)
TRADITIONAL = {
    'haru': dict(  # Mar–May
        red=('Ichigo', '苺色', '#BB5561', 'ic, May'), orange=('Ouni', '黄丹', '#F47A55', 'W, Apr'),
        yellow=('Nanohana', '菜の花色', '#FCD900', 'W, Mar'), green=('Aoyagi', '青柳', '#7BAA17', 'ic, Apr'),
        cyan=('Mizuasagi', '水浅葱', '#8CD2BC', 'W, May'), blue=('Wasurenagusa', '勿忘草色', '#9CC5E6', 'W, May'),
        purple=('Fuji', '藤色', '#AFB4DB', 'W, May'), pink=('Tsutsuji', '躑躅色', '#E02C87', 'u, Apr')),
    'natsu': dict(  # Jun–Aug
        red=('Beni', '紅色', '#C22047', 'W, Jul'), orange=('Akakuchinashi', '赤支子', '#F2934E', 'ic, Jun'),
        yellow=('Himawari', '向日葵色', '#FCC800', 'W, Aug'), green=('Sasa', '笹色', '#396122', 'u, Jul'),
        cyan=('Asagi', '浅葱色', '#00A4AC', 'W, Jun'), blue=('Tsuyukusa', '露草色', '#21A0DB', 'W, Aug'),
        purple=('Edomurasaki', '江戸紫', '#745399', 'W, Aug'), pink=('Nadeshiko', '撫子色', '#F6ADC6', 'W, Aug')),
    'aki': dict(  # Sep–Nov
        red=('Momiji', '紅葉色', '#E2421F', 'u, Nov'), orange=('Sharegaki', '洒落柿', '#F7BD8F', 'cd, Oct'),
        yellow=('Kogane', '黄金色', '#FFD700', 'W, Sep'), green=('Tokusa', '木賊色', '#22825D', 'W, Sep'),
        cyan=('Sabinando', '錆納戸色', '#406F79', 'u'),
        blue=('Gosu', '呉須色', '#00496D', 'ic, Sep'),
        purple=('Rindo', '竜胆色', '#6967AB', 'W, Oct'), pink=('Hagi', '萩色', '#E24F93', 'u, Sep')),
    'fuyu': dict(  # Dec–Feb
        red=('Imayo', '今様色', '#D0576B', 'ic, Feb'), orange=('Ni', '丹色', '#E45E32', 'W, Jan'),
        yellow=('Kuchinashi', '支子色', '#FFD768', 'W, Dec'), green=('Tokiwa', '常盤色', '#007B43', 'W, Jan'),
        cyan=('Byakugun', '白群', '#83CCD2', 'W, Dec'), blue=('Tenran', '天藍', '#0086CC', 'u, Jan'),
        purple=('Futaai', '二藍', '#6B4978', 'W, Feb'), pink=('Kobai', '紅梅色', '#E86B79', 'W, Feb')),
}

# Background tints and time-of-day color temperature, also from traditional colors.
TINT_COLORS = {'haru': ('薄桜', '#FDEFF2', 'cd'), 'natsu': ('白藍色', '#D4ECEE', 'u'),
               'aki': ('洒落柿', '#F7BD8F', 'cd'),
               'fuyu': ('雪色', '#E1EBF0', 'u')}
TIME_COLORS = {'asa': ('東雲色', '#F19072', 'W'), 'yuu': ('茜色', '#B13546', 'W'), 'yoru': ('冥色', '#355273', 'u')}


def _hue(hx):
    return round(hex2oklch(hx)[2], 1)


SEASONS = {
    # tint: seasonal hue added to the background / tint_c: its strength / chroma: accent chroma multiplier
    # sig: the season's signature accent / base_hues: accent hues from TRADITIONAL (before separation)
    # names, names_ja: traditional color names (romanized / Japanese)
    s: dict(ja=ja, en=en, tint=_hue(TINT_COLORS[s][1]), tint_c=tc, chroma=ch, sig=sig,
            names={k: v[0] for k, v in TRADITIONAL[s].items()},
            names_ja={k: v[1] for k, v in TRADITIONAL[s].items()},
            base_hues={k: _hue(v[2]) for k, v in TRADITIONAL[s].items()},
            rel_chroma={k: relative_chroma(v[2]) for k, v in TRADITIONAL[s].items()})
    for s, ja, en, tc, ch, sig in [('haru', '春', 'Spring', 1.25, 0.80, 'pink'),
                                   ('natsu', '夏', 'Summer', 1.10, 1.05, 'blue'),
                                   ('aki', '秋', 'Autumn', 1.20, 0.90, 'red'),
                                   ('fuyu', '冬', 'Winter', 1.00, 0.82, 'cyan')]
}

TIMES = {
    # light: light/dark, bg_L/bg_C: background lightness/chroma, *_hue_to: color temperature (target hue, amount)
    'asa':  dict(ja='朝', en='Morning', light=True,  bg_L=0.955, bg_C=0.014, bg_hue_to=(_hue(TIME_COLORS['asa'][1]), 0.25),
                 fg_L=0.34, acc_L=0.56, acc_C=0.120, acc_hue_to=None, fg_C=0.020),
    'hiru': dict(ja='昼', en='Day', light=True,  bg_L=0.985, bg_C=0.007, bg_hue_to=None,
                 fg_L=0.24, acc_L=0.52, acc_C=0.150, acc_hue_to=None, fg_C=0.018),
    'yuu':  dict(ja='夕', en='Evening', light=False, bg_L=0.255, bg_C=0.030, bg_hue_to=(_hue(TIME_COLORS['yuu'][1]), 0.55),
                 fg_L=0.90, acc_L=0.76, acc_C=0.120, acc_hue_to=(55, 0.12), fg_C=0.030),
    'yoru': dict(ja='夜', en='Night', light=False, bg_L=0.185, bg_C=0.020, bg_hue_to=(_hue(TIME_COLORS['yoru'][1]), 0.55),
                 fg_L=0.88, acc_L=0.75, acc_C=0.100, acc_hue_to=(260, 0.06), fg_C=0.016),
}

# Accent chroma keeps each traditional color's *relative* chroma (its share of the most the gamut
# allows at its lightness and hue), so vivid colors stay vivid and pale ones stay soft after their
# lightness changes. REL_CHROMA_MIN keeps pale colors from turning grey, and on dark backgrounds
# chroma is capped at DARK_MAX_CHROMA so the most vivid colors don't glare. ACC_SAT scales it all
# per time of day.
ACC_SAT = {'asa': 1.0, 'hiru': 1.0, 'yuu': 1.0, 'yoru': 1.0}
REL_CHROMA_MIN = 0.45
DARK_MAX_CHROMA = 0.15

# Accents must stay distinguishable: if two accents of a season are closer than this (ΔE_OK) in
# any time of day, their hues are pushed apart 1° at a time (see separated_hues()).
MIN_ACCENT_DELTA_E = 5.0
MAX_HUE_SHIFT = 40

# Per-accent lightness offsets (light, dark) and chroma scales, to separate accents with similar hues
ACC_L_OFFSET = dict(red=(-0.03, -0.03), orange=(-0.01, 0.0), yellow=(0.02, 0.08), green=(0.0, 0.0),
                    cyan=(0.0, 0.02), blue=(0.0, 0.0), purple=(-0.02, -0.02), pink=(0.05, 0.06))
ACC_C_SCALE = dict(red=1.15, pink=0.85, orange=1.12, purple=1.08)
ACCENT_MIN_CONTRAST = 4.5   # WCAG AA (body text)
# Set directly where interpolation gives a muddy green (summer evening = madder-red sky)
BG_HUE_OVERRIDE = {('natsu', 'yuu'): 12}
COMMENT_CONTRAST = {True: 3.2, False: 3.6}   # comments stay subdued
LINENR_CONTRAST = 2.3


def build(season, time, hues=None):
    """Build the palette for one variant, e.g. build('aki', 'yuu').

    hues: accent hues to use; defaults to separated_hues(season).

    Returns a dict with the UI colors (bg, bg_dim, bg_line, bg_alt, border, fg, fg_dim,
    comment, linenr, sig, sel, search, diff_*), the 8 accents, 'ansi' (16 terminal colors)
    and metadata (name, season, time, title, title_ja, appearance, accent names).
    """
    S, T = SEASONS[season], TIMES[time]
    light = T['light']
    if hues is None:
        hues = separated_hues(season)

    # --- backgrounds ---
    bg_h = S['tint']
    if (season, time) in BG_HUE_OVERRIDE:
        bg_h = BG_HUE_OVERRIDE[(season, time)]
    elif T['bg_hue_to']:
        bg_h = hue_toward(bg_h, *T['bg_hue_to'])
    bg_c = T['bg_C'] * S['tint_c']
    bg = oklch2hex(T['bg_L'], bg_c, bg_h)
    d = -1 if light else 1    # direction "away from the background"
    bg_dim  = oklch2hex(T['bg_L'] - d * 0.025, bg_c * 1.1, bg_h)   # sidebars, floats
    bg_line = oklch2hex(T['bg_L'] + d * 0.035, bg_c * 1.2, bg_h)   # cursor line
    bg_alt  = oklch2hex(T['bg_L'] + d * 0.065, bg_c * 1.3, bg_h)   # status line, Pmenu
    border  = oklch2hex(T['bg_L'] + d * 0.16, bg_c * 1.4, bg_h)

    # --- foregrounds ---
    fg_h = bg_h
    fg = oklch2hex(T['fg_L'], T['fg_C'], fg_h)
    fg_dim = oklch2hex(solve_L_exact(T['fg_C'], fg_h, bg, 6.0, light), T['fg_C'], fg_h)
    comment = oklch2hex(solve_L_exact(T['fg_C'] * 1.6, fg_h, bg, COMMENT_CONTRAST[light], light),
                        T['fg_C'] * 1.6, fg_h)
    linenr = oklch2hex(solve_L_exact(T['fg_C'] * 1.6, fg_h, bg, LINENR_CONTRAST, light),
                       T['fg_C'] * 1.6, fg_h)

    # --- accents ---
    acc = {}
    for k in ACCENTS:
        h = hues[k]
        if T['acc_hue_to']:
            h = hue_toward(h, *T['acc_hue_to'])
        L0 = T['acc_L'] + ACC_L_OFFSET[k][0 if light else 1]
        C = max(S['rel_chroma'][k], REL_CHROMA_MIN) * ACC_SAT[time] * max_chroma(L0, h)
        if not light:
            C = min(C, DARK_MAX_CHROMA)
        L = solve_L(C, h, bg, ACCENT_MIN_CONTRAST, light, L0)
        acc[k] = oklch2hex(L, C, h)
    sig = acc[S['sig']]

    # --- selection, search and diff backgrounds ---
    sel_t = 0.22 if light else 0.28
    ui = dict(
        bg=bg, bg_dim=bg_dim, bg_line=bg_line, bg_alt=bg_alt, border=border,
        fg=fg, fg_dim=fg_dim, comment=comment, linenr=linenr,
        sig=sig,
        sel=mix(bg, sig, sel_t),
        search=mix(bg, acc['yellow'], 0.35 if light else 0.30),
        diff_add=mix(bg, acc['green'], 0.16),
        diff_change=mix(bg, acc['blue'], 0.14),
        diff_delete=mix(bg, acc['red'], 0.16),
        diff_text=mix(bg, acc['blue'], 0.30),
    )

    # --- 16 terminal colors ---
    def brighter(hx):
        L, C, H = hex2oklch(hx)
        return oklch2hex(L - 0.06 if light else L + 0.07, C * 1.08, H)
    if light:
        black, white = fg, oklch2hex(T['bg_L'] - 0.13, bg_c * 1.5, bg_h)
        bblack, bwhite = comment, bg_dim
    else:
        black, white = bg_alt, fg_dim
        bblack, bwhite = comment, fg
    ansi = [black, acc['red'], acc['green'], acc['yellow'], acc['blue'], acc['purple'], acc['cyan'], white,
            bblack] + [brighter(acc[k]) for k in ['red', 'green', 'yellow', 'blue', 'purple', 'cyan']] + [bwhite]

    return dict(
        name=f'shiki-{season}-{time}', season=season, time=time,
        title=f'Shiki {season.capitalize()} {time.capitalize()}',
        title_ja=f'四季・{S["ja"]}・{T["ja"]}',
        appearance='light' if light else 'dark',
        **ui, **acc, ansi=ansi,
        accent_names=S['names'], accent_names_ja=S['names_ja'], sig_name=S['sig'],
        hues=hues,
    )


def _accent_pairs(pal):
    return [(delta_e(pal[a], pal[b]), a, b) for i, a in enumerate(ACCENTS) for b in ACCENTS[i + 1:]]


_SEPARATED = {}


def separated_hues(season):
    """Accent hues for a season, starting from the traditional colors' hues.

    While any two accents are closer than MIN_ACCENT_DELTA_E in any time of day, the closest
    pair is pushed apart by 1° each (2° for one of them when the other is the season's
    signature accent, which never moves). No hue moves more than MAX_HUE_SHIFT from its
    traditional value; if that limit is reached the remaining pair is left as is (palette.py
    reports it). Results are cached.
    """
    if season in _SEPARATED:
        return _SEPARATED[season]
    base = SEASONS[season]['base_hues']
    sig = SEASONS[season]['sig']
    hues = dict(base)
    for _ in range(400):
        worst = min(min(_accent_pairs(build(season, t, hues))) for t in TIMES)
        de, a, b = worst
        if de >= MIN_ACCENT_DELTA_E:
            break
        d = ((hues[b] - hues[a] + 180) % 360) - 180      # signed hue distance a -> b
        step = 1 if d >= 0 else -1
        moves = {a: -step, b: step}
        if sig in moves:                                  # the signature color stays put
            other = b if sig == a else a
            moves = {other: 2 * moves[other]}
        moved = False
        for k, m in moves.items():
            new = (hues[k] + m) % 360
            if abs(((new - base[k] + 180) % 360) - 180) <= MAX_HUE_SHIFT:
                hues[k] = new
                moved = True
        if not moved:
            break
    _SEPARATED[season] = hues
    return hues


def all_palettes():
    """All 16 palettes, keyed 'season-time' in season-major order."""
    return {f'{s}-{t}': build(s, t) for s in SEASONS for t in TIMES}


def report(pals):
    """Per variant: (key, fg contrast, lowest accent contrast, which accent, comment contrast,
    (smallest ΔE between two accents, accent a, accent b))."""
    rows = []
    for key, p in pals.items():
        crs = {k: contrast(p[k], p['bg']) for k in ACCENTS}
        mind = min((delta_e(p[a], p[b]), a, b) for i, a in enumerate(ACCENTS) for b in ACCENTS[i + 1:])
        rows.append((key, contrast(p['fg'], p['bg']), min(crs.values()), min(crs, key=crs.get),
                     contrast(p['comment'], p['bg']), mind))
    return rows


if __name__ == '__main__':
    pals = all_palettes()
    print('hue shifts from the traditional colors (degrees):')
    for s in SEASONS:
        base, hues = SEASONS[s]['base_hues'], separated_hues(s)
        shifts = {k: ((hues[k] - base[k] + 180) % 360) - 180 for k in ACCENTS}
        print(f'  {s:6s}', ', '.join(f'{k} {v:+.0f}' for k, v in shifts.items() if v) or 'none')
    print()
    print(f'{"variant":14s} fg   minAcc(which)   comment  minΔE(pair)')
    failed = False
    for k, fg, ma, mk, cm, (de, a, b) in report(pals):
        flag = '' if ma >= ACCENT_MIN_CONTRAST else '  <-- below ACCENT_MIN_CONTRAST'
        failed |= bool(flag)
        print(f'{k:14s} {fg:5.1f} {ma:4.2f}({mk:6s}) {cm:5.2f}   {de:5.1f} ({a}/{b}){flag}')
    sys.exit(1 if failed else 0)
