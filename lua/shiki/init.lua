-- shiki — 16 color schemes: four seasons × four times of day
local M = {}

local SEASONS = { "haru", "natsu", "aki", "fuyu" }
local TIMES = { "asa", "hiru", "yuu", "yoru" }

M.config = {
  -- month -> season
  seasons = { haru = { 3, 4, 5 }, natsu = { 6, 7, 8 }, aki = { 9, 10, 11 }, fuyu = { 12, 1, 2 } },
  -- start hour of each time of day; yoru lasts until asa the next morning
  times = { asa = 5, hiru = 10, yuu = 16, yoru = 19 },
  auto_update = true,      -- with :colorscheme shiki, switch automatically as the time of day changes
  update_interval = 10,    -- minutes
  italic_comments = true,
  transparent = false,     -- transparent background (use the terminal's)
  overrides = nil,         -- function(p) return { GroupName = { fg = p.red } } end
}

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

--- Return the season and time of day for now (or for time t)
function M.current(t)
  local d = os.date("*t", t)
  local season = "haru"
  for s, months in pairs(M.config.seasons) do
    if vim.tbl_contains(months, d.month) then season = s end
  end
  local ts = M.config.times
  local h = d.hour + d.min / 60
  local time
  if h >= ts.yoru or h < ts.asa then time = "yoru"
  elseif h >= ts.yuu then time = "yuu"
  elseif h >= ts.hiru then time = "hiru"
  else time = "asa" end
  return season, time
end

function M.palette(season, time)
  if not season then season, time = M.current() end
  return require("shiki.palettes")[season .. "-" .. time]
end

local function highlights(p, cfg)
  local bg = cfg.transparent and "NONE" or p.bg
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
    ["@lsp.type.variable"] = { link = "@variable" }, ["@lsp.type.property"] = { link = "@property" },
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
  if cfg.transparent then
    for _, g in ipairs({ "NormalFloat", "FloatBorder", "SignColumn", "StatusLineNC", "TabLineFill" }) do
      h[g].bg = "NONE"
    end
  end
  if type(cfg.overrides) == "function" then
    h = vim.tbl_extend("force", h, cfg.overrides(p) or {})
  end
  return h
end

local timer

--- Load a color scheme. With no arguments, pick one from the current date and time.
function M.load(season, time)
  local auto = season == nil
  if auto then season, time = M.current() end
  local key = season .. "-" .. time
  local p = require("shiki.palettes")[key]
  if not p then
    vim.notify("shiki: unknown variant " .. key, vim.log.levels.ERROR)
    return
  end

  vim.g.colors_name = nil   -- avoid a reload loop when 'background' changes
  if vim.o.background ~= p.appearance then vim.o.background = p.appearance end
  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then vim.cmd("syntax reset") end
  vim.o.termguicolors = true

  for group, spec in pairs(highlights(p, M.config)) do
    vim.api.nvim_set_hl(0, group, spec)
  end
  for i, c in ipairs(p.ansi) do
    vim.g["terminal_color_" .. (i - 1)] = c
  end

  vim.g.colors_name = auto and "shiki" or ("shiki-" .. key)
  vim.g.shiki_variant = key
  M._start_timer(auto)
end

function M._start_timer(auto)
  local uv = vim.uv or vim.loop
  if timer then timer:stop(); timer:close(); timer = nil end
  if not (auto and M.config.auto_update) then return end
  local ms = M.config.update_interval * 60 * 1000
  timer = uv.new_timer()
  timer:start(ms, ms, vim.schedule_wrap(function()
    if vim.g.colors_name ~= "shiki" then return end
    local s, t = M.current()
    if s .. "-" .. t ~= vim.g.shiki_variant then vim.cmd.colorscheme("shiki") end
  end))
end

-- :Shiki               follow the current date and time (automatic mode)
-- :Shiki aki yuu       pin the given variant
vim.api.nvim_create_user_command("Shiki", function(o)
  local a = o.fargs
  if #a == 0 then vim.cmd.colorscheme("shiki")
  elseif #a == 2 then vim.cmd.colorscheme("shiki-" .. a[1] .. "-" .. a[2])
  else vim.notify("usage: :Shiki [season time]", vim.log.levels.WARN) end
  vim.notify("shiki: " .. (vim.g.shiki_variant or "?") .. (vim.g.colors_name == "shiki" and " (auto)" or ""))
end, {
  nargs = "*",
  complete = function(_, line)
    local n = #vim.split(line, "%s+") - 1
    return n == 1 and SEASONS or (n == 2 and TIMES or {})
  end,
})

return M
