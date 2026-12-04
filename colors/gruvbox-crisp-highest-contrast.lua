-- Gruvbox Crisp Highest Contrast
--
-- Port of the Zed theme of the same name (see lua/gruvbox_crisp/init.lua for the
-- source of every color). Built on ellisonleao/gruvbox.nvim: its palette is remapped
-- to Zed's surfaces/greys, and every highlight whose role differs from Zed's is
-- overridden below. gruvbox.nvim's plugin coverage is kept for everything else.
--
-- Font weights: Zed uses 400-700. Terminals only have normal/bold, so weight 700
-- maps to bold and everything below it to normal.

local ok, gruvbox = pcall(require, "gruvbox")
if not ok then
  vim.notify("gruvbox-crisp-highest-contrast needs ellisonleao/gruvbox.nvim", vim.log.levels.ERROR)
  return
end

local P = require("gruvbox_crisp")
local c, blend = P.c, P.blend

local border = blend(c.fg, 0x30, c.bg) -- border (#FFFFFF30)
local selection = blend(c.red, 0x30, c.bg) -- players[0].selection
local selected = blend(c.yellow, 0x33, c.surface) -- element.selected

local overrides = {
  -- editor chrome ---------------------------------------------------------------
  NormalFloat = { fg = c.fg, bg = c.surface }, -- elevated_surface.background
  FloatBorder = { fg = blend(c.fg, 0x30, c.surface), bg = c.surface }, -- border
  FloatTitle = { fg = c.yellow, bg = c.surface, bold = true }, -- text.accent
  SignColumn = { bg = c.bg }, -- editor.gutter.background
  FoldColumn = { fg = c.comment, bg = c.bg },
  CursorLineNr = { fg = c.yellow, bg = c.active_line }, -- editor.active_line_number
  Cursor = { fg = c.bg, bg = c.red }, -- players[0].cursor
  TermCursor = { fg = c.bg, bg = c.red },
  Visual = { bg = selection }, -- players[0].selection
  Search = { fg = c.fg, bg = blend(c.yellow, 0x66, c.bg) }, -- search.match_background
  IncSearch = { fg = c.bg, bg = c.yellow, bold = true }, -- element.active
  WinSeparator = { fg = border, bg = c.bg },
  StatusLine = { fg = c.fg, bg = c.surface }, -- status_bar.background, text
  StatusLineNC = { fg = c.muted, bg = c.surface }, -- text.muted
  TabLine = { fg = c.muted, bg = c.surface }, -- tab.inactive_text/background
  TabLineFill = { bg = c.surface }, -- tab_bar.background
  TabLineSel = { fg = c.fg, bg = c.tab_active }, -- tab.active_text/background
  Pmenu = { fg = c.fg, bg = c.surface },
  PmenuSel = { fg = c.fg, bg = selected }, -- element.selected, element.selected_text
  PmenuSbar = { bg = c.surface }, -- scrollbar.track.background
  PmenuThumb = { bg = blend("#404040", 0x80, c.surface) }, -- scrollbar.thumb.background
  PmenuMatch = { fg = c.yellow, bold = true }, -- text.accent
  PmenuMatchSel = { fg = c.yellow, bg = selected, bold = true },
  WildMenu = { link = "PmenuSel" },
  NonText = { fg = c.disabled }, -- editor.invisible
  Whitespace = { fg = c.disabled },
  SpecialKey = { fg = c.disabled },
  ColorColumn = { bg = blend(c.fg, 0x20, c.bg) }, -- editor.wrap_guide
  Title = { fg = c.yellow, bold = true }, -- syntax.title (700)

  -- syntax ------------------------------------------------------------------------
  Keyword = { fg = c.red, bold = true }, -- syntax.keyword (700)
  Statement = { link = "Keyword" },
  Conditional = { link = "Keyword" },
  Repeat = { link = "Keyword" },
  Exception = { link = "Keyword" },
  Include = { link = "Keyword" },
  StorageClass = { link = "Keyword" },
  ["@keyword.operator"] = { link = "Keyword" },
  Function = { fg = c.green }, -- syntax.function
  ["@function.builtin"] = { link = "Function" },
  ["@constructor"] = { fg = c.green, bold = true }, -- syntax.constructor (700)
  String = { fg = c.green }, -- syntax.string
  ["@string.special"] = { fg = c.green }, -- syntax.string.special
  ["@string.special.symbol"] = { fg = c.green }, -- syntax.string.special.symbol
  ["@string.regexp"] = { fg = c.aqua }, -- syntax.string.regex
  SpecialChar = { fg = c.orange }, -- syntax.string.escape
  Operator = { fg = c.aqua }, -- syntax.operator
  Delimiter = { fg = c.variable }, -- syntax.punctuation*
  ["@punctuation.special"] = { fg = c.orange }, -- syntax.punctuation.special
  PreProc = { fg = c.orange }, -- syntax.preproc
  Define = { link = "PreProc" },
  Macro = { link = "PreProc" },
  PreCondit = { link = "PreProc" },
  ["@attribute"] = { fg = c.yellow }, -- syntax.attribute
  Label = { fg = c.yellow }, -- syntax.label
  Structure = { link = "Type" }, -- syntax.type
  Tag = { fg = c.aqua }, -- syntax.tag
  ["@tag.attribute"] = { fg = c.yellow }, -- syntax.attribute
  ["@variable"] = { fg = c.variable }, -- syntax.variable
  ["@variable.parameter"] = { link = "@variable" },
  ["@parameter"] = { link = "@variable" },
  ["@variable.builtin"] = { fg = c.purple }, -- syntax.variable.special
  ["@constant.builtin"] = { link = "Constant" }, -- syntax.constant
  ["@lsp.type.interface"] = { link = "@type" }, -- syntax.type
  ["@lsp.type.enumMember"] = { fg = c.yellow }, -- syntax.variant
  ["@markup.strong"] = { fg = c.purple, bold = true }, -- syntax.emphasis.strong
  ["@markup.italic"] = { fg = c.purple, italic = true }, -- syntax.emphasis
  ["@markup.math"] = { fg = c.purple }, -- syntax.markup.math
  ["@markup.environment"] = { fg = c.yellow }, -- syntax.markup.environment
  ["@markup.link.label"] = { fg = c.blue, underline = true }, -- syntax.link_text
  ["@markup.link.url"] = { fg = c.blue, underline = true }, -- syntax.link_uri

  -- diagnostics / LSP -------------------------------------------------------------
  DiagnosticHint = { fg = c.comment }, -- hint
  DiagnosticSignHint = { fg = c.comment, bg = c.bg },
  DiagnosticUnderlineHint = { undercurl = true, sp = c.comment },
  DiagnosticFloatingWarn = { link = "DiagnosticWarn" },
  DiagnosticFloatingHint = { link = "DiagnosticHint" },
  DiagnosticVirtualTextError = { fg = c.red, bg = blend(c.red, 0x30, c.bg) }, -- error.background
  DiagnosticVirtualTextWarn = { fg = c.yellow, bg = blend(c.yellow, 0x22, c.bg) }, -- warning.background
  DiagnosticVirtualTextInfo = { fg = c.blue, bg = blend(c.blue, 0x22, c.bg) }, -- info.background
  DiagnosticVirtualTextHint = { fg = c.comment, bg = blend(c.comment, 0x20, c.bg) }, -- hint.background
  DiagnosticVirtualTextOk = { fg = c.green, bg = blend(c.green, 0x22, c.bg) }, -- success.background
  LspInlayHint = { fg = c.comment, bg = blend(c.comment, 0x10, c.bg), italic = true }, -- syntax.hint
  LspReferenceText = { bg = blend(c.yellow, 0x33, c.bg) }, -- document_highlight.read_background
  LspReferenceRead = { bg = blend(c.yellow, 0x33, c.bg) },
  LspReferenceWrite = { bg = blend(c.yellow, 0x55, c.bg) }, -- document_highlight.write_background

  -- diff / git --------------------------------------------------------------------
  DiffAdd = { bg = blend(c.green, 0x30, c.bg) }, -- created.background
  DiffDelete = { bg = blend(c.red, 0x30, c.bg) }, -- deleted.background
  DiffChange = { bg = blend(c.yellow, 0x22, c.bg) }, -- modified.background
  DiffText = { bg = blend(c.yellow, 0x66, c.bg) }, -- modified.border
  GitSignsChange = { fg = c.yellow }, -- version_control.modified

  -- plugins -----------------------------------------------------------------------
  BlinkCmpLabelMatch = { fg = c.yellow, bold = true }, -- text.accent
  BlinkCmpGhostText = { fg = c.disabled }, -- text.disabled
  SnacksPickerMatch = { fg = c.yellow, bold = true }, -- text.accent
  SnacksIndent = { fg = blend(c.fg, 0x20, c.bg) }, -- editor.indent_guide
  SnacksIndentScope = { fg = blend(c.yellow, 0x40, c.bg) }, -- editor.indent_guide_active
}

-- gruvbox.nvim gives signs the CursorLine-grey background; Zed's gutter is plain black.
for _, color in ipairs({ "Red", "Green", "Yellow", "Blue", "Purple", "Aqua", "Orange" }) do
  overrides["Gruvbox" .. color .. "Sign"] = { fg = c[color:lower()], bg = c.bg }
end

-- gruvbox.nvim merges overrides into its own definitions (vim.tbl_extend), so styles
-- it sets (e.g. reverse on Search/IncSearch/Cursor, bold on PmenuSel) would leak
-- through. Turn off every style an override doesn't set, so overrides replace.
for _, spec in pairs(overrides) do
  if not spec.link then
    for _, attr in ipairs({ "bold", "italic", "reverse", "underline", "undercurl", "strikethrough" }) do
      if spec[attr] == nil then
        spec[attr] = false
      end
    end
  end
end

-- gruvbox.nvim keeps its palette and config in module state, and palette_overrides
-- edits the palette in place. Save both and restore them after loading, so a later
-- `:colorscheme gruvbox` still gives stock gruvbox.
local saved_palette = vim.deepcopy(gruvbox.palette)
local saved_config = vim.deepcopy(gruvbox.config)

vim.o.background = "dark" -- dark-only theme; gruvbox.nvim picks its palette from this
gruvbox.setup({
  terminal_colors = false, -- set from Zed's terminal.ansi.* below instead
  contrast = "",
  italic = { strings = false, emphasis = true, comments = true, operators = false, folds = true },
  palette_overrides = {
    dark0 = c.bg, -- bg0: Normal
    dark1 = c.active_line, -- bg1: CursorLine, Folded
    dark2 = border, -- bg2
    dark3 = blend(c.fg, 0x40, c.bg), -- bg3: MatchParen (editor.document_highlight.bracket_background)
    dark4 = c.line_nr, -- bg4: LineNr
    light0 = c.fg, -- fg0
    light1 = c.fg, -- fg1: Normal
    light2 = c.muted, -- fg2
    light3 = c.variable, -- fg3: legacy-syntax punctuation
    light4 = c.muted, -- fg4: WinBar, StatusLineNC
    gray = c.comment,
    bright_red = c.red,
    bright_green = c.green,
    bright_yellow = c.yellow,
    bright_blue = c.blue,
    bright_purple = c.purple,
    bright_aqua = c.aqua,
    bright_orange = c.orange,
  },
  overrides = overrides,
})
gruvbox.load()
gruvbox.palette = saved_palette
gruvbox.config = saved_config

vim.g.colors_name = "gruvbox-crisp-highest-contrast"

-- terminal.ansi.* (identical to the Rex theme)
local ansi = {
  c.ansi_black, c.red, c.green, c.yellow, c.blue, c.purple, c.aqua, c.fg,
  c.ansi_bright_black, c.red, c.green, c.yellow, c.blue, c.purple, c.aqua, c.fg,
}
for i, hex in ipairs(ansi) do
  vim.g["terminal_color_" .. (i - 1)] = hex
end
