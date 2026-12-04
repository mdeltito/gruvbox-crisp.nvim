-- lualine theme for the gruvbox-crisp-highest-contrast colorscheme.
-- lualine's "auto" theme (LazyVim's default) loads this by matching vim.g.colors_name.
--
-- Zed has no modes, so the per-mode colors are a choice made here, using Zed's accents.
-- Sections b and c come from Zed: element.hover and status_bar.background.

local c = require("gruvbox_crisp").c

local function mode(color)
  return {
    a = { fg = c.bg, bg = color, gui = "bold" },
    b = { fg = c.fg, bg = c.active_line }, -- element.hover
    c = { fg = c.muted, bg = c.surface }, -- text.muted on status_bar.background
  }
end

return {
  normal = mode(c.yellow), -- text.accent
  insert = mode(c.green),
  visual = mode(c.purple),
  replace = mode(c.red),
  command = mode(c.aqua),
  terminal = mode(c.blue),
  inactive = {
    a = { fg = c.disabled, bg = c.surface },
    b = { fg = c.disabled, bg = c.surface },
    c = { fg = c.disabled, bg = c.surface },
  },
}
