"""palette.py の16パレットから各エディタ・ターミナル用のテーマを書き出す。

    python3 gen.py            # ../dist 以下に全ターゲットを生成
"""
import json, os, pathlib, shutil
from palette import all_palettes, hex2rgb, SEASONS, TIMES

ROOT = pathlib.Path(__file__).resolve().parent.parent
DIST = ROOT / 'dist'
PALS = all_palettes()
ANSI_NAMES = ['black', 'red', 'green', 'yellow', 'blue', 'magenta', 'cyan', 'white']


def w(path, text):
    path = DIST / path
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding='utf-8')


# ---------------------------------------------------------------- Neovim
def gen_neovim():
    base = 'nvim/shiki.nvim'
    keys = ['bg', 'bg_dim', 'bg_line', 'bg_alt', 'border', 'fg', 'fg_dim', 'comment', 'linenr', 'sig', 'sel',
            'search', 'diff_add', 'diff_change', 'diff_delete', 'diff_text',
            'red', 'orange', 'yellow', 'green', 'cyan', 'blue', 'purple', 'pink']
    lines = ['-- このファイルは build/gen.py が自動生成します。直接編集しないでください。', 'return {']
    for k, p in PALS.items():
        s, t = p['season'], p['time']
        lines.append(f'  ["{k}"] = {{')
        lines.append(f'    season = "{s}", time = "{t}", appearance = "{p["appearance"]}",')
        for key in keys:
            lines.append(f'    {key} = "{p[key]}",')
        lines.append('    ansi = { ' + ', '.join(f'"{c}"' for c in p['ansi']) + ' },')
        lines.append('  },')
    lines.append('}')
    w(f'{base}/lua/shiki/palettes.lua', '\n'.join(lines) + '\n')
    for k in PALS:
        s, t = k.split('-')
        w(f'{base}/colors/shiki-{k}.lua', f'require("shiki").load("{s}", "{t}")\n')
    w(f'{base}/colors/shiki.lua', 'require("shiki").load()\n')
    shutil.copy(ROOT / 'build/templates/init.lua', DIST / base / 'lua/shiki/init.lua')
    w(f'{base}/lua/lualine/themes/shiki.lua', (ROOT / 'build/templates/lualine.lua').read_text())


# ---------------------------------------------------------------- VS Code
def a(hexc, alpha):   # #RRGGBB + alpha (0..1)
    return hexc + f'{round(alpha * 255):02X}'


def vscode_theme(p):
    light = p['appearance'] == 'light'
    ansi = dict(zip(ANSI_NAMES, p['ansi'][:8]))
    bansi = dict(zip(ANSI_NAMES, p['ansi'][8:]))
    colors = {
        'foreground': p['fg'], 'focusBorder': a(p['sig'], .6), 'selection.background': a(p['sig'], .35),
        'widget.shadow': '#00000030' if light else '#00000080', 'textLink.foreground': p['blue'],
        'textLink.activeForeground': p['sig'], 'icon.foreground': p['fg_dim'], 'errorForeground': p['red'],
        'descriptionForeground': p['fg_dim'], 'disabledForeground': p['comment'],
        # editor
        'editor.background': p['bg'], 'editor.foreground': p['fg'],
        'editorCursor.foreground': p['sig'], 'editorCursor.background': p['bg'],
        'editor.selectionBackground': a(p['sig'], .28 if light else .32),
        'editor.inactiveSelectionBackground': a(p['sig'], .14),
        'editor.selectionHighlightBackground': a(p['sig'], .14),
        'editor.wordHighlightBackground': a(p['blue'], .14), 'editor.wordHighlightStrongBackground': a(p['blue'], .22),
        'editor.findMatchBackground': a(p['yellow'], .55 if light else .45),
        'editor.findMatchHighlightBackground': a(p['yellow'], .25),
        'editor.findRangeHighlightBackground': a(p['sig'], .08),
        'editor.lineHighlightBackground': p['bg_line'], 'editor.lineHighlightBorder': '#00000000',
        'editor.rangeHighlightBackground': a(p['sig'], .08),
        'editorLineNumber.foreground': p['linenr'], 'editorLineNumber.activeForeground': p['sig'],
        'editorIndentGuide.background1': a(p['linenr'], .35), 'editorIndentGuide.activeBackground1': p['linenr'],
        'editorWhitespace.foreground': a(p['linenr'], .6), 'editorRuler.foreground': p['bg_alt'],
        'editorBracketMatch.background': a(p['sig'], .18), 'editorBracketMatch.border': a(p['sig'], .7),
        'editorBracketHighlight.foreground1': p['purple'], 'editorBracketHighlight.foreground2': p['blue'],
        'editorBracketHighlight.foreground3': p['cyan'], 'editorBracketHighlight.foreground4': p['orange'],
        'editorBracketHighlight.foreground5': p['pink'], 'editorBracketHighlight.foreground6': p['green'],
        'editorBracketHighlight.unexpectedBracket.foreground': p['red'],
        'editorCodeLens.foreground': p['comment'], 'editorInlayHint.foreground': p['comment'],
        'editorInlayHint.background': a(p['bg_alt'], .6),
        'editorError.foreground': p['red'], 'editorWarning.foreground': p['yellow'],
        'editorInfo.foreground': p['blue'], 'editorHint.foreground': p['cyan'],
        'editorGutter.addedBackground': p['green'], 'editorGutter.modifiedBackground': p['yellow'],
        'editorGutter.deletedBackground': p['red'],
        'editorOverviewRuler.border': '#00000000',
        'editorOverviewRuler.errorForeground': p['red'], 'editorOverviewRuler.warningForeground': p['yellow'],
        'editorOverviewRuler.findMatchForeground': p['yellow'],
        'editorWidget.background': p['bg_dim'], 'editorWidget.border': p['border'],
        'editorSuggestWidget.background': p['bg_dim'], 'editorSuggestWidget.border': p['border'],
        'editorSuggestWidget.selectedBackground': p['sel'], 'editorSuggestWidget.highlightForeground': p['sig'],
        'editorHoverWidget.background': p['bg_dim'], 'editorHoverWidget.border': p['border'],
        'peekView.border': p['sig'], 'peekViewEditor.background': p['bg_dim'],
        'peekViewResult.background': p['bg_dim'], 'peekViewTitle.background': p['bg_alt'],
        'peekViewEditor.matchHighlightBackground': a(p['yellow'], .3),
        'peekViewResult.matchHighlightBackground': a(p['yellow'], .3),
        'diffEditor.insertedTextBackground': a(p['green'], .18), 'diffEditor.removedTextBackground': a(p['red'], .18),
        'diffEditor.insertedLineBackground': a(p['green'], .10), 'diffEditor.removedLineBackground': a(p['red'], .10),
        'merge.currentHeaderBackground': a(p['green'], .4), 'merge.incomingHeaderBackground': a(p['blue'], .4),
        'minimap.findMatchHighlight': p['yellow'], 'minimap.selectionHighlight': a(p['sig'], .5),
        'minimapGutter.addedBackground': p['green'], 'minimapGutter.modifiedBackground': p['yellow'],
        'minimapGutter.deletedBackground': p['red'],
        # workbench
        'activityBar.background': p['bg_dim'], 'activityBar.foreground': p['fg'],
        'activityBar.inactiveForeground': p['comment'], 'activityBar.border': p['bg_dim'],
        'activityBar.activeBorder': p['sig'], 'activityBarBadge.background': p['sig'],
        'activityBarBadge.foreground': p['bg'],
        'sideBar.background': p['bg_dim'], 'sideBar.foreground': p['fg_dim'], 'sideBar.border': p['bg_dim'],
        'sideBarTitle.foreground': p['fg'], 'sideBarSectionHeader.background': p['bg_dim'],
        'sideBarSectionHeader.foreground': p['fg'], 'sideBarSectionHeader.border': p['bg_alt'],
        'list.activeSelectionBackground': p['sel'], 'list.activeSelectionForeground': p['fg'],
        'list.inactiveSelectionBackground': p['bg_alt'], 'list.inactiveSelectionForeground': p['fg'],
        'list.hoverBackground': p['bg_line'], 'list.hoverForeground': p['fg'],
        'list.focusOutline': a(p['sig'], .6), 'list.highlightForeground': p['sig'],
        'list.errorForeground': p['red'], 'list.warningForeground': p['yellow'],
        'tree.indentGuidesStroke': p['linenr'],
        'editorGroup.border': p['bg_alt'], 'editorGroupHeader.tabsBackground': p['bg_dim'],
        'editorGroupHeader.tabsBorder': p['bg_dim'],
        'tab.activeBackground': p['bg'], 'tab.activeForeground': p['fg'], 'tab.activeBorderTop': p['sig'],
        'tab.activeBorder': p['bg'],
        'tab.inactiveBackground': p['bg_dim'], 'tab.inactiveForeground': p['comment'], 'tab.border': p['bg_dim'],
        'tab.hoverBackground': p['bg_line'], 'tab.unfocusedActiveForeground': p['fg_dim'],
        'breadcrumb.foreground': p['comment'], 'breadcrumb.focusForeground': p['fg'],
        'breadcrumb.activeSelectionForeground': p['sig'], 'breadcrumbPicker.background': p['bg_dim'],
        'titleBar.activeBackground': p['bg_dim'], 'titleBar.activeForeground': p['fg_dim'],
        'titleBar.inactiveBackground': p['bg_dim'], 'titleBar.inactiveForeground': p['comment'],
        'titleBar.border': p['bg_dim'],
        'statusBar.background': p['bg_alt'], 'statusBar.foreground': p['fg_dim'], 'statusBar.border': p['bg_alt'],
        'statusBar.noFolderBackground': p['bg_alt'], 'statusBar.debuggingBackground': p['orange'],
        'statusBar.debuggingForeground': p['bg'], 'statusBarItem.remoteBackground': p['sig'],
        'statusBarItem.remoteForeground': p['bg'], 'statusBarItem.hoverBackground': p['bg_line'],
        'panel.background': p['bg_dim'], 'panel.border': p['bg_alt'],
        'panelTitle.activeForeground': p['fg'], 'panelTitle.inactiveForeground': p['comment'],
        'panelTitle.activeBorder': p['sig'],
        'input.background': p['bg'], 'input.foreground': p['fg'], 'input.border': p['border'],
        'input.placeholderForeground': p['comment'], 'inputOption.activeBorder': p['sig'],
        'inputOption.activeBackground': a(p['sig'], .2),
        'inputValidation.errorBorder': p['red'], 'inputValidation.warningBorder': p['yellow'],
        'dropdown.background': p['bg_dim'], 'dropdown.foreground': p['fg'], 'dropdown.border': p['border'],
        'button.background': p['sig'], 'button.foreground': p['bg'], 'button.hoverBackground': a(p['sig'], .85),
        'button.secondaryBackground': p['bg_alt'], 'button.secondaryForeground': p['fg'],
        'badge.background': p['sig'], 'badge.foreground': p['bg'],
        'progressBar.background': p['sig'],
        'scrollbarSlider.background': a(p['linenr'], .25), 'scrollbarSlider.hoverBackground': a(p['linenr'], .4),
        'scrollbarSlider.activeBackground': a(p['linenr'], .55),
        'quickInput.background': p['bg_dim'], 'quickInputList.focusBackground': p['sel'],
        'pickerGroup.foreground': p['sig'], 'pickerGroup.border': p['border'],
        'menu.background': p['bg_dim'], 'menu.foreground': p['fg'], 'menu.selectionBackground': p['sel'],
        'menu.selectionForeground': p['fg'], 'menu.separatorBackground': p['border'],
        'notifications.background': p['bg_dim'], 'notifications.border': p['border'],
        'notificationCenterHeader.background': p['bg_alt'],
        'gitDecoration.addedResourceForeground': p['green'], 'gitDecoration.untrackedResourceForeground': p['green'],
        'gitDecoration.modifiedResourceForeground': p['yellow'], 'gitDecoration.deletedResourceForeground': p['red'],
        'gitDecoration.conflictingResourceForeground': p['orange'],
        'gitDecoration.ignoredResourceForeground': p['comment'],
        'textBlockQuote.background': p['bg_dim'], 'textBlockQuote.border': p['sig'],
        'textCodeBlock.background': p['bg_dim'], 'textPreformat.foreground': p['orange'],
        # terminal
        'terminal.background': p['bg'], 'terminal.foreground': p['fg'],
        'terminalCursor.foreground': p['sig'], 'terminal.selectionBackground': a(p['sig'], .3),
    }
    for n in ANSI_NAMES:
        cap = n.capitalize()
        colors[f'terminal.ansi{cap}'] = ansi[n]
        colors[f'terminal.ansiBright{cap}'] = bansi[n]

    def tc(scope, fg, style=None):
        s = {'foreground': fg}
        if style: s['fontStyle'] = style
        return {'scope': scope, 'settings': s}

    token = [
        tc(['comment', 'punctuation.definition.comment', 'string.comment'], p['comment'], 'italic'),
        tc(['keyword', 'storage', 'storage.type', 'storage.modifier', 'keyword.control'], p['purple']),
        tc(['keyword.operator', 'punctuation.separator', 'punctuation.terminator', 'punctuation.accessor',
            'punctuation.definition', 'meta.brace', 'punctuation.section'], p['fg_dim']),
        tc(['keyword.operator.new', 'keyword.operator.expression', 'keyword.operator.logical.python',
            'keyword.operator.word'], p['purple']),
        tc(['string', 'markup.inline.raw', 'markup.raw'], p['green']),
        tc(['constant.character.escape', 'string.regexp', 'constant.other.placeholder'], p['pink']),
        tc(['constant.numeric', 'constant.language', 'constant.other', 'variable.other.constant',
            'support.constant', 'constant.character'], p['orange']),
        tc(['entity.name.function', 'support.function', 'meta.function-call entity.name.function',
            'variable.function'], p['blue']),
        tc(['entity.name.type', 'entity.name.class', 'entity.other.inherited-class', 'support.type',
            'support.class', 'entity.name.namespace', 'storage.type.class'], p['cyan']),
        tc(['variable.parameter', 'meta.parameter'], p['yellow'], 'italic'),
        tc(['variable.language', 'variable.language.this', 'variable.language.self'], p['red'], 'italic'),
        tc(['variable', 'meta.definition.variable'], p['fg']),
        tc(['variable.other.property', 'variable.other.object.property', 'support.variable.property',
            'meta.object-literal.key'], p['fg']),
        tc(['entity.name.tag', 'meta.tag'], p['red']),
        tc(['entity.other.attribute-name'], p['yellow'], 'italic'),
        tc(['meta.preprocessor', 'keyword.control.directive', 'entity.name.function.macro',
            'meta.decorator', 'entity.name.function.decorator', 'punctuation.decorator'], p['pink']),
        tc(['support.function.builtin', 'support.function.magic'], p['cyan']),
        tc(['markup.heading', 'entity.name.section'], p['sig'], 'bold'),
        tc(['markup.bold'], p['fg'], 'bold'), tc(['markup.italic'], p['fg'], 'italic'),
        tc(['markup.underline.link', 'string.other.link'], p['blue'], 'underline'),
        tc(['markup.quote'], p['comment'], 'italic'),
        tc(['markup.list punctuation.definition.list'], p['sig']),
        tc(['markup.inserted'], p['green']), tc(['markup.deleted'], p['red']), tc(['markup.changed'], p['yellow']),
        tc(['support.type.property-name.json', 'support.type.property-name'], p['blue']),
        tc(['invalid', 'invalid.illegal'], p['red'], 'underline'),
        # LaTeX
        tc(['support.function.be.latex', 'support.function.general.tex', 'keyword.control.preamble.latex',
            'support.function.section.latex'], p['purple']),
        tc(['support.class.math.block.environment.latex', 'variable.parameter.function.latex'], p['cyan']),
        tc(['constant.character.math.tex', 'support.class.math.latex'], p['orange']),
    ]
    semantic = {
        'namespace': p['cyan'], 'type': p['cyan'], 'class': p['cyan'], 'enum': p['cyan'], 'interface': p['cyan'],
        'struct': p['cyan'], 'typeParameter': {'foreground': p['cyan'], 'italic': True},
        'parameter': {'foreground': p['yellow'], 'italic': True}, 'variable': p['fg'],
        'variable.readonly': p['orange'], 'variable.defaultLibrary': p['red'], 'property': p['fg'],
        'enumMember': p['orange'], 'function': p['blue'], 'method': p['blue'], 'macro': p['pink'],
        'decorator': p['pink'], 'keyword': p['purple'], 'comment': {'foreground': p['comment'], 'italic': True},
        'string': p['green'], 'number': p['orange'], 'regexp': p['pink'], 'operator': p['fg_dim'],
        'selfParameter': {'foreground': p['red'], 'italic': True},
        '*.builtin': p['cyan'], 'function.defaultLibrary': p['cyan'],
    }
    return {
        '$schema': 'vscode://schemas/color-theme', 'name': f'{p["title"]} ({p["title_ja"]})',
        'type': p['appearance'], 'semanticHighlighting': True,
        'colors': colors, 'tokenColors': token, 'semanticTokenColors': semantic,
    }


def gen_vscode():
    base = 'vscode/shiki-theme'
    themes = []
    for k, p in PALS.items():
        w(f'{base}/themes/shiki-{k}.json', json.dumps(vscode_theme(p), ensure_ascii=False, indent=2))
        themes.append({'label': f'{p["title"]} ({p["title_ja"]})',
                       'uiTheme': 'vs' if p['appearance'] == 'light' else 'vs-dark',
                       'path': f'./themes/shiki-{k}.json'})
    pkg = {
        'name': 'shiki-theme', 'displayName': 'Shiki 四季',
        'description': '日本の伝統色をもとにした、四季 × 朝・昼・夕・夜の16種のカラーテーマ',
        'version': '0.1.0', 'publisher': 'shiki-local', 'license': 'MIT',
        'engines': {'vscode': '^1.70.0'}, 'categories': ['Themes'],
        'repository': {'type': 'git', 'url': 'https://example.invalid/shiki'},
        'contributes': {'themes': themes},
    }
    w(f'{base}/package.json', json.dumps(pkg, ensure_ascii=False, indent=2))
    w(f'{base}/LICENSE', 'MIT License\n')
    w(f'{base}/README.md', '# Shiki 四季\n\n四季 × 朝・昼・夕・夜の16種のカラーテーマ。\n')


# ---------------------------------------------------------------- terminals
def gen_terminals():
    wt = []
    for k, p in PALS.items():
        n = f'shiki-{k}'
        A = p['ansi']
        # kitty
        kitty = [f'# {p["title"]} ({p["title_ja"]})', f'foreground {p["fg"]}', f'background {p["bg"]}',
                 f'selection_foreground none', f'selection_background {p["sel"]}',
                 f'cursor {p["sig"]}', f'cursor_text_color {p["bg"]}', f'url_color {p["blue"]}',
                 f'active_border_color {p["sig"]}', f'inactive_border_color {p["border"]}',
                 f'active_tab_foreground {p["fg"]}', f'active_tab_background {p["bg"]}',
                 f'inactive_tab_foreground {p["comment"]}', f'inactive_tab_background {p["bg_dim"]}',
                 f'tab_bar_background {p["bg_dim"]}', f'mark1_background {p["sig"]}']
        kitty += [f'color{i} {c}' for i, c in enumerate(A)]
        w(f'terminal/kitty/{n}.conf', '\n'.join(kitty) + '\n')
        # Alacritty
        def tbl(cols):
            return '\n'.join(f'{nm} = "{c}"' for nm, c in zip(ANSI_NAMES, cols))
        ala = (f'# {p["title"]} ({p["title_ja"]})\n[colors.primary]\nbackground = "{p["bg"]}"\nforeground = "{p["fg"]}"\n\n'
               f'[colors.cursor]\ncursor = "{p["sig"]}"\ntext = "{p["bg"]}"\n\n'
               f'[colors.selection]\nbackground = "{p["sel"]}"\ntext = "CellForeground"\n\n'
               f'[colors.normal]\n{tbl(A[:8])}\n\n[colors.bright]\n{tbl(A[8:])}\n')
        w(f'terminal/alacritty/{n}.toml', ala)
        # WezTerm
        q = lambda cs: '[' + ', '.join(f'"{c}"' for c in cs) + ']'
        wez = (f'[colors]\nforeground = "{p["fg"]}"\nbackground = "{p["bg"]}"\ncursor_bg = "{p["sig"]}"\n'
               f'cursor_fg = "{p["bg"]}"\ncursor_border = "{p["sig"]}"\nselection_bg = "{p["sel"]}"\n'
               f'selection_fg = "{p["fg"]}"\nscrollbar_thumb = "{p["border"]}"\nsplit = "{p["border"]}"\n'
               f'ansi = {q(A[:8])}\nbrights = {q(A[8:])}\n\n'
               f'[colors.tab_bar]\nbackground = "{p["bg_dim"]}"\n\n'
               f'[metadata]\nname = "{n}"\norigin_url = "shiki"\n')
        w(f'terminal/wezterm/{n}.toml', wez)
        # Ghostty
        gh = [f'# {p["title"]} ({p["title_ja"]})'] + [f'palette = {i}={c}' for i, c in enumerate(A)]
        gh += [f'background = {p["bg"]}', f'foreground = {p["fg"]}', f'cursor-color = {p["sig"]}',
               f'cursor-text = {p["bg"]}', f'selection-background = {p["sel"]}', f'selection-foreground = {p["fg"]}']
        w(f'terminal/ghostty/{n}', '\n'.join(gh) + '\n')
        # Windows Terminal
        wtn = ['black', 'red', 'green', 'yellow', 'blue', 'purple', 'cyan', 'white']
        s = {'name': n, 'background': p['bg'], 'foreground': p['fg'], 'cursorColor': p['sig'],
             'selectionBackground': p['sel']}
        for i, nm in enumerate(wtn):
            s[nm] = A[i]
            s['bright' + nm.capitalize()] = A[8 + i]
        wt.append(s)
        # iTerm2
        def entry(key, hx):
            r, g, b = hex2rgb(hx)
            return (f'\t<key>{key}</key>\n\t<dict>\n\t\t<key>Alpha Component</key>\n\t\t<real>1</real>\n'
                    f'\t\t<key>Blue Component</key>\n\t\t<real>{b:.6f}</real>\n'
                    f'\t\t<key>Color Space</key>\n\t\t<string>sRGB</string>\n'
                    f'\t\t<key>Green Component</key>\n\t\t<real>{g:.6f}</real>\n'
                    f'\t\t<key>Red Component</key>\n\t\t<real>{r:.6f}</real>\n\t</dict>\n')
        ents = [entry(f'Ansi {i} Color', c) for i, c in enumerate(A)]
        ents += [entry('Background Color', p['bg']), entry('Foreground Color', p['fg']),
                 entry('Bold Color', p['fg']), entry('Cursor Color', p['sig']),
                 entry('Cursor Text Color', p['bg']), entry('Selection Color', p['sel']),
                 entry('Selected Text Color', p['fg']), entry('Link Color', p['blue'])]
        it = ('<?xml version="1.0" encoding="UTF-8"?>\n<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" '
              '"http://www.apple.com/DTDs/PropertyList-1.0.dtd">\n<plist version="1.0">\n<dict>\n'
              + ''.join(ents) + '</dict>\n</plist>\n')
        w(f'terminal/iterm2/{n}.itermcolors', it)
    w('terminal/windows-terminal/shiki-schemes.json', json.dumps({'schemes': wt}, indent=2))
    shutil.copy(ROOT / 'build/templates/shiki-now', DIST / 'terminal/shiki-now')
    os.chmod(DIST / 'terminal/shiki-now', 0o755)
    w('terminal/wezterm/wezterm-auto.lua', (ROOT / 'build/templates/wezterm-auto.lua').read_text())


def gen_json():
    out = {k: {kk: vv for kk, vv in p.items()} for k, p in PALS.items()}
    w('palettes.json', json.dumps(out, ensure_ascii=False, indent=2))


if __name__ == '__main__':
    if DIST.exists():
        shutil.rmtree(DIST)
    gen_json(); gen_neovim(); gen_vscode(); gen_terminals()
    w('README.md', (ROOT / 'build/templates/README.md').read_text())
    print('generated ->', DIST)
