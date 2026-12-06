-- lualine theme: require("lualine").setup({ options = { theme = "shiki" } })
--
-- Uses the variant that is currently loaded (g:shiki_variant), falling back to the one for
-- the current date and time. shiki clears this module from package.loaded whenever it loads
-- a variant, so lualine picks up the new colors on its ColorScheme refresh.
local variant = vim.g.shiki_variant
local p = (variant and require("shiki.palettes")[variant]) or require("shiki").palette()

---@param c string mode color
local function mode(c)
  return {
    a = { fg = p.bg, bg = c, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_alt },
    c = { fg = p.fg_dim, bg = p.bg_dim },
  }
end

local inactive = { fg = p.comment, bg = p.bg_dim }

return {
  normal = mode(p.sig),
  insert = mode(p.green),
  visual = mode(p.purple),
  replace = mode(p.red),
  command = mode(p.yellow),
  inactive = { a = inactive, b = inactive, c = inactive },
}
