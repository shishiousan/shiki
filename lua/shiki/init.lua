--- shiki — 16 color schemes: four seasons × four times of day.
---
--- `:colorscheme shiki` picks the variant for the current date and time and keeps it up to
--- date; `:colorscheme shiki-<season>-<time>` pins one variant. See `:help shiki`.
local M = {}

---@alias shiki.Season "haru"|"natsu"|"aki"|"fuyu"
---@alias shiki.Time "asa"|"hiru"|"yuu"|"yoru"

---@class shiki.Palette
---@field season shiki.Season
---@field time shiki.Time
---@field appearance "light"|"dark"
---@field bg string  @ editor background (other UI colors: bg_dim, bg_line, bg_alt, border, sel, search, diff_*)
---@field fg string  @ default text (also fg_dim, comment, linenr)
---@field sig string @ the season's signature accent (cursor, line number, mode, selection tint)
---@field ansi string[] @ the 16 terminal colors
---@field [string] string

---@class shiki.Transparency areas to make transparent; with a table, unlisted areas are transparent too
---@field editor? boolean editor windows, sign/fold columns, winbar, inlay hints
---@field floats? boolean floating windows, telescope, which-key (the completion menu stays opaque)
---@field sidebars? boolean nvim-tree, neo-tree
---@field statusline? boolean statusline, tabline, the middle of the lualine theme

---@class shiki.Config
---@field seasons table<shiki.Season, integer[]> months (1–12) belonging to each season
---@field times table<shiki.Time, number> hour each time of day starts; must satisfy asa < hiru < yuu < yoru
---@field auto_update boolean with `:colorscheme shiki`, switch variants when the season or time of day changes
---@field update_interval number maximum minutes between checks (a safety net after sleep or clock changes)
---@field italic_comments boolean
---@field transparent boolean|shiki.Transparency leave backgrounds unset so the terminal's shows through
---@field overrides? fun(p: shiki.Palette): table<string, vim.api.keyset.highlight>

local SEASONS = { "haru", "natsu", "aki", "fuyu" }
local TIMES = { "asa", "hiru", "yuu", "yoru" }

---@type shiki.Config
M.config = {
  seasons = { haru = { 3, 4, 5 }, natsu = { 6, 7, 8 }, aki = { 9, 10, 11 }, fuyu = { 12, 1, 2 } },
  times = { asa = 5, hiru = 10, yuu = 16, yoru = 19 },
  auto_update = true,
  update_interval = 10,
  italic_comments = true,
  transparent = false,
  overrides = nil,
}

local AREAS = { "editor", "floats", "sidebars", "statusline" }

--- Which areas are transparent, from `cfg.transparent` (default: the current config).
--- `true` means all of them; a table means all except those set to `false`.
---@param cfg? shiki.Config
---@return table<string, boolean>
function M.transparency(cfg)
  local t = (cfg or M.config).transparent
  local out = {}
  for _, area in ipairs(AREAS) do
    if type(t) == "table" then
      out[area] = t[area] ~= false
    else
      out[area] = t == true
    end
  end
  return out
end

--- Merge `opts` into the configuration. If a Shiki variant is already loaded, it is
--- reloaded so the new options take effect immediately.
---@param opts? shiki.Config|table
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
  local name = vim.g.colors_name
  if name == "shiki" or (type(name) == "string" and name:find("^shiki%-")) then
    vim.cmd.colorscheme(name)
  end
end

--- Season and time of day for now, or for the Unix time `t`.
---@param t? integer
---@return shiki.Season season
---@return shiki.Time time
function M.current(t)
  local d = os.date("*t", t) --[[@as osdate]]
  local season = "haru"
  for _, s in ipairs(SEASONS) do -- fixed order, so overlapping month lists resolve predictably
    if vim.tbl_contains(M.config.seasons[s] or {}, d.month) then
      season = s
      break
    end
  end
  local ts = M.config.times
  local h = d.hour + d.min / 60 + d.sec / 3600 -- same clock as seconds_to_next_change()
  local time
  if h >= ts.yoru or h < ts.asa then
    time = "yoru"
  elseif h >= ts.yuu then
    time = "yuu"
  elseif h >= ts.hiru then
    time = "hiru"
  else
    time = "asa"
  end
  return season, time
end

--- Palette for the given variant, or for the current date and time if omitted.
---@param season? shiki.Season
---@param time? shiki.Time
---@return shiki.Palette?
function M.palette(season, time)
  if not season then
    season, time = M.current()
  end
  return require("shiki.palettes")[season .. "-" .. tostring(time)]
end

--- Highlight groups for palette `p`.
---@param p shiki.Palette
---@param cfg shiki.Config
---@return table<string, vim.api.keyset.highlight>
local function highlights(p, cfg)
  local tr = M.transparency(cfg)
  local bg = tr.editor and "NONE" or p.bg
  local it = cfg.italic_comments
  local h = {
    -- editor UI
    Normal = { fg = p.fg, bg = bg },
    NormalNC = { fg = p.fg, bg = bg },
    NormalFloat = { fg = p.fg, bg = p.bg_dim },
    FloatBorder = { fg = p.border, bg = p.bg_dim },
    FloatTitle = { fg = p.sig, bg = p.bg_dim, bold = true },
    Cursor = { fg = p.bg, bg = p.sig },
    lCursor = { link = "Cursor" }, CursorIM = { link = "Cursor" }, TermCursor = { link = "Cursor" },
    CursorLine = { bg = p.bg_line },
    CursorColumn = { bg = p.bg_line },
    ColorColumn = { bg = p.bg_line },
    CursorLineNr = { fg = p.sig, bold = true },
    LineNr = { fg = p.linenr },
    SignColumn = { fg = p.linenr, bg = bg },
    FoldColumn = { fg = p.linenr, bg = bg },
    Folded = { fg = p.comment, bg = p.bg_line },
    VertSplit = { fg = p.border }, WinSeparator = { fg = p.border },
    Visual = { bg = p.sel }, VisualNOS = { bg = p.sel },
    Search = { fg = p.fg, bg = p.search },
    IncSearch = { fg = p.bg, bg = p.sig, bold = true },
    CurSearch = { link = "IncSearch" },
    Substitute = { fg = p.bg, bg = p.red },
    MatchParen = { fg = p.sig, bg = p.sel, bold = true },
    NonText = { fg = p.linenr }, Whitespace = { fg = p.linenr }, SpecialKey = { fg = p.linenr },
    EndOfBuffer = { fg = p.bg_line },
    Conceal = { fg = p.comment },
    Directory = { fg = p.blue },
    Title = { fg = p.sig, bold = true },
    Pmenu = { fg = p.fg, bg = p.bg_alt },
    PmenuSel = { bg = p.sel, bold = true },
    PmenuSbar = { bg = p.bg_alt }, PmenuThumb = { bg = p.border },
    PmenuKind = { fg = p.cyan, bg = p.bg_alt }, PmenuExtra = { fg = p.comment, bg = p.bg_alt },
    WildMenu = { link = "PmenuSel" },
    StatusLine = { fg = p.fg_dim, bg = p.bg_alt },
    StatusLineNC = { fg = p.comment, bg = p.bg_dim },
    WinBar = { fg = p.fg_dim, bg = bg, bold = true }, WinBarNC = { fg = p.comment, bg = bg },
    TabLine = { fg = p.comment, bg = p.bg_dim },
    TabLineSel = { fg = p.fg, bg = p.bg, bold = true },
    TabLineFill = { bg = p.bg_dim },
    QuickFixLine = { bg = p.sel, bold = true },
    ModeMsg = { fg = p.sig, bold = true }, MsgArea = { fg = p.fg },
    MoreMsg = { fg = p.green }, Question = { fg = p.blue },
    ErrorMsg = { fg = p.red, bold = true }, WarningMsg = { fg = p.yellow, bold = true },
    SpellBad = { sp = p.red, undercurl = true }, SpellCap = { sp = p.yellow, undercurl = true },
    SpellLocal = { sp = p.cyan, undercurl = true }, SpellRare = { sp = p.purple, undercurl = true },
    DiffAdd = { bg = p.diff_add }, DiffChange = { bg = p.diff_change },
    DiffDelete = { fg = p.red, bg = p.diff_delete }, DiffText = { bg = p.diff_text, bold = true },
    diffAdded = { fg = p.green }, diffRemoved = { fg = p.red }, diffChanged = { fg = p.yellow },
    diffFile = { fg = p.blue, bold = true }, diffLine = { fg = p.comment },
    healthError = { fg = p.red }, healthSuccess = { fg = p.green }, healthWarning = { fg = p.yellow },

    -- syntax (shared roles: purple=keyword blue=function green=string orange=constant teal=type pink=special yellow=parameter)
    Comment = { fg = p.comment, italic = it },
    Constant = { fg = p.orange }, String = { fg = p.green }, Character = { fg = p.green },
    Number = { fg = p.orange }, Boolean = { fg = p.orange }, Float = { fg = p.orange },
    Identifier = { fg = p.fg }, Function = { fg = p.blue },
    Statement = { fg = p.purple }, Conditional = { fg = p.purple }, Repeat = { fg = p.purple },
    Label = { fg = p.purple }, Operator = { fg = p.fg_dim }, Keyword = { fg = p.purple },
    Exception = { fg = p.purple },
    PreProc = { fg = p.pink }, Include = { fg = p.purple }, Define = { fg = p.pink },
    Macro = { fg = p.pink }, PreCondit = { fg = p.pink },
    Type = { fg = p.cyan }, StorageClass = { fg = p.purple }, Structure = { fg = p.cyan },
    Typedef = { fg = p.cyan },
    Special = { fg = p.pink }, SpecialChar = { fg = p.pink }, Tag = { fg = p.red },
    Delimiter = { fg = p.fg_dim }, SpecialComment = { fg = p.comment, bold = true },
    Debug = { fg = p.red },
    Underlined = { underline = true }, Bold = { bold = true }, Italic = { italic = true },
    Error = { fg = p.red }, Todo = { fg = p.bg, bg = p.yellow, bold = true },

    -- treesitter
    ["@variable"] = { fg = p.fg },
    ["@variable.builtin"] = { fg = p.red, italic = true },
    ["@variable.parameter"] = { fg = p.yellow, italic = true },
    ["@variable.member"] = { fg = p.fg }, ["@property"] = { fg = p.fg },
    ["@constant"] = { fg = p.orange }, ["@constant.builtin"] = { fg = p.orange },
    ["@constant.macro"] = { fg = p.pink },
    ["@module"] = { fg = p.cyan }, ["@label"] = { fg = p.purple },
    ["@string"] = { fg = p.green }, ["@string.escape"] = { fg = p.pink },
    ["@string.regexp"] = { fg = p.pink }, ["@string.special"] = { fg = p.pink },
    ["@string.special.url"] = { fg = p.blue, underline = true },
    ["@character"] = { fg = p.green }, ["@character.special"] = { fg = p.pink },
    ["@number"] = { fg = p.orange }, ["@boolean"] = { fg = p.orange }, ["@number.float"] = { fg = p.orange },
    ["@type"] = { fg = p.cyan }, ["@type.builtin"] = { fg = p.cyan, italic = true },
    ["@type.definition"] = { fg = p.cyan },
    ["@attribute"] = { fg = p.pink },
    ["@function"] = { fg = p.blue }, ["@function.builtin"] = { fg = p.cyan },
    ["@function.call"] = { fg = p.blue }, ["@function.macro"] = { fg = p.pink },
    ["@function.method"] = { fg = p.blue }, ["@function.method.call"] = { fg = p.blue },
    ["@constructor"] = { fg = p.cyan },
    ["@operator"] = { fg = p.fg_dim },
    ["@keyword"] = { fg = p.purple }, ["@keyword.function"] = { fg = p.purple },
    ["@keyword.operator"] = { fg = p.purple }, ["@keyword.return"] = { fg = p.purple, italic = true },
    ["@keyword.import"] = { fg = p.purple }, ["@keyword.exception"] = { fg = p.purple },
    ["@keyword.directive"] = { fg = p.pink },
    ["@punctuation.delimiter"] = { fg = p.fg_dim }, ["@punctuation.bracket"] = { fg = p.fg_dim },
    ["@punctuation.special"] = { fg = p.pink },
    ["@comment"] = { link = "Comment" },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.error"] = { fg = p.bg, bg = p.red, bold = true },
    ["@comment.warning"] = { fg = p.bg, bg = p.orange, bold = true },
    ["@comment.note"] = { fg = p.bg, bg = p.blue, bold = true },
    ["@tag"] = { fg = p.red }, ["@tag.attribute"] = { fg = p.yellow, italic = true },
    ["@tag.delimiter"] = { fg = p.fg_dim },
    ["@markup.heading"] = { fg = p.sig, bold = true },
    ["@markup.strong"] = { bold = true }, ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true }, ["@markup.underline"] = { underline = true },
    ["@markup.quote"] = { fg = p.comment, italic = true },
    ["@markup.math"] = { fg = p.orange },
    ["@markup.link"] = { fg = p.blue }, ["@markup.link.url"] = { fg = p.blue, underline = true },
    ["@markup.link.label"] = { fg = p.cyan },
    ["@markup.raw"] = { fg = p.green }, ["@markup.list"] = { fg = p.sig },
    ["@markup.list.checked"] = { fg = p.green }, ["@markup.list.unchecked"] = { fg = p.comment },
    ["@diff.plus"] = { fg = p.green }, ["@diff.minus"] = { fg = p.red }, ["@diff.delta"] = { fg = p.yellow },

    -- LSP semantic tokens
    ["@lsp.type.namespace"] = { link = "@module" }, ["@lsp.type.type"] = { link = "@type" },
    ["@lsp.type.class"] = { link = "@type" }, ["@lsp.type.enum"] = { link = "@type" },
    ["@lsp.type.interface"] = { link = "@type" }, ["@lsp.type.struct"] = { link = "@type" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    -- empty: let Treesitter's more specific captures (@variable.builtin, ...) show through
    ["@lsp.type.variable"] = {}, ["@lsp.type.property"] = { link = "@property" },
    ["@lsp.type.enumMember"] = { link = "@constant" }, ["@lsp.type.function"] = { link = "@function" },
    ["@lsp.type.method"] = { link = "@function.method" }, ["@lsp.type.macro"] = { link = "@function.macro" },
    ["@lsp.type.decorator"] = { link = "@attribute" },
    ["@lsp.typemod.variable.readonly"] = { fg = p.orange },
    ["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    LspReferenceText = { bg = p.bg_alt }, LspReferenceRead = { bg = p.bg_alt },
    LspReferenceWrite = { bg = p.bg_alt, underline = true },
    LspInlayHint = { fg = p.comment, bg = p.bg_dim, italic = true },
    LspSignatureActiveParameter = { fg = p.sig, bold = true, underline = true },
    LspCodeLens = { fg = p.comment },

    -- diagnostics
    DiagnosticError = { fg = p.red }, DiagnosticWarn = { fg = p.yellow },
    DiagnosticInfo = { fg = p.blue }, DiagnosticHint = { fg = p.cyan }, DiagnosticOk = { fg = p.green },
    DiagnosticUnderlineError = { sp = p.red, undercurl = true },
    DiagnosticUnderlineWarn = { sp = p.yellow, undercurl = true },
    DiagnosticUnderlineInfo = { sp = p.blue, undercurl = true },
    DiagnosticUnderlineHint = { sp = p.cyan, undercurl = true },
    DiagnosticVirtualTextError = { fg = p.red, bg = p.diff_delete },
    DiagnosticVirtualTextWarn = { fg = p.yellow, bg = p.bg_line },
    DiagnosticVirtualTextInfo = { fg = p.blue, bg = p.diff_change },
    DiagnosticVirtualTextHint = { fg = p.cyan, bg = p.bg_line },
    DiagnosticUnnecessary = { fg = p.comment },
    DiagnosticDeprecated = { strikethrough = true },

    -- plugins
    GitSignsAdd = { fg = p.green }, GitSignsChange = { fg = p.yellow }, GitSignsDelete = { fg = p.red },
    TelescopeBorder = { fg = p.border, bg = p.bg_dim }, TelescopeNormal = { bg = p.bg_dim },
    TelescopeSelection = { bg = p.sel }, TelescopeMatching = { fg = p.sig, bold = true },
    TelescopePromptPrefix = { fg = p.sig }, TelescopeTitle = { fg = p.sig, bold = true },
    NvimTreeNormal = { fg = p.fg_dim, bg = p.bg_dim }, NvimTreeFolderName = { fg = p.blue },
    NvimTreeOpenedFolderName = { fg = p.blue, bold = true }, NvimTreeRootFolder = { fg = p.sig, bold = true },
    NvimTreeGitDirty = { fg = p.yellow }, NvimTreeGitNew = { fg = p.green }, NvimTreeGitDeleted = { fg = p.red },
    NeoTreeNormal = { fg = p.fg_dim, bg = p.bg_dim }, NeoTreeNormalNC = { fg = p.fg_dim, bg = p.bg_dim },
    NeoTreeDirectoryName = { fg = p.blue }, NeoTreeRootName = { fg = p.sig, bold = true },
    IblIndent = { fg = p.bg_alt, nocombine = true }, IblScope = { fg = p.linenr, nocombine = true },
    WhichKey = { fg = p.sig }, WhichKeyGroup = { fg = p.blue }, WhichKeyDesc = { fg = p.fg },
    WhichKeySeparator = { fg = p.comment }, WhichKeyNormal = { bg = p.bg_dim },
    CmpItemAbbrMatch = { fg = p.sig, bold = true }, CmpItemAbbrMatchFuzzy = { fg = p.sig },
    CmpItemAbbrDeprecated = { fg = p.comment, strikethrough = true }, CmpItemMenu = { fg = p.comment },
    CmpItemKindFunction = { fg = p.blue }, CmpItemKindMethod = { fg = p.blue },
    CmpItemKindVariable = { fg = p.fg }, CmpItemKindKeyword = { fg = p.purple },
    CmpItemKindClass = { fg = p.cyan }, CmpItemKindStruct = { fg = p.cyan },
    CmpItemKindConstant = { fg = p.orange }, CmpItemKindSnippet = { fg = p.pink },
    CmpItemKindField = { fg = p.fg }, CmpItemKindProperty = { fg = p.fg }, CmpItemKindModule = { fg = p.cyan },
    BlinkCmpMenu = { link = "Pmenu" }, BlinkCmpMenuSelection = { link = "PmenuSel" },
    BlinkCmpLabelMatch = { fg = p.sig, bold = true },
    MiniStatuslineModeNormal = { fg = p.bg, bg = p.sig, bold = true },
    MiniStatuslineModeInsert = { fg = p.bg, bg = p.green, bold = true },
    MiniStatuslineModeVisual = { fg = p.bg, bg = p.purple, bold = true },
    MiniStatuslineModeReplace = { fg = p.bg, bg = p.red, bold = true },
    MiniStatuslineModeCommand = { fg = p.bg, bg = p.yellow, bold = true },
    -- vimtex
    texCmd = { fg = p.purple }, texCmdEnv = { fg = p.purple }, texEnvArgName = { fg = p.cyan },
    texMathZone = { fg = p.orange }, texMathCmd = { fg = p.blue }, texPartArgTitle = { fg = p.sig, bold = true },
    texRefArg = { fg = p.pink }, texFileArg = { fg = p.green },
  }
  -- groups whose background is removed for each transparent area
  local clear = {
    editor = { "LspInlayHint" }, -- Normal, NormalNC, SignColumn, FoldColumn, WinBar use `bg` above
    floats = { "NormalFloat", "FloatBorder", "FloatTitle", "TelescopeNormal", "TelescopeBorder", "WhichKeyNormal" },
    sidebars = { "NvimTreeNormal", "NeoTreeNormal", "NeoTreeNormalNC" },
    statusline = { "StatusLine", "StatusLineNC", "TabLine", "TabLineSel", "TabLineFill" },
  }
  for area, groups in pairs(clear) do
    if tr[area] then
      for _, g in ipairs(groups) do
        h[g].bg = "NONE"
      end
    end
  end
  if type(cfg.overrides) == "function" then
    h = vim.tbl_extend("force", h, cfg.overrides(p) or {})
  end
  return h
end

local uv = vim.uv or vim.loop
local timer ---@type uv.uv_timer_t?
local augroup = vim.api.nvim_create_augroup("shiki", { clear = true })

--- Seconds until the variant may next change: the next time-of-day boundary, or midnight
--- (seasons change on the 1st of a month), whichever comes first.
---@param now? integer Unix time
---@return number
local function seconds_to_next_change(now)
  local d = os.date("*t", now) --[[@as osdate]]
  local h = d.hour + d.min / 60 + d.sec / 3600
  local hours = 24 - h -- midnight
  for _, start in pairs(M.config.times) do
    local diff = (start - h) % 24
    if diff > 0 and diff < hours then
      hours = diff
    end
  end
  return hours * 3600
end

local function stop_timer()
  if timer then
    timer:stop()
    timer:close()
    timer = nil
  end
end

--- In automatic mode, reload if the season or time of day has changed.
local function refresh()
  if vim.g.colors_name ~= "shiki" then
    return stop_timer()
  end
  local s, t = M.current()
  if s .. "-" .. t ~= vim.g.shiki_variant then
    vim.cmd.colorscheme("shiki") -- fires ColorScheme, so statuslines etc. update too
  else
    M._schedule()
  end
end

--- Arm a one-shot timer for the next possible change. The wait is capped at
--- `update_interval` so that sleep, suspend or clock changes are caught up quickly.
function M._schedule()
  stop_timer()
  if vim.g.colors_name ~= "shiki" or not M.config.auto_update then
    return
  end
  local secs = math.min(seconds_to_next_change(), M.config.update_interval * 60)
  timer = uv.new_timer()
  timer:start(math.ceil(secs * 1000) + 500, 0, vim.schedule_wrap(refresh))
end

-- Catch up immediately when returning from suspend or switching back to Neovim.
vim.api.nvim_create_autocmd({ "VimResume", "FocusGained" }, { group = augroup, callback = refresh })
-- Stop the timer as soon as another color scheme is loaded.
vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  callback = function()
    if vim.g.colors_name ~= "shiki" then
      stop_timer()
    end
  end,
})

--- Load a variant. With no arguments, pick one from the current date and time and keep it
--- up to date (automatic mode). Called from the files in `colors/`.
---@param season? shiki.Season
---@param time? shiki.Time
function M.load(season, time)
  local auto = season == nil
  if auto then
    season, time = M.current()
  end
  local key = season .. "-" .. tostring(time)
  local p = require("shiki.palettes")[key]
  if not p then
    vim.notify("shiki: unknown variant " .. key, vim.log.levels.ERROR)
    return
  end

  vim.g.colors_name = nil -- setting 'background' below must not reload the previous scheme
  if vim.o.background ~= p.appearance then
    vim.o.background = p.appearance
  end
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true

  for group, spec in pairs(highlights(p, M.config)) do
    vim.api.nvim_set_hl(0, group, spec)
  end
  for i, c in ipairs(p.ansi) do
    vim.g["terminal_color_" .. (i - 1)] = c
  end

  vim.g.colors_name = auto and "shiki" or ("shiki-" .. key)
  vim.g.shiki_variant = key
  package.loaded["lualine.themes.shiki"] = nil -- lualine re-reads the theme with the new colors
  M._schedule()
end

--- Items from `list` that start with `lead`.
---@param list string[]
---@param lead string
---@return string[]
local function starting_with(list, lead)
  return vim.tbl_filter(function(x)
    return vim.startswith(x, lead)
  end, list)
end

local last_transparent ---@type boolean|shiki.Transparency|nil

--- Turn transparency on, off or toggle it, and reload the current Shiki variant (keeping
--- automatic or pinned mode).
---@param action "on"|"off"|"toggle"
function M.set_transparent(action)
  local on = vim.tbl_contains(vim.tbl_values(M.transparency()), true)
  if action == "toggle" then
    action = on and "off" or "on"
  end
  if action == "off" then
    if on then
      last_transparent = M.config.transparent
    end
    M.config.transparent = false
  elseif not on then
    M.config.transparent = last_transparent or true -- restore a custom table if there was one
  end
  local name = vim.g.colors_name
  if name == "shiki" or (type(name) == "string" and name:find("^shiki%-")) then
    vim.cmd.colorscheme(name)
  end
  vim.notify("shiki: transparent " .. action)
end

local USAGE = ("shiki: usage: :Shiki [{%s} {%s}] | :Shiki transparent [on|off|toggle]"):format(
  table.concat(SEASONS, "|"),
  table.concat(TIMES, "|")
)
local TRANSPARENT_ACTIONS = { "on", "off", "toggle" }

-- :Shiki                      follow the current date and time (automatic mode)
-- :Shiki aki yuu              pin the given variant
-- :Shiki transparent [on|off] toggle (or set) transparent backgrounds
vim.api.nvim_create_user_command("Shiki", function(o)
  local a = o.fargs
  if a[1] == "transparent" and #a <= 2 and (a[2] == nil or vim.tbl_contains(TRANSPARENT_ACTIONS, a[2])) then
    return M.set_transparent(a[2] or "toggle")
  elseif #a == 0 then
    vim.cmd.colorscheme("shiki")
  elseif #a == 2 and vim.tbl_contains(SEASONS, a[1]) and vim.tbl_contains(TIMES, a[2]) then
    vim.cmd.colorscheme("shiki-" .. a[1] .. "-" .. a[2])
  else
    vim.notify(USAGE, vim.log.levels.WARN)
    return
  end
  vim.notify("shiki: " .. vim.g.shiki_variant .. (vim.g.colors_name == "shiki" and " (auto)" or ""))
end, {
  nargs = "*",
  desc = "Shiki: follow the date and time, pin a variant, or toggle transparency",
  complete = function(lead, line)
    local args = vim.split(line, "%s+")
    local n = #args - 1 -- index of the argument being completed
    if n == 1 then
      return starting_with(vim.list_extend(vim.deepcopy(SEASONS), { "transparent" }), lead)
    elseif n == 2 then
      return starting_with(args[2] == "transparent" and TRANSPARENT_ACTIONS or TIMES, lead)
    end
    return {}
  end,
})

return M
