-- lualine theme: require('lualine').setup({ options = { theme = 'shiki' } })
local p = require("shiki").palette(unpack(vim.split(vim.g.shiki_variant or "", "-", { trimempty = true })))
local function mode(c)
  return {
    a = { fg = p.bg, bg = c, gui = "bold" },
    b = { fg = p.fg, bg = p.bg_alt },
    c = { fg = p.fg_dim, bg = p.bg_dim },
  }
end
return {
  normal = mode(p.sig),
  insert = mode(p.green),
  visual = mode(p.purple),
  replace = mode(p.red),
  command = mode(p.yellow),
  inactive = { a = { fg = p.comment, bg = p.bg_dim }, b = { fg = p.comment, bg = p.bg_dim },
               c = { fg = p.comment, bg = p.bg_dim } },
}
