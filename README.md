# 四季 Shiki — 16 color schemes: four seasons × four times of day

**English** | [日本語](README.ja.md)

> [!NOTE]
> Shiki is a personal hobby project, not a carefully engineered one. Much of it — the palette generator, the Neovim plugin, the terminal and editor themes, and this README — was made with a lot of help from [Claude](https://claude.ai), Anthropic's AI assistant. Expect rough edges; issues and suggestions are welcome.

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

Accents borrow only the **hue** of each traditional color; lightness and chroma are then set per time of day so every accent keeps 4.5:1 contrast. "Shift" is how far the hue was moved to keep the eight accents distinguishable (ΔE ≥ 5); ★ marks the season's signature color, which never moves. Day and Night show the resulting colors. In each wheel the angle is the hue (0° at the top, clockwise); the dotted ring holds the traditional colors (dashed arcs show hue shifts) and the inner bands are the morning, day, evening and night variants with their actual accent colors.

**Spring (春)**

<img src="assets/wheel-haru-en.svg" width="520" alt="Spring hue wheel">

| Role | Traditional color | Hex | Hue | Shift | Day | Night |
|---|---|---|---|---|---|---|
| red | 苺色 Ichigo | `#BB5561` | 15° | — | `#95424C` | `#DC8998` |
| orange | 黄丹 Ouni | `#F47A55` | 38° | — | `#A8401E` | `#F58C7D` |
| yellow | 菜の花色 Nanohana | `#FCD900` | 97° | — | `#816E00` | `#D3CD4A` |
| green | 青柳 Aoyagi | `#7BAA17` | 127° | — | `#54760C` | `#82C35D` |
| teal | 水浅葱 Mizuasagi | `#8CD2BC` | 173° | — | `#4A7366` | `#82C3B4` |
| blue | 勿忘草色 Wasurenagusa | `#9CC5E6` | 243° | -2° | `#406E8F` | `#7DB5DF` |
| purple | 藤色 Fuji | `#AFB4DB` | 279° | +2° | `#5855B1` | `#9FA3D3` |
| ★ pink | 躑躅色 Tsutsuji | `#E02C87` | 356° | — | `#CD277B` | `#F9A2CB` |

**Summer (夏)**

<img src="assets/wheel-natsu-en.svg" width="520" alt="Summer hue wheel">

| Role | Traditional color | Hex | Hue | Shift | Day | Night |
|---|---|---|---|---|---|---|
| red | 紅色 Beni | `#C22047` | 15° | — | `#AE1C3F` | `#F17993` |
| orange | 赤支子 Akakuchinashi | `#F2934E` | 54° | — | `#935424` | `#F29164` |
| yellow | 向日葵色 Himawari | `#FCC800` | 90° | — | `#886B00` | `#DFC943` |
| green | 笹色 Sasa | `#396122` | 136° | — | `#48782C` | `#6FC66C` |
| teal | 浅葱色 Asagi | `#00A4AC` | 201° | — | `#00787E` | `#00CCDB` |
| ★ blue | 露草色 Tsuyukusa | `#21A0DB` | 236° | — | `#14719C` | `#43BAFA` |
| purple | 江戸紫 Edomurasaki | `#745399` | 304° | — | `#725099` | `#B09DD0` |
| pink | 撫子色 Nadeshiko | `#F6ADC6` | 357° | — | `#C83479` | `#F5A5C9` |

**Autumn (秋)**

<img src="assets/wheel-aki-en.svg" width="520" alt="Autumn hue wheel">

| Role | Traditional color | Hex | Hue | Shift | Day | Night |
|---|---|---|---|---|---|---|
| ★ red | 紅葉色 Momiji | `#E2421F` | 34° | — | `#A92F14` | `#F47B73` |
| orange | 洒落柿 Sharegaki | `#F7BD8F` | 60° | — | `#905622` | `#F39258` |
| yellow | 黄金色 Kogane | `#FFD700` | 95° | — | `#836D00` | `#D6CC48` |
| green | 木賊色 Tokusa | `#22825D` | 163° | — | `#207B58` | `#3AC99E` |
| teal | 錆納戸色 Sabinando | `#406F79` | 213° | — | `#41717C` | `#74C2D5` |
| blue | 呉須色 Gosu | `#00496D` | 239° | — | `#0070A5` | `#48B8FF` |
| purple | 竜胆色 Rindo | `#6967AB` | 284° | — | `#5B56AB` | `#A1A3D0` |
| pink | 萩色 Hagi | `#E24F93` | 355° | — | `#BF427C` | `#F0A8CA` |

**Winter (冬)**

<img src="assets/wheel-fuyu-en.svg" width="520" alt="Winter hue wheel">

| Role | Traditional color | Hex | Hue | Shift | Day | Night |
|---|---|---|---|---|---|---|
| red | 今様色 Imayo | `#D0576B` | 13° | — | `#993E4D` | `#E1859A` |
| orange | 丹色 Ni | `#E45E32` | 38° | — | `#A64222` | `#F38E7E` |
| yellow | 支子色 Kuchinashi | `#FFD768` | 90° | — | `#886B00` | `#DFC943` |
| green | 常盤色 Tokiwa | `#007B43` | 154° | — | `#007E45` | `#3ACA8E` |
| ★ teal | 白群 Byakugun | `#83CCD2` | 202° | — | `#477175` | `#7CC2CA` |
| blue | 天藍 Tenran | `#0086CC` | 243° | — | `#006FAA` | `#54B7FF` |
| purple | 二藍 Futaai | `#6B4978` | 316° | — | `#7C4E8D` | `#BB97D0` |
| pink | 紅梅色 Kobai | `#E86B79` | 15° | — | `#C64156` | `#F0ABB6` |

**Background tint and time-of-day color temperature**

| Used for | Traditional color | Hex | Hue |
|---|---|---|---|
| Spring background tint | 薄桜 | `#FDEFF2` | 3° |
| Summer background tint | 白藍色 | `#D4ECEE` | 203° |
| Autumn background tint | 洒落柿 | `#F7BD8F` | 60° |
| Winter background tint | 雪色 | `#E1EBF0` | 229° |
| Morning color temperature | 東雲色 | `#F19072` | 38° |
| Evening color temperature | 茜色 | `#B13546` | 17° |
| Night color temperature | 冥色 | `#355273` | 252° |

</details>
<!-- traditional-colors:end -->

![All 16 Shiki variants](assets/preview.png)

For an interactive version (hover to see color codes; today's variant is outlined), download `assets/preview.html` and open it in a browser.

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
      -- transparent = false,     -- true, or e.g. { floats = false }
      -- italic_comments = true,
      -- overrides = function(p) return { Comment = { fg = p.comment } } end,
    })
    vim.cmd.colorscheme("shiki")          -- pick by date and time, switch automatically
    -- vim.cmd.colorscheme("shiki-aki-yuu") -- or pin one variant
  end,
}
```

- `:Shiki` returns to automatic mode; `:Shiki fuyu yoru` pins a variant (with completion)
- `transparent = true` leaves the backgrounds of the editor, floats, sidebars and statusline unset; `transparent = { floats = false }` keeps some of them, and `:Shiki transparent` toggles it at runtime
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

### Transparent background

To see your wallpaper through the editor, make the terminal translucent and set `transparent = true` in Neovim (or run `:Shiki transparent`):

| Terminal | Setting |
|---|---|
| **WezTerm** | `config.window_background_opacity = 0.9` |
| **kitty** | `background_opacity 0.9` in kitty.conf |
| **Alacritty** | `[window]` → `opacity = 0.9` |
| **Ghostty** | `background-opacity = 0.9` |
| **Windows Terminal** | in the profile: `"opacity": 90` (add `"useAcrylic": true` for blur) |
| **iTerm2** | Settings → Profiles → Window → Transparency |

---

## Tuning the colors (`assets/`)

Every color is generated from the design parameters in `assets/palette.py`:

- `TRADITIONAL`: the traditional color behind each accent of each season (name, hex and source); accents use its OKLCH hue
- `TINT_COLORS`, `TIME_COLORS`: traditional colors for each season's background tint and each time of day's color temperature (東雲色, 茜色, 冥色)
- `SEASONS`: saturation multiplier, background tint strength and signature accent of each season
- `TIMES`: each time of day's background lightness, saturation, color temperature (the hue it leans toward) and light/dark
- `ACCENT_MIN_CONTRAST`, `MIN_ACCENT_DELTA_E` and friends: the contrast ratios and accent separation that are guaranteed. If two accents come out too similar, their hues are pushed apart; `python3 assets/palette.py` shows how far each one moved

```sh
python3 assets/palette.py   # print contrast ratios and color differences (ΔE_OK)
python3 assets/gen.py       # regenerate colors/, lua/shiki/palettes.lua, extras/, the README tables and assets/wheel-*.svg
python3 assets/preview.py   # regenerate assets/preview.html
assets/screenshot.sh        # regenerate assets/preview.png (needs chromium and ImageMagick)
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
assets/          palette design, generator scripts and preview
```

## License

MIT
