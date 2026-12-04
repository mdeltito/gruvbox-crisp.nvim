-- Palette for the "Gruvbox Crisp Highest Contrast" colorscheme.
--
-- Every value is copied from the Zed theme of the same name:
--   comphy-lab/comphy-zed-themes, themes/gruvbox-crisp-high-contrast.json @ 23ac3bf
--   (lines 1457-1925). The Zed key is noted next to each value.
--
-- Zed uses 8-digit #rrggbbaa colors; Neovim cannot draw translucency, so those are
-- kept here as (color, alpha) and flattened with M.blend() onto the surface they sit on.

local M = {}

M.c = {
  -- surfaces
  bg = "#000000", -- editor.background, editor.gutter.background, terminal.background
  surface = "#0a0a0a", -- surface/panel/status_bar/tab_bar/elevated_surface.background
  tab_active = "#121212", -- tab.active_background
  active_line = "#1a1a1a", -- editor.active_line.background, element.hover

  -- text
  fg = "#ffffff", -- text, editor.foreground
  muted = "#cccccc", -- text.muted
  disabled = "#777777", -- text.disabled, editor.invisible
  line_nr = "#aaaaaa", -- editor.line_number
  variable = "#ebdbb2", -- syntax.variable, syntax.punctuation*
  comment = "#928374", -- syntax.comment, hint

  -- accents (Zed "accents" + terminal.ansi.*)
  red = "#fb4934",
  green = "#b8bb26",
  yellow = "#fabd2f",
  blue = "#83a598",
  purple = "#d3869b",
  aqua = "#8ec07c",
  orange = "#fe8019", -- syntax.preproc, syntax.string.escape, syntax.punctuation.special

  -- terminal.ansi.* where they differ from the accents
  ansi_black = "#2a2a2a",
  ansi_bright_black = "#505050",
}

--- Flatten a Zed translucent color onto an opaque background.
---@param hex string "#rrggbb"
---@param alpha integer 0-255, the "aa" byte of Zed's "#rrggbbaa"
---@param bg string "#rrggbb"
function M.blend(hex, alpha, bg)
  local a = alpha / 255
  local out = "#"
  for i = 2, 6, 2 do
    local f = tonumber(hex:sub(i, i + 1), 16)
    local b = tonumber(bg:sub(i, i + 1), 16)
    out = out .. string.format("%02x", math.floor(f * a + b * (1 - a) + 0.5))
  end
  return out
end

return M
