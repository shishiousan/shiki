"""Generate a preview page comparing all 16 variants side by side (assets/preview.html).

    python3 assets/preview.py   # then assets/screenshot.sh to update assets/preview.png
"""
import html
import pathlib
import re

from palette import all_palettes, contrast, SEASONS, TIMES, ACCENTS

ROOT = pathlib.Path(__file__).resolve().parent.parent
P = all_palettes()

# Sample code shown in each card (Fortran style: KEYWORDS and INTRINSICS uppercase,
# procedures and types CamelCase, variables camelCase).
SOURCE = """\
! Space-time FEM: stiffness assembly
SUBROUTINE Assemble(kMat, mesh, dt)
  TYPE(MeshType), INTENT(IN) :: mesh
  REAL(dp), INTENT(IN) :: dt
  REAL(dp), INTENT(INOUT) :: kMat(:,:)
  REAL(dp) :: kElem(8, 8)
  INTEGER :: iElem

  !$OMP PARALLEL DO PRIVATE(kElem)
  DO iElem = 1, SIZE(mesh%element)
    kElem = dt * Stiffness( &
        mesh%element(iElem), "Q4")
    CALL Scatter(kMat, kElem, &
        mesh%node(:, iElem))
  END DO  ! TODO: stabilization
END SUBROUTINE Assemble"""
CURSOR_LINE, SELECTION_LINES = 10, (11, 12)

KEYWORDS = {'SUBROUTINE', 'END', 'TYPE', 'INTENT', 'IN', 'OUT', 'INOUT', 'DO', 'CALL', 'PARAMETER',
            'FUNCTION', 'MODULE', 'USE', 'IF', 'THEN', 'ELSE', 'RETURN', 'CONTAINS', 'PURE'}
TYPES = {'REAL', 'INTEGER', 'LOGICAL', 'CHARACTER', 'COMPLEX'}
INTRINSICS = {'SIZE', 'MATMUL', 'TRANSPOSE', 'SUM', 'ABS', 'SQRT', 'ALLOCATED', 'PRESENT'}
PARAMS = {'kMat', 'mesh', 'dt'}
TOKEN = re.compile(r'(?P<dir>!\$\w+.*)|(?P<cm>!.*)|(?P<str>"[^"]*")|(?P<num>\d+(\.\d*)?(_\w+)?)'
                   r'|(?P<id>[A-Za-z_]\w*)|(?P<sp>\s+)|(?P<op>.)')


def tokenize(line):
    """Split one line of SOURCE into (class, text) tokens for coloring."""
    out = []
    for m in TOKEN.finditer(line):
        kind, t = m.lastgroup, m.group()
        if kind == 'dir':     # OpenMP directive: directive words pink, arguments plain
            for w in re.split(r'(\(.*\))', t):
                if w.startswith('('):
                    out += [('op', '('), ('', w[1:-1]), ('op', ')')]
                elif w:
                    out.append(('dec', w))
        elif kind == 'cm':    # comment, with TODO highlighted
            for w in re.split(r'(TODO)', t):
                if w:
                    out.append(('todo' if w == 'TODO' else 'cm', w))
        elif kind == 'id':
            nxt = line[m.end():m.end() + 1]
            if t in KEYWORDS:
                out.append(('kw', t))
            elif t in TYPES:
                out.append(('ty', t))
            elif t in INTRINSICS:
                out.append(('bi', t))
            elif t in PARAMS:
                out.append(('par', t))
            elif t[0].isupper() and nxt == '(':
                out.append(('fn', t))
            elif t[0].isupper():
                out.append(('ty', t))
            else:
                out.append(('', t))
        elif kind == 'sp':
            out.append(('', t))
        else:
            out.append((kind, t))
    return out


CODE = [tokenize(line) for line in SOURCE.splitlines()]
CLS = {'bi': 'cyan', 'cm': 'comment', 'kw': 'purple', 'fn': 'blue', 'str': 'green', 'num': 'orange', 'ty': 'cyan',
       'dec': 'pink', 'par': 'yellow', 'self': 'red', 'op': 'fg_dim'}


def code_html(p):
    """The sample code as HTML lines colored with palette p."""
    out = []
    for i, line in enumerate(CODE, 1):
        cur = i == CURSOR_LINE
        toks = []
        for c, t in line:
            t = html.escape(t)
            if c == 'todo':
                toks.append(f'<span style="background:{p["yellow"]};color:{p["bg"]};font-weight:600;padding:0 2px">{t}</span>')
            elif c:
                st = f'color:{p[CLS[c]]}' + (';font-style:italic' if c in ('cm', 'par', 'self') else '')
                toks.append(f'<span style="{st}">{t}</span>')
            else:
                toks.append(t)
        body = ''.join(toks)
        if i in SELECTION_LINES:
            body = f'<span style="background:{p["sel"]}">{body}</span>'
        ln = f'<span class="ln" style="color:{p["sig"] if cur else p["linenr"]};{"font-weight:600" if cur else ""}">{i:>2}</span>'
        bg = f'background:{p["bg_line"]};' if cur else ''
        out.append(f'<div style="{bg}">{ln} {body}</div>')
    return ''.join(out)


def card(key, p):
    """One variant's card: editor, status line, terminal colors and accent names."""
    s, t = key.split('-')
    sw = ''.join(f'<i title="color{i} {c}" style="background:{c}"></i>' for i, c in enumerate(p['ansi']))
    acc = ''.join(
        f'<span class="chip" title="{p["accent_names_ja"][k]}"><b style="background:{p[k]}"></b>{p["accent_names"][k]}'
        f'<em>{p[k]}</em></span>' for k in ACCENTS)
    mn = min(contrast(p[k], p['bg']) for k in ACCENTS)
    return f'''
<section class="card" data-key="{key}" style="--bg:{p['bg']};--fg:{p['fg']};--dim:{p['bg_dim']};--alt:{p['bg_alt']};--bd:{p['border']};--sig:{p['sig']};--cm:{p['comment']}">
  <header><span class="t">{SEASONS[s]['en']} · {TIMES[t]['en']}</span><span class="n">shiki-{key}</span><span class="now">now</span></header>
  <pre>{code_html(p)}</pre>
  <div class="status"><span class="mode">NORMAL</span><span>assemble.f90</span><span class="r" title="contrast ratio against the background: body text, lowest accent">fg {contrast(p['fg'], p['bg']):.1f} · accents ≥{mn:.1f}</span></div>
  <div class="term">{sw}</div>
  <div class="chips">{acc}</div>
</section>'''


def build():
    """Write assets/preview.html."""
    rows = []
    for s, S in SEASONS.items():
        cards = ''.join(card(f'{s}-{t}', P[f'{s}-{t}']) for t in TIMES)
        rows.append(f'<h2>{S["en"]}<small>{s} {S["ja"]}</small></h2><div class="row">{cards}</div>')
    css = '''
*{box-sizing:border-box}body{margin:0;font-family:system-ui,"Hiragino Sans","Noto Sans JP",sans-serif;background:#ECEAE6;color:#2A2A2A}
main{max-width:1500px;margin:0 auto;padding:28px 24px 60px}
h1{font-weight:600;font-size:26px;margin:0 0 4px;letter-spacing:.04em}
.lead{color:#5D5B57;margin:0 0 6px;font-size:14px;line-height:1.7}
.legend{display:flex;flex-wrap:wrap;gap:6px 16px;font-size:12.5px;color:#5D5B57;margin:10px 0 18px}
.legend b{display:inline-block;width:10px;height:10px;border-radius:2px;margin-right:5px;vertical-align:-1px;background:#888}
.heads{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:14px;font-size:13px;color:#5D5B57;margin:0 0 -6px}
h2{font-weight:600;font-size:18px;margin:22px 0 10px;letter-spacing:.1em}h2 small{font-weight:400;color:#8A8781;font-size:12px;margin-left:8px;letter-spacing:0}
.row{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:14px}
@media(max-width:1100px){.row,.heads{grid-template-columns:repeat(2,minmax(0,1fr))}.heads{display:none}}
@media(max-width:640px){.row{grid-template-columns:1fr}}
.card{background:var(--bg);color:var(--fg);border-radius:10px;overflow:hidden;border:1px solid rgba(0,0,0,.08)}
.card.is-now{outline:3px solid var(--sig);outline-offset:2px}
header{display:flex;align-items:baseline;gap:8px;padding:9px 12px;background:var(--dim)}
header .t{font-weight:600;font-size:14px}header .n{font:11.5px ui-monospace,Menlo,monospace;color:var(--cm)}
header .now{display:none;margin-left:auto;font-size:11px;padding:1px 7px;border-radius:9px;background:var(--sig);color:var(--bg);font-weight:600}
.is-now header .now{display:inline-block}
pre{margin:0;padding:10px 0 12px;font:11.5px/1.62 "JetBrains Mono","Source Han Code JP",ui-monospace,Menlo,Consolas,monospace;overflow-x:auto;white-space:pre}
pre>div{padding:0 12px}.ln{display:inline-block;width:1.6em;text-align:right;margin-right:8px;user-select:none}
.status{display:flex;gap:10px;align-items:center;font:11px ui-monospace,Menlo,monospace;background:var(--alt);padding:0 10px 0 0;height:22px;white-space:nowrap;overflow:hidden}
.status .mode{background:var(--sig);color:var(--bg);font-weight:700;padding:0 8px;height:100%;display:flex;align-items:center}
.status .r{margin-left:auto;color:var(--cm)}
.term{display:grid;grid-template-columns:repeat(8,1fr);padding:8px 12px 2px;gap:3px}
.term i{display:block;height:12px;border-radius:2px;border:1px solid var(--bd)}
.chips{display:flex;flex-wrap:wrap;gap:3px 10px;padding:6px 12px 11px;font-size:11.5px}
.chip{display:inline-flex;align-items:center;gap:4px}.chip b{width:9px;height:9px;border-radius:50%;display:inline-block}
.chip em{font-style:normal;font:10.5px ui-monospace,Menlo,monospace;color:var(--cm);display:none}
.card:hover .chip em{display:inline}
footer{margin-top:28px;font-size:12.5px;color:#6B6964;line-height:1.8}
'''
    legend = ''.join(f'<span><b style="background:{c}"></b>{label}</span>' for c, label in [
        ('#8A66C0', 'purple = keywords'), ('#3E78C0', 'blue = functions'), ('#4E8A3A', 'green = strings'),
        ('#D07A30', 'orange = numbers, constants'), ('#2A9A9A', 'teal = types'),
        ('#C85A8A', 'pink = directives, specials'), ('#B89A20', 'yellow = parameters'),
        ('#C83A3A', 'red = self, errors')])
    js = '''
<script>
(function(){
  var d=new Date(),m=d.getMonth()+1,h=d.getHours();
  var s=(m>=3&&m<=5)?"haru":(m>=6&&m<=8)?"natsu":(m>=9&&m<=11)?"aki":"fuyu";
  var t=(h>=19||h<5)?"yoru":(h>=16)?"yuu":(h>=10)?"hiru":"asa";
  var el=document.querySelector('[data-key="'+s+'-'+t+'"]'); if(el) el.classList.add("is-now");
})();
</script>'''
    page = f'''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Shiki 四季 — 16 variants</title><style>{css}</style></head>
<body><main>
<h1>四季 Shiki</h1>
<p class="lead">The season sets the hue and saturation (traditional Japanese colors); the time of day sets the lightness and color temperature. Morning and day are light; evening and night are dark.<br>
Every text color has at least 4.5:1 contrast against the background (WCAG AA); comments are kept subdued at about 3.2–3.6:1. The outlined card is the variant for the current season and time of day.</p>
<div class="legend">{legend}</div>
<div class="heads"><span>Morning asa · 5–10h</span><span>Day hiru · 10–16h</span><span>Evening yuu · 16–19h</span><span>Night yoru · 19–5h</span></div>
{''.join(rows)}
<footer>Each card: editor (line {CURSOR_LINE} = cursor line, lines {SELECTION_LINES[0]}–{SELECTION_LINES[-1]} = selection), status line, 16 terminal colors (top row 0–7, bottom row 8–15) and the 8 accents with their traditional color names (hover for the Japanese name and hex code).<br>
Seasons: Mar–May spring / Jun–Aug summer / Sep–Nov autumn / Dec–Feb winter.</footer>
</main>{js}</body></html>'''
    (ROOT / 'assets/preview.html').write_text(page, encoding='utf-8')


if __name__ == '__main__':
    build(); print('ok')
