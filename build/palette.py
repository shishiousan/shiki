"""
Shiki (四季) palette generator.

季節 (season) が「色相・彩度・背景の色味」を、時間帯 (time) が「明度・色温度・ライト/ダーク」を決める。
色空間は OKLCH (知覚的に均等) で設計し、sRGB 色域に収めたうえで WCAG コントラスト比を保証する。
"""
import math, json

# ---------- color math (OKLab / OKLCH <-> sRGB) ----------
def _lin(c):  return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4
def _gam(c):  return 12.92 * c if c <= 0.0031308 else 1.055 * c ** (1 / 2.4) - 0.055

def hex2rgb(h):
    h = h.lstrip('#'); return tuple(int(h[i:i+2], 16) / 255 for i in (0, 2, 4))
def rgb2hex(rgb):
    return '#' + ''.join(f'{round(min(1, max(0, c)) * 255):02X}' for c in rgb)

def oklab2lin(L, a, b):
    l_ = L + 0.3963377774*a + 0.2158037573*b
    m_ = L - 0.1055613458*a - 0.0638541728*b
    s_ = L - 0.0894841775*a - 1.2914855480*b
    l, m, s = l_**3, m_**3, s_**3
    return (4.0767416621*l - 3.3077115913*m + 0.2309699292*s,
            -1.2684380046*l + 2.6097574011*m - 0.3413193965*s,
            -0.0041960863*l - 0.7034186147*m + 1.7076147010*s)

def lin2oklab(r, g, b):
    l = 0.4122214708*r + 0.5363325363*g + 0.0514459929*b
    m = 0.2119034982*r + 0.6806995451*g + 0.1073969566*b
    s = 0.0883024619*r + 0.2817188376*g + 0.6299787005*b
    l_, m_, s_ = (math.copysign(abs(x) ** (1/3), x) for x in (l, m, s))
    return (0.2104542553*l_ + 0.7936177850*m_ - 0.0040720468*s_,
            1.9779984951*l_ - 2.4285922050*m_ + 0.4505937099*s_,
            0.0259040371*l_ + 0.7827717662*m_ - 0.8086757660*s_)

def hex2oklch(h):
    L, a, b = lin2oklab(*(_lin(c) for c in hex2rgb(h)))
    return L, math.hypot(a, b), math.degrees(math.atan2(b, a)) % 360

def oklch2hex(L, C, H):
    """OKLCH -> hex。色域外なら明度・色相を保ったまま彩度を下げて収める。"""
    def lin(c):
        return oklab2lin(L, c * math.cos(math.radians(H)), c * math.sin(math.radians(H)))
    def ok(c):
        return all(-1e-5 <= x <= 1 + 1e-5 for x in lin(c))
    if not ok(C):
        lo, hi = 0.0, C
        for _ in range(30):
            mid = (lo + hi) / 2
            lo, hi = (mid, hi) if ok(mid) else (lo, mid)
        C = lo
    return rgb2hex(tuple(_gam(min(1, max(0, x))) for x in lin(C)))

def luminance(h):
    r, g, b = (_lin(c) for c in hex2rgb(h))
    return 0.2126*r + 0.7152*g + 0.0722*b

def contrast(a, b):
    x, y = sorted((luminance(a), luminance(b)), reverse=True)
    return (x + 0.05) / (y + 0.05)

def mix(a, b, t):
    """OKLab で a に b を t の割合で混ぜる。"""
    A = lin2oklab(*(_lin(c) for c in hex2rgb(a)))
    B = lin2oklab(*(_lin(c) for c in hex2rgb(b)))
    lab = [A[i] * (1 - t) + B[i] * t for i in range(3)]
    return rgb2hex(tuple(_gam(min(1, max(0, x))) for x in oklab2lin(*lab)))

def delta_e(a, b):
    A = lin2oklab(*(_lin(c) for c in hex2rgb(a)))
    B = lin2oklab(*(_lin(c) for c in hex2rgb(b)))
    return math.dist(A, B) * 100

def hue_toward(h, target, t):
    d = ((target - h + 180) % 360) - 180
    return (h + d * t) % 360

def solve_L(C, H, bg, target, light, L0):
    """背景 bg に対してコントラスト比 target を満たす最も L0 に近い明度を探す。"""
    c = oklch2hex(L0, C, H)
    if contrast(c, bg) >= target:
        return L0
    step = -0.005 if light else 0.005
    L = L0
    while 0.02 < L < 0.98:
        L += step
        if contrast(oklch2hex(L, C, H), bg) >= target:
            return L
    return L

def solve_L_exact(C, H, bg, target, light):
    """コントラスト比がちょうど target 付近になる明度 (コメント等の控えめな色用)。"""
    lo, hi = (0.0, hex2oklch(bg)[0]) if light else (hex2oklch(bg)[0], 1.0)
    for _ in range(40):
        mid = (lo + hi) / 2
        cr = contrast(oklch2hex(mid, C, H), bg)
        if light:   # 暗くするほどコントラスト増
            lo, hi = (lo, mid) if cr < target else (mid, hi)
        else:
            lo, hi = (mid, hi) if cr < target else (lo, mid)
    return (lo + hi) / 2

# ---------- design parameters ----------
ACCENTS = ['red', 'orange', 'yellow', 'green', 'cyan', 'blue', 'purple', 'pink']

SEASONS = {
    # tint: 背景に差す季節の色相 / tint_c: その強さ / chroma: アクセント彩度の倍率
    # hues: 各アクセントの色相 (OKLCH, 伝統色から決定) / sig: 季節を象徴するアクセント
    'haru': dict(ja='春', tint=5,   tint_c=1.25, chroma=0.80, sig='pink',
                 names=dict(red='紅梅', orange='珊瑚', yellow='菜の花', green='若草',
                            cyan='白緑', blue='勿忘草', purple='藤', pink='桜'),
                 hues=dict(red=26, orange=62, yellow=94, green=128, cyan=185, blue=245, purple=300, pink=345)),
    'natsu': dict(ja='夏', tint=215, tint_c=1.10, chroma=1.05, sig='blue',
                  names=dict(red='金魚', orange='鬼灯', yellow='向日葵', green='青竹',
                             cyan='浅葱', blue='瑠璃', purple='桔梗', pink='撫子'),
                  hues=dict(red=24, orange=60, yellow=88, green=162, cyan=210, blue=258, purple=302, pink=342)),
    'aki': dict(ja='秋', tint=62,  tint_c=1.20, chroma=0.90, sig='red',
                names=dict(red='紅葉', orange='柿', yellow='銀杏', green='苔',
                           cyan='青磁', blue='秋空', purple='竜胆', pink='秋桜'),
                hues=dict(red=30, orange=62, yellow=90, green=120, cyan=185, blue=245, purple=295, pink=345)),
    'fuyu': dict(ja='冬', tint=250, tint_c=1.00, chroma=0.82, sig='cyan',
                 names=dict(red='椿', orange='蜜柑', yellow='柚子', green='松葉',
                            cyan='瓶覗', blue='紺碧', purple='藤鼠', pink='寒梅'),
                 hues=dict(red=22, orange=58, yellow=98, green=148, cyan=200, blue=250, purple=308, pink=345)),
}

TIMES = {
    # light: ライト/ダーク, bg_L/bg_C: 背景の明度・彩度, warm/cool: 色温度 (色相を寄せる先と割合)
    'asa':  dict(ja='朝', light=True,  bg_L=0.955, bg_C=0.014, bg_hue_to=(85, 0.25),
                 fg_L=0.34, acc_L=0.56, acc_C=0.120, acc_hue_to=None, fg_C=0.020),
    'hiru': dict(ja='昼', light=True,  bg_L=0.985, bg_C=0.007, bg_hue_to=None,
                 fg_L=0.24, acc_L=0.52, acc_C=0.150, acc_hue_to=None, fg_C=0.018),
    'yuu':  dict(ja='夕', light=False, bg_L=0.255, bg_C=0.030, bg_hue_to=(45, 0.55),
                 fg_L=0.90, acc_L=0.76, acc_C=0.120, acc_hue_to=(55, 0.12), fg_C=0.030),
    'yoru': dict(ja='夜', light=False, bg_L=0.185, bg_C=0.020, bg_hue_to=(268, 0.55),
                 fg_L=0.88, acc_L=0.75, acc_C=0.100, acc_hue_to=(260, 0.06), fg_C=0.016),
}

# アクセントごとの明度補正 (ライト, ダーク) / 彩度補正 — 似た色相どうしを明度・彩度で離す
ACC_L_OFFSET = dict(red=(-0.03, -0.03), orange=(-0.01, 0.0), yellow=(0.02, 0.08), green=(0.0, 0.0),
                    cyan=(0.0, 0.02), blue=(0.0, 0.0), purple=(-0.02, -0.02), pink=(0.05, 0.06))
ACC_C_SCALE = dict(red=1.15, pink=0.85, orange=1.12, purple=1.08)
ACCENT_MIN_CONTRAST = 4.5   # WCAG AA (本文)
# 補間すると濁った緑みになる組み合わせは直接指定 (夏の夕 = 茜がかった夕空)
BG_HUE_OVERRIDE = {('natsu', 'yuu'): 12}
COMMENT_CONTRAST = {True: 3.2, False: 3.6}   # コメントは控えめに
LINENR_CONTRAST = 2.3


def build(season, time):
    S, T = SEASONS[season], TIMES[time]
    light = T['light']

    # --- 背景系 ---
    bg_h = S['tint']
    if (season, time) in BG_HUE_OVERRIDE:
        bg_h = BG_HUE_OVERRIDE[(season, time)]
    elif T['bg_hue_to']:
        bg_h = hue_toward(bg_h, *T['bg_hue_to'])
    bg_c = T['bg_C'] * S['tint_c']
    bg = oklch2hex(T['bg_L'], bg_c, bg_h)
    d = -1 if light else 1    # 「背景から離れる」方向
    bg_dim  = oklch2hex(T['bg_L'] - d * 0.025, bg_c * 1.1, bg_h)   # サイドバー・フロート
    bg_line = oklch2hex(T['bg_L'] + d * 0.035, bg_c * 1.2, bg_h)   # カーソル行
    bg_alt  = oklch2hex(T['bg_L'] + d * 0.065, bg_c * 1.3, bg_h)   # ステータスライン・Pmenu
    border  = oklch2hex(T['bg_L'] + d * 0.16, bg_c * 1.4, bg_h)

    # --- 前景系 ---
    fg_h = bg_h
    fg = oklch2hex(T['fg_L'], T['fg_C'], fg_h)
    fg_dim = oklch2hex(solve_L_exact(T['fg_C'], fg_h, bg, 6.0, light), T['fg_C'], fg_h)
    comment = oklch2hex(solve_L_exact(T['fg_C'] * 1.6, fg_h, bg, COMMENT_CONTRAST[light], light),
                        T['fg_C'] * 1.6, fg_h)
    linenr = oklch2hex(solve_L_exact(T['fg_C'] * 1.6, fg_h, bg, LINENR_CONTRAST, light),
                       T['fg_C'] * 1.6, fg_h)

    # --- アクセント ---
    acc = {}
    for k in ACCENTS:
        h = S['hues'][k]
        if T['acc_hue_to']:
            h = hue_toward(h, *T['acc_hue_to'])
        C = T['acc_C'] * S['chroma']
        if k == 'yellow' and light:
            C *= 1.05   # ライトの黄は暗くなる分、彩度で補う
        L0 = T['acc_L'] + ACC_L_OFFSET[k][0 if light else 1]
        C *= ACC_C_SCALE.get(k, 1.0)
        L = solve_L(C, h, bg, ACCENT_MIN_CONTRAST, light, L0)
        acc[k] = oklch2hex(L, C, h)
    sig = acc[S['sig']]

    # --- 選択・検索・diff 背景 ---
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

    # --- 端末 16色 ---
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
        accent_names=S['names'], sig_name=S['sig'],
    )


def all_palettes():
    return {f'{s}-{t}': build(s, t) for s in SEASONS for t in TIMES}


def report(pals):
    rows = []
    for key, p in pals.items():
        crs = {k: contrast(p[k], p['bg']) for k in ACCENTS}
        syntax = ['red', 'orange', 'yellow', 'green', 'cyan', 'blue', 'purple', 'pink']
        mind = min((delta_e(p[a], p[b]), a, b) for i, a in enumerate(syntax) for b in syntax[i+1:])
        rows.append((key, contrast(p['fg'], p['bg']), min(crs.values()), min(crs, key=crs.get),
                     contrast(p['comment'], p['bg']), mind))
    return rows


if __name__ == '__main__':
    pals = all_palettes()
    print(f'{"variant":14s} fg   minAcc(which)   comment  minΔE(pair)')
    for k, fg, ma, mk, cm, (de, a, b) in report(pals):
        print(f'{k:14s} {fg:5.1f} {ma:4.2f}({mk:6s}) {cm:5.2f}   {de:5.1f} ({a}/{b})')
