# 四季 Shiki — 16 color schemes: four seasons × four times of day

**English** | [日本語](README.ja.md)

The season sets the **hue and saturation** (drawn from traditional Japanese colors); the time of day sets the **lightness and color temperature**.

|        | Morning asa (5–10h) | Day hiru (10–16h) | Evening yuu (16–19h) | Night yoru (19–5h) |
|--------|----------------|------------------|-----------------|-----------------|
| Spring haru (Mar–May) | Light · cherry-blossom haze | Light · cherry blossoms in full bloom | Dark · evening cherry blossoms | Dark · hazy moonlit night |
| Summer natsu (Jun–Aug) | Light · cool morning | Light · clear summer sky | Dark · madder-red sky | Dark · summer night |
| Autumn aki (Sep–Nov) | Light · morning mist | Light · clear autumn day | Dark · autumn leaves at dusk | Dark · long autumn night |
| Winter fuyu (Dec–Feb) | Light · frost | Light · crisp winter sunshine | Dark · winter dusk | Dark · snowy night |

Each variant is named `shiki-<season>-<time>` (e.g. `shiki-aki-yuu`).

- All eight accent (text) colors have at least 4.5:1 contrast against the background (WCAG AA)
- Comments are deliberately subdued: 3.2:1 (light) or 3.6:1 (dark)
- Color roles are the same in all 16 variants: purple = keywords, blue = functions, green = strings, orange = numbers and constants, teal = types, pink = decorators and specials, yellow = parameters, red = `self` and errors
- Each accent takes its hue from a traditional color listed for that season's months (e.g. autumn: momiji, kaki, kogane, tokusa, misora, rindo, hagi), adjusted only as far as needed to keep the eight accents distinguishable
- Each season's signature color (spring = tsutsuji azalea, summer = tsuyukusa dayflower, autumn = momiji maple leaves, winter = byakugun pale blue) is used for the cursor, line numbers, mode indicator and selection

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
