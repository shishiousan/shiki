# 四季 Shiki — 16 color schemes: four seasons × four times of day

**English** | [日本語](README.ja.md)

The season sets the **hue and saturation** (drawn from traditional Japanese colors); the time of day sets the **lightness and color temperature**.

| Time of day | Hours | Appearance |
|---|---|---|
| Morning `asa` | 5–10h | Light · slightly deeper |
| Day `hiru` | 10–16h | Light · brightest |
| Evening `yuu` | 16–19h | Dark · softer |
| Night `yoru` | 19–5h | Dark · deepest |

The season — spring `haru` (Mar–May), summer `natsu` (Jun–Aug), autumn `aki` (Sep–Nov) or winter `fuyu` (Dec–Feb) — sets the hues: the accents and the background tint come from that season's traditional colors.

Each variant is named `shiki-<season>-<time>` (e.g. `shiki-aki-yuu`).

- All eight accent (text) colors have at least 4.5:1 contrast against the background (WCAG AA)
- Comments are deliberately subdued: 3.2:1 (light) or 3.6:1 (dark)
- Color roles are the same in all 16 variants: purple = keywords, blue = functions, green = strings, orange = numbers and constants, teal = types, pink = decorators and specials, yellow = parameters, red = `self` and errors
- Each accent takes its hue from a traditional color listed for that season's months (e.g. autumn: momiji, kaki, kogane, tokusa, misora, rindo, hagi), adjusted only as far as needed to keep the eight accents distinguishable
- Each season's signature color (spring = tsutsuji azalea, summer = tsuyukusa dayflower, autumn = momiji maple leaves, winter = byakugun pale blue) is used for the cursor, line numbers, mode indicator and selection

<!-- traditional-colors:start -->
<details>
<summary>Traditional colors used, and how much each was adjusted</summary>

Accents borrow only the **hue** of each traditional color; lightness and chroma are then set per time of day so every accent keeps 4.5:1 contrast. "Shift" is how far the hue was moved to keep the eight accents distinguishable (ΔE ≥ 5); ★ marks the season's signature color, which never moves. Day and Night show the resulting colors. Sources: W = Wikipedia 日本の色の一覧, cd = 和色大辞典 (colordic.org), u = supplied by the project owner. Months refer to the 543life.com 日本の色 monthly lists.

**Spring (春)**

| Role | Traditional color | Hex | Source | Hue | Shift | Day | Night |
|---|---|---|---|---|---|---|---|
| red | 緋色 Hiiro | `#E54848` | W · Apr | 25° | -6° | `#A03741` | `#D78C96` |
| orange | 黄丹 Ouni | `#F47A55` | W · Apr | 38° | +8° | `#A24713` | `#E09A86` |
| yellow | 菜の花色 Nanohana | `#FCD900` | W · Mar | 97° | — | `#816E00` | `#CDCB8E` |
| green | 若緑 Wakamidori | `#A5CD89` | W · Mar | 133° | — | `#4C7727` | `#93BB8B` |
| teal | 水浅葱 Mizuasagi | `#8CD2BC` | W · May | 173° | — | `#007B63` | `#79C5B4` |
| blue | 勿忘草色 Wasurenagusa | `#9CC5E6` | W · May | 243° | — | `#106FA8` | `#82B4DD` |
| purple | 藤色 Fuji | `#AFB4DB` | W · May | 279° | — | `#5558AB` | `#9BA3DE` |
| ★ pink | 躑躅色 Tsutsuji | `#E02C87` | u · Apr | 356° | — | `#A65C79` | `#E4AFC7` |

**Summer (夏)**

| Role | Traditional color | Hex | Source | Hue | Shift | Day | Night |
|---|---|---|---|---|---|---|---|
| red | 紅色 Beni | `#C22047` | W · Jul | 15° | — | `#AF193E` | `#E48396` |
| orange | 萱草色 Kanzo | `#F8B862` | W · Jul | 73° | -5° | `#905700` | `#E69A60` |
| yellow | 向日葵色 Himawari | `#FCC800` | W · Aug | 90° | +5° | `#836D00` | `#D2CB78` |
| green | 笹色 Sasa | `#396122` | u · Jul | 136° | — | `#3B7B00` | `#85BF82` |
| teal | 浅葱色 Asagi | `#00A4AC` | W · Jun | 201° | — | `#00787E` | `#53C8D3` |
| ★ blue | 露草色 Tsuyukusa | `#21A0DB` | W · Aug | 236° | — | `#0072A0` | `#68B8E8` |
| purple | 江戸紫 Edomurasaki | `#745399` | W · Aug | 304° | — | `#7A42B0` | `#B596E3` |
| pink | 撫子色 Nadeshiko | `#F6ADC6` | W · Aug | 357° | — | `#B35178` | `#EEA9C8` |

**Autumn (秋)**

| Role | Traditional color | Hex | Source | Hue | Shift | Day | Night |
|---|---|---|---|---|---|---|---|
| ★ red | 紅葉色 Momiji | `#E2421F` | u · Nov | 34° | — | `#A6331A` | `#DE8B83` |
| orange | 柿色 Kaki | `#ED6D3D` | W · Oct | 40° | +18° | `#985100` | `#E29B74` |
| yellow | 黄金色 Kogane | `#FFD700` | W · Sep | 95° | — | `#836D00` | `#CFCB86` |
| green | 木賊色 Tokusa | `#22825D` | W · Sep | 163° | -5° | `#007D4C` | `#75C09F` |
| teal | 青磁 Seiji | — | kept (previous hue) | 185° | +5° | `#007974` | `#68C6C5` |
| blue | み空色 Misora | `#6C9BD2` | u · Sep | 253° | — | `#246AB4` | `#85B1E6` |
| purple | 竜胆色 Rindo | `#6967AB` | W · Oct | 284° | — | `#5B53B2` | `#9EA0E4` |
| pink | 萩色 Hagi | `#E24F93` | u · Sep | 355° | — | `#AB587A` | `#E8ADC8` |

**Winter (冬)**

| Role | Traditional color | Hex | Source | Hue | Shift | Day | Night |
|---|---|---|---|---|---|---|---|
| red | 猩々緋 Shojohi | `#CE313D` | W · Feb | 22° | +1° | `#A13738` | `#D98C91` |
| orange | 丹色 Ni | `#E45E32` | W · Jan | 38° | +13° | `#9F4A00` | `#E09B80` |
| yellow | 支子色 Kuchinashi | `#FFD768` | W · Dec | 90° | — | `#886B00` | `#D4C98B` |
| green | 常盤色 Tokiwa | `#007B43` | W · Jan | 154° | — | `#157D47` | `#7EBE9D` |
| ★ teal | 白群 Byakugun | `#83CCD2` | W · Dec | 202° | — | `#00787F` | `#71C4CE` |
| blue | 天藍 Tenran | `#0086CC` | u · Jan | 243° | — | `#066FA9` | `#80B4DE` |
| purple | 二藍 Futaai | `#6B4978` | W · Feb | 316° | — | `#804895` | `#BB98D0` |
| pink | 紅梅色 Kobai | `#E86B79` | W · Feb | 15° | -14° | `#A95B73` | `#E6AFC3` |

**Background tint and time-of-day color temperature**

| Used for | Traditional color | Hex | Source | Hue |
|---|---|---|---|---|
| Spring background tint | 薄桜 | `#FDEFF2` | cd | 3° |
| Summer background tint | 白藍色 | `#D4ECEE` | u | 203° |
| Autumn background tint | — | — | kept warm (hue 62) | 62° |
| Winter background tint | 雪色 | `#E1EBF0` | u | 229° |
| Morning color temperature | 東雲色 | `#F19072` | W | 38° |
| Evening color temperature | 茜色 | `#B13546` | W | 17° |
| Night color temperature | 冥色 | `#355273` | u | 252° |

</details>
<!-- traditional-colors:end -->

![All 16 Shiki variants](misc/preview.png)

For an interactive version (hover to see color codes; today's variant is outlined), download `misc/preview.html` and open it in a browser.

---

## Neovim

This repository is itself a Neovim plugin (lazy.nvim example):

```lua
{
  "shishiousan/shiki",            -- or, for a local copy: dir = "~/path/to/shiki"
  lazy = false, priority = 1000,
  config = function()
    require("shiki").setup({
      -- Defaults shown; adjust season boundaries and times as you like
      -- times = { asa = 5, hiru = 10, yuu = 16, yoru = 19 },
      -- seasons = { haru = {3,4,5}, natsu = {6,7,8}, aki = {9,10,11}, fuyu = {12,1,2} },
      -- auto_update = true,      -- switch exactly when the season or time of day changes
      -- update_interval = 10,    -- max minutes between checks (safety net after sleep)
      -- transparent = false, italic_comments = true,
      -- overrides = function(p) return { Comment = { fg = p.comment } } end,
    })
    vim.cmd.colorscheme("shiki")          -- pick by date and time, switch automatically
    -- vim.cmd.colorscheme("shiki-aki-yuu") -- or pin one variant
  end,
}
```

- `:Shiki` returns to automatic mode; `:Shiki fuyu yoru` pins a variant (with completion)
- For lualine, use `options = { theme = "shiki" }`
- Supports Treesitter, LSP (semantic tokens), diagnostics, gitsigns, telescope, nvim-tree, neo-tree, nvim-cmp, blink.cmp, which-key, indent-blankline, mini.statusline and vimtex
- `:terminal` colors use the same palette
- See `:help shiki` for details (Japanese: `:help shiki@ja`)

## VS Code (`extras/vscode/`)

```sh
code --install-extension extras/vscode/shiki-theme-0.1.0.vsix
```

After installing, choose "Shiki …" in "Preferences: Color Theme". To follow the OS light/dark setting, add this to settings.json:

```json
"window.autoDetectColorScheme": true,
"workbench.preferredLightColorTheme": "Shiki Fuyu Hiru (四季・冬・昼)",
"workbench.preferredDarkColorTheme": "Shiki Fuyu Yoru (四季・冬・夜)"
```

(VS Code can't switch themes by time of day on its own. For that, use an extension such as Auto Time Based Theme and give it the theme names.)

## Terminals and shells (`extras/`)

| Terminal | Where to put it and how to enable it |
|---|---|
| **WezTerm** | Put `wezterm/*.toml` in `~/.config/wezterm/colors/` → `config.color_scheme = "shiki-aki-yuu"`. For automatic switching by date and time, see `wezterm/wezterm-auto.lua` |
| **kitty** | Put `kitty/*.conf` in `~/.config/kitty/themes/` → add `include themes/shiki-aki-yuu.conf` to kitty.conf |
| **Alacritty** | Put `alacritty/*.toml` somewhere → `[general] import = ["~/.config/alacritty/shiki-aki-yuu.toml"]` |
| **Ghostty** | Put `ghostty/shiki-*` in `~/.config/ghostty/themes/` → `theme = shiki-aki-yuu` (follow OS light/dark with `theme = light:shiki-fuyu-hiru,dark:shiki-fuyu-yoru`) |
| **Windows Terminal** | Add the entries under `schemes` in `windows-terminal/shiki-schemes.json` to `"schemes"` in settings.json → set the profile's `colorScheme` to a name |
| **iTerm2** | Settings → Profiles → Colors → Color Presets → Import, and load `iterm2/*.itermcolors` |
| **Xresources** | Append the contents of `xresources/*.Xresources` to `~/.Xresources` → `xrdb -merge ~/.Xresources` |

| Tool | How to enable it |
|---|---|
| **fish** | In config.fish: `source ~/path/to/shiki/extras/fish/shiki-aki-yuu.fish` |
| **fzf** | In .bashrc / .zshrc: `source ~/path/to/shiki/extras/fzf/shiki-aki-yuu.sh` |
| **tmux** | In tmux.conf: `source-file ~/path/to/shiki/extras/tmux/shiki-aki-yuu.tmux` |
| **Zellij** | Put `zellij/*.kdl` in `~/.config/zellij/themes/` → `theme "shiki-aki-yuu"` in config.kdl |

`extras/shiki-now` is a small script that prints the variant name for the current date and time. Use it to switch kitty and other terminals from cron or launchd (examples are in the script's comments).

---

## Tuning the colors (`misc/`)

Every color is generated from the design parameters in `misc/palette.py`:

- `TRADITIONAL`: the traditional color behind each accent of each season (name, hex and source); accents use its OKLCH hue
- `TINT_COLORS`, `TIME_COLORS`: traditional colors for each season's background tint and each time of day's color temperature (東雲色, 茜色, 冥色)
- `SEASONS`: saturation multiplier, background tint strength and signature accent of each season
- `TIMES`: each time of day's background lightness, saturation, color temperature (the hue it leans toward) and light/dark
- `ACCENT_MIN_CONTRAST`, `MIN_ACCENT_DELTA_E` and friends: the contrast ratios and accent separation that are guaranteed. If two accents come out too similar, their hues are pushed apart; `python3 misc/palette.py` shows how far each one moved

```sh
python3 misc/palette.py   # print contrast ratios and color differences (ΔE_OK)
python3 misc/gen.py       # regenerate colors/, lua/shiki/palettes.lua and extras/
python3 misc/preview.py   # regenerate misc/preview.html
misc/screenshot.sh        # regenerate misc/preview.png (needs chromium and ImageMagick)
(cd extras/vscode/shiki-theme && npx @vscode/vsce package -o ../shiki-theme-0.1.0.vsix)
```

`lua/shiki/init.lua` (the highlight definitions) and `lua/lualine/themes/shiki.lua` are edited by hand. Change the parameters and run `gen.py`, and the files for every editor and terminal are rebuilt while still meeting the contrast requirements.

## Repository layout

```
colors/          files loaded by :colorscheme (generated)
lua/shiki/       the Neovim plugin (init.lua) and palettes (palettes.lua, generated)
lua/lualine/     lualine theme
doc/             :help shiki (English: shiki.txt, Japanese: shiki.jax)
extras/          themes for terminals, shells and VS Code (generated)
misc/            palette design, generator scripts and preview
```

## License

MIT
