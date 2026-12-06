"""16バリエーションを並べて比較するプレビューページ (dist/preview.html) を生成する。"""
import json, pathlib, html
from palette import all_palettes, contrast, SEASONS, TIMES, ACCENTS

ROOT = pathlib.Path(__file__).resolve().parent.parent
P = all_palettes()

# (class, text) のトークン列
CODE = [
    [('cm', '# 時空間有限要素: 剛性の組み立て')],
    [('kw', 'import'), ('', ' numpy '), ('kw', 'as'), ('', ' np')],
    [],
    [('dec', '@njit'), ('', '(cache='), ('num', 'True'), ('', ')')],
    [('kw', 'def '), ('fn', 'assemble'), ('op', '('), ('par', 'K'), ('op', ', '), ('par', 'mesh'),
     ('op', ': '), ('ty', 'Mesh'), ('op', ', '), ('par', 'dt'), ('op', '='), ('num', '1.0e-3'), ('op', '):')],
    [('', '    '), ('str', '"""要素剛性を全体へ"""')],
    [('', '    '), ('kw', 'for'), ('', ' e, conn '), ('kw', 'in '), ('fn', 'enumerate'), ('op', '('),
     ('', 'mesh.elements'), ('op', '):')],
    [('', '        Ke '), ('op', '= '), ('self', 'self'), ('op', '.'), ('fn', 'stiffness'), ('op', '('),
     ('', 'e'), ('op', ', '), ('str', '"Q4"'), ('op', ') * '), ('', 'dt')],
    [('', '        K[np.'), ('fn', 'ix_'), ('op', '('), ('', 'conn, conn'), ('op', ')] += '), ('', 'Ke')],
    [('', '    '), ('kw', 'return'), ('', ' K  '), ('todo', 'TODO'), ('cm', ' 安定化項')],
]
CLS = {'cm': 'comment', 'kw': 'purple', 'fn': 'blue', 'str': 'green', 'num': 'orange', 'ty': 'cyan',
       'dec': 'pink', 'par': 'yellow', 'self': 'red', 'op': 'fg_dim'}


def code_html(p):
    out = []
    for i, line in enumerate(CODE, 1):
        cur = i == 7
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
        if i == 9:   # 選択範囲の例
            body = f'<span style="background:{p["sel"]}">{body}</span>'
        ln = f'<span class="ln" style="color:{p["sig"] if cur else p["linenr"]};{"font-weight:600" if cur else ""}">{i:>2}</span>'
        bg = f'background:{p["bg_line"]};' if cur else ''
        out.append(f'<div style="{bg}">{ln} {body}</div>')
    return ''.join(out)


def card(key, p):
    s, t = key.split('-')
    sw = ''.join(f'<i title="color{i} {c}" style="background:{c}"></i>' for i, c in enumerate(p['ansi']))
    acc = ''.join(
        f'<span class="chip"><b style="background:{p[k]}"></b>{p["accent_names"][k]}'
        f'<em>{p[k]}</em></span>' for k in ACCENTS)
    mn = min(contrast(p[k], p['bg']) for k in ACCENTS)
    return f'''
<section class="card" data-key="{key}" style="--bg:{p['bg']};--fg:{p['fg']};--dim:{p['bg_dim']};--alt:{p['bg_alt']};--bd:{p['border']};--sig:{p['sig']};--cm:{p['comment']}">
  <header><span class="t">{p['title_ja'].replace('四季・', '')}</span><span class="n">shiki-{key}</span><span class="now">いま</span></header>
  <pre>{code_html(p)}</pre>
  <div class="status"><span class="mode">NORMAL</span><span>assemble.py</span><span class="r">本文 {contrast(p['fg'], p['bg']):.1f}:1 · 色 ≥{mn:.1f}:1</span></div>
  <div class="term">{sw}</div>
  <div class="chips">{acc}</div>
</section>'''


def build():
    rows = []
    for s, S in SEASONS.items():
        cards = ''.join(card(f'{s}-{t}', P[f'{s}-{t}']) for t in TIMES)
        rows.append(f'<h2>{S["ja"]}<small>{s}</small></h2><div class="row">{cards}</div>')
    css = '''
*{box-sizing:border-box}body{margin:0;font-family:"Hiragino Sans","Noto Sans JP",system-ui,sans-serif;background:#ECEAE6;color:#2A2A2A}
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
pre{margin:0;padding:10px 0 12px;font:12px/1.62 "JetBrains Mono","Source Han Code JP",ui-monospace,Menlo,Consolas,monospace;overflow-x:auto;white-space:pre}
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
        ('#8A66C0', '紫 = キーワード'), ('#3E78C0', '青 = 関数'), ('#4E8A3A', '緑 = 文字列'),
        ('#D07A30', '橙 = 数値・定数'), ('#2A9A9A', '青緑 = 型'), ('#C85A8A', '桃 = デコレータ・特殊'),
        ('#B89A20', '黄 = 引数'), ('#C83A3A', '赤 = self・エラー')])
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
<html lang="ja"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Shiki 四季 — 16 variants</title><style>{css}</style></head>
<body><main>
<h1>四季 Shiki</h1>
<p class="lead">季節が色相と彩度（日本の伝統色）を、時間帯が明るさと色温度を決めます。朝・昼はライト、夕・夜はダークです。<br>
文字色はすべて背景とのコントラスト比 4.5:1 以上（WCAG AA）、コメントは控えめに約 3.2〜3.6:1 にしています。枠で囲まれたものが、いまの季節と時間帯に当たるテーマです。</p>
<div class="legend">{legend}</div>
<div class="heads"><span>朝 asa · 5–10時</span><span>昼 hiru · 10–16時</span><span>夕 yuu · 16–19時</span><span>夜 yoru · 19–5時</span></div>
{''.join(rows)}
<footer>各カード: エディタ（1行目のハイライト＝カーソル行、9行目＝選択範囲）、ステータスライン、端末16色（上段 0–7、下段 8–15）、アクセント8色。カードにマウスを乗せるとカラーコードが出ます。<br>
季節の区切り: 3–5月 春 / 6–8月 夏 / 9–11月 秋 / 12–2月 冬。</footer>
</main>{js}</body></html>'''
    (ROOT / 'dist/preview.html').write_text(page, encoding='utf-8')


if __name__ == '__main__':
    build(); print('ok')
