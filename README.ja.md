# 四季 Shiki — 四季 × 朝・昼・夕・夜 の16種カラースキーム

[English](README.md) | **日本語**

季節が**色相と彩度**（日本の伝統色）を、時間帯が**明るさと色温度**を決めます。

| 時間帯 | 時刻 | 見え方 |
|---|---|---|
| 朝 `asa` | 5–10時 | ライト・やや濃いめ |
| 昼 `hiru` | 10–16時 | ライト・最も明るい |
| 夕 `yuu` | 16–19時 | ダーク・やや明るめ |
| 夜 `yoru` | 19–5時 | ダーク・最も暗い |

季節（春 `haru` 3–5月、夏 `natsu` 6–8月、秋 `aki` 9–11月、冬 `fuyu` 12–2月）は色相を決めます。アクセントの色と背景の色味は、その季節の伝統色から取っています。

名前は `shiki-<季節>-<時間帯>` の形です（例: `shiki-aki-yuu`）。

- 文字色（アクセント8色）はすべて、背景とのコントラスト比 4.5:1 以上（WCAG AA）
- コメントは控えめに 3.2:1（ライト）または 3.6:1（ダーク）
- 色の役割は16種すべてで共通です：紫＝キーワード、青＝関数、緑＝文字列、橙＝数値・定数、青緑＝型、桃＝デコレータ・特殊、黄＝引数、赤＝self・エラー
- アクセントの色相は、その季節の月の伝統色から取っています（例: 秋は 紅葉色・柿色・黄金色・木賊色・み空色・竜胆色・萩色）。8色の見分けがつくよう、必要な分だけ色相を調整しています
- 季節を象徴する色（春＝躑躅色、夏＝露草色、秋＝紅葉色、冬＝白群）は、カーソル・行番号・モード表示・選択範囲に使っています

<!-- traditional-colors:start -->
<details>
<summary>使用した伝統色と、実装時の調整量</summary>

アクセントは伝統色の**色相だけ**を借り、明るさと鮮やかさは時間帯ごとに、どの色も背景とのコントラスト比 4.5:1 以上になるよう決めています。「ずらし量」は、8色の見分けがつくよう（ΔE 5 以上）色相を動かした量です。★は季節を象徴する色で、動かしません。「昼」「夜」は実装後の色です。出典: W = Wikipedia「日本の色の一覧」、cd = 和色大辞典（colordic.org）、u = 作者による指定。月は 543life.com「日本の色」の各月のリストです。

**春 Spring**

| 役割 | 伝統色 | カラーコード | 出典 | 色相 | ずらし量 | 昼 | 夜 |
|---|---|---|---|---|---|---|---|
| 赤 | 緋色 Hiiro | `#E54848` | W · 4月 | 25° | -6° | `#A03741` | `#D78C96` |
| 橙 | 黄丹 Ouni | `#F47A55` | W · 4月 | 38° | +8° | `#A24713` | `#E09A86` |
| 黄 | 菜の花色 Nanohana | `#FCD900` | W · 3月 | 97° | — | `#816E00` | `#CDCB8E` |
| 緑 | 若緑 Wakamidori | `#A5CD89` | W · 3月 | 133° | — | `#4C7727` | `#93BB8B` |
| 青緑 | 水浅葱 Mizuasagi | `#8CD2BC` | W · 5月 | 173° | — | `#007B63` | `#79C5B4` |
| 青 | 勿忘草色 Wasurenagusa | `#9CC5E6` | W · 5月 | 243° | — | `#106FA8` | `#82B4DD` |
| 紫 | 藤色 Fuji | `#AFB4DB` | W · 5月 | 279° | — | `#5558AB` | `#9BA3DE` |
| ★ 桃 | 躑躅色 Tsutsuji | `#E02C87` | u · 4月 | 356° | — | `#A65C79` | `#E4AFC7` |

**夏 Summer**

| 役割 | 伝統色 | カラーコード | 出典 | 色相 | ずらし量 | 昼 | 夜 |
|---|---|---|---|---|---|---|---|
| 赤 | 紅色 Beni | `#C22047` | W · 7月 | 15° | — | `#AF193E` | `#E48396` |
| 橙 | 萱草色 Kanzo | `#F8B862` | W · 7月 | 73° | -5° | `#905700` | `#E69A60` |
| 黄 | 向日葵色 Himawari | `#FCC800` | W · 8月 | 90° | +5° | `#836D00` | `#D2CB78` |
| 緑 | 笹色 Sasa | `#396122` | u · 7月 | 136° | — | `#3B7B00` | `#85BF82` |
| 青緑 | 浅葱色 Asagi | `#00A4AC` | W · 6月 | 201° | — | `#00787E` | `#53C8D3` |
| ★ 青 | 露草色 Tsuyukusa | `#21A0DB` | W · 8月 | 236° | — | `#0072A0` | `#68B8E8` |
| 紫 | 江戸紫 Edomurasaki | `#745399` | W · 8月 | 304° | — | `#7A42B0` | `#B596E3` |
| 桃 | 撫子色 Nadeshiko | `#F6ADC6` | W · 8月 | 357° | — | `#B35178` | `#EEA9C8` |

**秋 Autumn**

| 役割 | 伝統色 | カラーコード | 出典 | 色相 | ずらし量 | 昼 | 夜 |
|---|---|---|---|---|---|---|---|
| ★ 赤 | 紅葉色 Momiji | `#E2421F` | u · 11月 | 34° | — | `#A6331A` | `#DE8B83` |
| 橙 | 柿色 Kaki | `#ED6D3D` | W · 10月 | 40° | +18° | `#985100` | `#E29B74` |
| 黄 | 黄金色 Kogane | `#FFD700` | W · 9月 | 95° | — | `#836D00` | `#CFCB86` |
| 緑 | 木賊色 Tokusa | `#22825D` | W · 9月 | 163° | -5° | `#007D4C` | `#75C09F` |
| 青緑 | 青磁 Seiji | — | 今の色相のまま | 185° | +5° | `#007974` | `#68C6C5` |
| 青 | み空色 Misora | `#6C9BD2` | u · 9月 | 253° | — | `#246AB4` | `#85B1E6` |
| 紫 | 竜胆色 Rindo | `#6967AB` | W · 10月 | 284° | — | `#5B53B2` | `#9EA0E4` |
| 桃 | 萩色 Hagi | `#E24F93` | u · 9月 | 355° | — | `#AB587A` | `#E8ADC8` |

**冬 Winter**

| 役割 | 伝統色 | カラーコード | 出典 | 色相 | ずらし量 | 昼 | 夜 |
|---|---|---|---|---|---|---|---|
| 赤 | 猩々緋 Shojohi | `#CE313D` | W · 2月 | 22° | +1° | `#A13738` | `#D98C91` |
| 橙 | 丹色 Ni | `#E45E32` | W · 1月 | 38° | +13° | `#9F4A00` | `#E09B80` |
| 黄 | 支子色 Kuchinashi | `#FFD768` | W · 12月 | 90° | — | `#886B00` | `#D4C98B` |
| 緑 | 常盤色 Tokiwa | `#007B43` | W · 1月 | 154° | — | `#157D47` | `#7EBE9D` |
| ★ 青緑 | 白群 Byakugun | `#83CCD2` | W · 12月 | 202° | — | `#00787F` | `#71C4CE` |
| 青 | 天藍 Tenran | `#0086CC` | u · 1月 | 243° | — | `#066FA9` | `#80B4DE` |
| 紫 | 二藍 Futaai | `#6B4978` | W · 2月 | 316° | — | `#804895` | `#BB98D0` |
| 桃 | 紅梅色 Kobai | `#E86B79` | W · 2月 | 15° | -14° | `#A95B73` | `#E6AFC3` |

**背景の色味と時間帯の色温度**

| 用途 | 伝統色 | カラーコード | 出典 | 色相 |
|---|---|---|---|---|
| 春の背景の色味 | 薄桜 | `#FDEFF2` | cd | 3° |
| 夏の背景の色味 | 白藍色 | `#D4ECEE` | u | 203° |
| 秋の背景の色味 | — | — | 暖色のまま（色相 62） | 62° |
| 冬の背景の色味 | 雪色 | `#E1EBF0` | u | 229° |
| 朝の色温度 | 東雲色 | `#F19072` | W | 38° |
| 夕の色温度 | 茜色 | `#B13546` | W | 17° |
| 夜の色温度 | 冥色 | `#355273` | u | 252° |

</details>
<!-- traditional-colors:end -->

![Shiki の16種のバリエーション](misc/preview.png)

カラーコードの表示や、いまの季節・時間帯の枠付きで見るには、`misc/preview.html` をダウンロードしてブラウザで開いてください。

---

## Neovim

このリポジトリ自体が Neovim プラグインです（lazy.nvim の例）。

```lua
{
  "shishiousan/shiki",            -- ローカルの場合は dir = "~/path/to/shiki"
  lazy = false, priority = 1000,
  config = function()
    require("shiki").setup({
      -- 省略時は既定値。季節の区切りや時刻は好みで変更可
      -- times = { asa = 5, hiru = 10, yuu = 16, yoru = 19 },
      -- seasons = { haru = {3,4,5}, natsu = {6,7,8}, aki = {9,10,11}, fuyu = {12,1,2} },
      -- auto_update = true,      -- 季節や時間帯の境目ちょうどに切り替える
      -- update_interval = 10,    -- 確認の最長間隔（分）。スリープ後などへの備え
      -- transparent = false, italic_comments = true,
      -- overrides = function(p) return { Comment = { fg = p.comment } } end,
    })
    vim.cmd.colorscheme("shiki")          -- 日時に合わせて自動選択・自動切替
    -- vim.cmd.colorscheme("shiki-aki-yuu") -- 固定する場合
  end,
}
```

- `:Shiki` で自動モードに戻り、`:Shiki fuyu yoru` で指定のテーマに固定します（補完が効きます）
- lualine は `options = { theme = "shiki" }` で使えます
- Treesitter、LSP（semantic tokens）、診断、gitsigns、telescope、nvim-tree、neo-tree、nvim-cmp、blink.cmp、which-key、indent-blankline、mini.statusline、vimtex に対応しています
- 端末内の色（`:terminal`）も同じパレットにそろえます
- 詳しくは `:help shiki@ja` を見てください（`:set helplang=ja` にすると `:help shiki` で日本語版が開きます）

## VS Code（`extras/vscode/`）

```sh
code --install-extension extras/vscode/shiki-theme-0.1.0.vsix
```

インストール後、「Preferences: Color Theme」で「Shiki …」を選びます。OSのライト／ダークに合わせて自動で切り替える場合は、settings.json に次のように書きます。

```json
"window.autoDetectColorScheme": true,
"workbench.preferredLightColorTheme": "Shiki Fuyu Hiru (四季・冬・昼)",
"workbench.preferredDarkColorTheme": "Shiki Fuyu Yoru (四季・冬・夜)"
```

（VS Code には時刻で切り替える標準機能がありません。時刻で切り替えたい場合は、Auto Time Based Theme などの拡張機能でテーマ名を指定してください。）

## ターミナル・シェル（`extras/`）

| ターミナル | 置き場所と設定 |
|---|---|
| **WezTerm** | `wezterm/*.toml` を `~/.config/wezterm/colors/` に置く → `config.color_scheme = "shiki-aki-yuu"`。日時で自動的に切り替える設定例は `wezterm/wezterm-auto.lua` |
| **kitty** | `kitty/*.conf` を `~/.config/kitty/themes/` に置く → kitty.conf に `include themes/shiki-aki-yuu.conf` |
| **Alacritty** | `alacritty/*.toml` を置く → `[general] import = ["~/.config/alacritty/shiki-aki-yuu.toml"]` |
| **Ghostty** | `ghostty/shiki-*` を `~/.config/ghostty/themes/` に置く → `theme = shiki-aki-yuu`（ライト／ダーク連動は `theme = light:shiki-fuyu-hiru,dark:shiki-fuyu-yoru`） |
| **Windows Terminal** | `windows-terminal/shiki-schemes.json` の `schemes` の中身を settings.json の `"schemes"` に追記 → プロファイルの `colorScheme` に名前を指定 |
| **iTerm2** | Settings → Profiles → Colors → Color Presets → Import で `iterm2/*.itermcolors` を読み込む |
| **Xresources** | `xresources/*.Xresources` の中身を `~/.Xresources` に追記 → `xrdb -merge ~/.Xresources` |

| ツール | 置き場所と設定 |
|---|---|
| **fish** | config.fish に `source ~/path/to/shiki/extras/fish/shiki-aki-yuu.fish` |
| **fzf** | .bashrc / .zshrc に `source ~/path/to/shiki/extras/fzf/shiki-aki-yuu.sh` |
| **tmux** | tmux.conf に `source-file ~/path/to/shiki/extras/tmux/shiki-aki-yuu.tmux` |
| **Zellij** | `zellij/*.kdl` を `~/.config/zellij/themes/` に置く → config.kdl に `theme "shiki-aki-yuu"` |

`extras/shiki-now` は、現在の日時に対応するテーマ名を出力する小さなスクリプトです。kitty などを cron や launchd から切り替えるときに使えます（使用例はスクリプト内のコメントにあります）。

---

## 色を調整する（`misc/`）

すべての色は `misc/palette.py` の設計パラメータから生成しています。

- `TRADITIONAL`: 季節ごとのアクセントの元になる伝統色（名前、カラーコード、出典）。この色の OKLCH 色相を使います
- `TINT_COLORS`、`TIME_COLORS`: 背景の色味と、時間帯の色温度（東雲色・茜色・冥色）の元になる伝統色
- `SEASONS`: 季節ごとの彩度の倍率、背景の色味の強さ、象徴する色
- `TIMES`: 時間帯ごとの背景の明度、彩度、色温度（色相を寄せる先）、ライト／ダーク
- `ACCENT_MIN_CONTRAST`、`MIN_ACCENT_DELTA_E` など: 保証するコントラスト比と色の差。似すぎたアクセントは色相を離します。どれだけ動かしたかは `python3 misc/palette.py` で表示されます

```sh
python3 misc/palette.py   # コントラスト比と色差 (ΔE_OK) の一覧を表示
python3 misc/gen.py       # colors/, lua/shiki/palettes.lua, extras/ を生成し直す
python3 misc/preview.py   # misc/preview.html を生成し直す
misc/screenshot.sh        # misc/preview.png を生成し直す (chromium と ImageMagick が必要)
(cd extras/vscode/shiki-theme && npx @vscode/vsce package -o ../shiki-theme-0.1.0.vsix)
```

`lua/shiki/init.lua`（ハイライトの定義）と `lua/lualine/themes/shiki.lua` は手で編集するファイルです。パラメータを変えて `gen.py` を実行すると、コントラスト比の条件を保ったまま、全エディタ・全ターミナル用のファイルが作り直されます。

## リポジトリの構成

```
colors/          :colorscheme で読み込まれるファイル (生成)
lua/shiki/       Neovim プラグイン本体 (init.lua) とパレット (palettes.lua, 生成)
lua/lualine/     lualine 用テーマ
doc/             :help shiki (英語: shiki.txt、日本語: shiki.jax)
extras/          ターミナル・シェル・VS Code 用のテーマ (生成)
misc/            パレット設計と生成スクリプト、プレビュー
```
