-- "terminal": a colorscheme that only uses the terminal's own 16 ANSI colours.
--
-- Every colour below is a palette index (0-15), so the terminal decides what it
-- actually looks like and the editor follows terminal theme switches instantly.
-- Requires 'notermguicolors' (set in vim-options.lua).
--
-- Legibility rules, so the scheme survives both light and dark palettes:
--   * Text never uses 0, 7 or 15 as foreground (one of them is always ~= bg).
--   * Yellow, cyan and most bright variants are unreadable on typical light
--     palettes, so they are only used as foreground when 'background' is dark.
--   * Coloured backgrounds always get an explicit contrasting foreground.
--   * Selections that must stand out use reverse video, which is legible in
--     every palette by construction.
-- Nvim re-sources this file when 'background' changes (including automatic
-- detection when the terminal switches theme), so the light/dark tables apply live.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "terminal"

local dark = vim.o.background == "dark"

-- Semantic roles -> ANSI index. "NONE" means the terminal's default fg/bg.
local c = dark and {
  red     = 1,
  green   = 2,
  yellow  = 3,
  blue    = 4,
  magenta = 5,
  cyan    = 6,
  orange  = 9,  -- bright red; reads as orange/salmon in most palettes
  purple  = 13,
  muted   = 8,  -- comments, line numbers
  on_color = 0, -- text drawn on a coloured background
  float_bg = 0,
  sel_bg  = 8,
  sel_fg  = 15,
} or {
  red     = 1,
  green   = 2,
  yellow  = 9,  -- real yellow is invisible on light bg; bright red / orange instead
  blue    = 4,
  magenta = 5,
  cyan    = 12, -- bright blue stands in for cyan
  orange  = 9,
  purple  = 5,
  muted   = 8,
  on_color = 15,
  float_bg = 15,
  sel_bg  = 7,
  sel_fg  = 0,
}

local hl = function(name, spec)
  local s = { ctermfg = spec.fg, ctermbg = spec.bg, cterm = {} }
  for _, attr in ipairs({ "bold", "italic", "underline", "undercurl", "reverse", "strikethrough" }) do
    if spec[attr] then
      s.cterm[attr] = true
    end
  end
  if spec.link then
    s = { link = spec.link }
  end
  vim.api.nvim_set_hl(0, name, s)
end

local groups = {
  -- Editor UI --------------------------------------------------------------
  Normal       = {},
  NormalNC     = { link = "Normal" },
  NormalFloat  = { bg = c.float_bg },
  FloatBorder  = { fg = c.muted, bg = c.float_bg },
  FloatTitle   = { fg = c.blue, bg = c.float_bg, bold = true },
  NonText      = { fg = c.muted },
  Whitespace   = { fg = c.muted },
  EndOfBuffer  = { fg = c.muted },
  Conceal      = { fg = c.muted },
  LineNr       = { fg = c.muted },
  LineNrAbove  = { link = "LineNr" },
  LineNrBelow  = { link = "LineNr" },
  CursorLineNr = { bold = true },
  CursorLine   = {},
  CursorColumn = { link = "CursorLine" },
  ColorColumn  = { bg = c.float_bg },
  SignColumn   = {},
  FoldColumn   = { fg = c.muted },
  Folded       = { fg = c.muted, italic = true },
  VertSplit    = { fg = c.muted },
  WinSeparator = { fg = c.muted },
  StatusLine   = {},
  StatusLineNC = { fg = c.muted },
  TabLine      = { fg = c.muted },
  TabLineFill  = {},
  TabLineSel   = { bold = true, reverse = true },
  WinBar       = { bold = true },
  WinBarNC     = { fg = c.muted },
  Title        = { fg = c.blue, bold = true },
  Directory    = { fg = c.blue },
  MatchParen   = { fg = c.red, bold = true, underline = true },
  Visual       = { fg = c.sel_fg, bg = c.sel_bg },
  VisualNOS    = { link = "Visual" },
  Search       = { fg = c.on_color, bg = dark and 3 or 4 },
  CurSearch    = { reverse = true, bold = true },
  IncSearch    = { link = "CurSearch" },
  Substitute   = { fg = c.on_color, bg = c.red },
  QuickFixLine = { bold = true, underline = true },
  Cursor       = { reverse = true },
  lCursor      = { link = "Cursor" },
  TermCursor   = { reverse = true },

  Pmenu        = { bg = c.float_bg },
  PmenuSel     = { reverse = true, bold = true },
  PmenuKind    = { fg = c.blue, bg = c.float_bg },
  PmenuKindSel = { link = "PmenuSel" },
  PmenuExtra   = { fg = c.muted, bg = c.float_bg },
  PmenuExtraSel = { link = "PmenuSel" },
  PmenuSbar    = { bg = c.float_bg },
  PmenuThumb   = { bg = c.muted },
  PmenuMatch   = { fg = c.blue, bg = c.float_bg, bold = true },
  PmenuMatchSel = { reverse = true, bold = true },
  WildMenu     = { link = "PmenuSel" },

  ModeMsg      = { bold = true },
  MsgArea      = {},
  MoreMsg      = { fg = c.green, bold = true },
  Question     = { fg = c.green, bold = true },
  ErrorMsg     = { fg = c.red, bold = true },
  WarningMsg   = { fg = c.orange, bold = true },
  OkMsg        = { fg = c.green },

  SpellBad     = { undercurl = true },
  SpellCap     = { undercurl = true },
  SpellLocal   = { undercurl = true },
  SpellRare    = { undercurl = true },

  -- Diffs: foreground only, so diff text is legible on any background.
  DiffAdd      = { fg = c.green },
  DiffChange   = { fg = c.blue },
  DiffDelete   = { fg = c.red },
  DiffText     = { fg = c.blue, bold = true, reverse = true },
  Added        = { fg = c.green },
  Changed      = { fg = c.blue },
  Removed      = { fg = c.red },
  diffAdded    = { link = "Added" },
  diffChanged  = { link = "Changed" },
  diffRemoved  = { link = "Removed" },

  -- Syntax -----------------------------------------------------------------
  Comment      = { fg = c.muted, italic = true },
  Constant     = { fg = c.purple },
  String       = { fg = c.green },
  Character    = { link = "String" },
  Number       = { fg = c.purple },
  Boolean      = { fg = c.purple },
  Float        = { link = "Number" },
  Identifier   = {},
  Function     = { fg = c.blue },
  Statement    = { fg = c.magenta },
  Conditional  = { link = "Statement" },
  Repeat       = { link = "Statement" },
  Label        = { fg = c.magenta },
  Operator     = {},
  Keyword      = { fg = c.magenta },
  Exception    = { fg = c.magenta },
  PreProc      = { fg = c.magenta },
  Include      = { link = "PreProc" },
  Define       = { link = "PreProc" },
  Macro        = { fg = c.orange },
  PreCondit    = { link = "PreProc" },
  Type         = { fg = c.cyan },
  StorageClass = { fg = c.magenta },
  Structure    = { link = "Type" },
  Typedef      = { link = "Type" },
  Special      = { fg = c.orange },
  SpecialChar  = { fg = c.orange },
  Tag          = { fg = c.blue },
  Delimiter    = {},
  SpecialComment = { fg = c.muted, bold = true, italic = true },
  Debug        = { fg = c.orange },
  Underlined   = { underline = true },
  Ignore       = { fg = c.muted },
  Error        = { fg = c.red, bold = true },
  Todo         = { fg = c.on_color, bg = c.blue, bold = true },

  -- Treesitter -------------------------------------------------------------
  ["@variable"]            = {},
  ["@variable.builtin"]    = { fg = c.purple, italic = true },
  ["@variable.parameter"]  = { italic = true },
  ["@variable.member"]     = {},
  ["@property"]            = {},
  ["@constant"]            = { link = "Constant" },
  ["@constant.builtin"]    = { fg = c.purple, italic = true },
  ["@module"]              = { fg = c.cyan },
  ["@label"]               = { link = "Label" },
  ["@string"]              = { link = "String" },
  ["@string.escape"]       = { fg = c.orange },
  ["@string.special"]      = { fg = c.orange },
  ["@string.regexp"]       = { fg = c.orange },
  ["@character"]           = { link = "Character" },
  ["@type"]                = { link = "Type" },
  ["@type.builtin"]        = { fg = c.cyan, italic = true },
  ["@attribute"]           = { fg = c.orange },
  ["@function"]            = { link = "Function" },
  ["@function.builtin"]    = { fg = c.blue, italic = true },
  ["@function.macro"]      = { link = "Macro" },
  ["@constructor"]         = { fg = c.cyan },
  ["@operator"]            = { link = "Operator" },
  ["@keyword"]             = { link = "Keyword" },
  ["@keyword.function"]    = { fg = c.magenta, italic = true },
  ["@keyword.return"]      = { fg = c.magenta, bold = true },
  ["@punctuation"]         = {},
  ["@punctuation.special"] = { fg = c.orange },
  ["@comment"]             = { link = "Comment" },
  ["@comment.todo"]        = { link = "Todo" },
  ["@comment.error"]       = { fg = c.on_color, bg = c.red, bold = true },
  ["@comment.warning"]     = { fg = c.on_color, bg = c.orange, bold = true },
  ["@comment.note"]        = { fg = c.on_color, bg = c.blue, bold = true },
  ["@tag"]                 = { fg = c.blue },
  ["@tag.builtin"]         = { fg = c.blue, italic = true },
  ["@tag.attribute"]       = { fg = c.cyan, italic = true },
  ["@tag.delimiter"]       = { fg = c.muted },
  ["@markup.heading"]      = { fg = c.blue, bold = true },
  ["@markup.strong"]       = { bold = true },
  ["@markup.italic"]       = { italic = true },
  ["@markup.strikethrough"] = { strikethrough = true },
  ["@markup.underline"]    = { underline = true },
  ["@markup.link"]         = { fg = c.blue, underline = true },
  ["@markup.link.url"]     = { fg = c.blue, underline = true },
  ["@markup.raw"]          = { fg = c.green },
  ["@markup.quote"]        = { fg = c.muted, italic = true },
  ["@markup.list"]         = { fg = c.orange },
  ["@diff.plus"]           = { link = "Added" },
  ["@diff.minus"]          = { link = "Removed" },
  ["@diff.delta"]          = { link = "Changed" },
  ["@lsp.type.namespace"]  = { link = "@module" },
  ["@lsp.mod.deprecated"]  = { strikethrough = true },

  -- Diagnostics ------------------------------------------------------------
  DiagnosticError          = { fg = c.red },
  DiagnosticWarn           = { fg = c.yellow },
  DiagnosticInfo           = { fg = c.blue },
  DiagnosticHint           = { fg = c.cyan },
  DiagnosticOk             = { fg = c.green },
  DiagnosticUnderlineError = { undercurl = true },
  DiagnosticUnderlineWarn  = { undercurl = true },
  DiagnosticUnderlineInfo  = { underline = true },
  DiagnosticUnderlineHint  = { underline = true },
  DiagnosticUnderlineOk    = { underline = true },
  DiagnosticUnnecessary    = { fg = c.muted },
  DiagnosticDeprecated     = { strikethrough = true },
  LspReferenceText         = { underline = true },
  LspReferenceRead         = { underline = true },
  LspReferenceWrite        = { underline = true, bold = true },
  LspInlayHint             = { fg = c.muted, italic = true },
  LspSignatureActiveParameter = { bold = true, underline = true },

  -- Plugins ----------------------------------------------------------------
  GitSignsAdd              = { fg = c.green },
  GitSignsChange           = { fg = c.blue },
  GitSignsDelete           = { fg = c.red },

  TelescopeNormal          = {},
  TelescopeBorder          = { fg = c.muted },
  TelescopeTitle           = { fg = c.blue, bold = true },
  TelescopeSelection       = { reverse = true, bold = true },
  TelescopeSelectionCaret  = { reverse = true, bold = true },
  TelescopeMatching        = { fg = c.blue, bold = true },
  TelescopePromptPrefix    = { fg = c.magenta },

  NeoTreeNormal            = {},
  NeoTreeNormalNC          = {},
  NeoTreeEndOfBuffer       = {},
  NeoTreeCursorLine        = { reverse = true },
  NeoTreeDirectoryIcon     = { fg = c.blue },
  NeoTreeDirectoryName     = { fg = c.blue },
  NeoTreeRootName          = { fg = c.magenta, bold = true },
  NeoTreeGitAdded          = { fg = c.green },
  NeoTreeGitModified       = { fg = c.blue },
  NeoTreeGitDeleted        = { fg = c.red },
  NeoTreeGitUntracked      = { fg = c.orange, italic = true },
  NeoTreeGitConflict       = { fg = c.red, bold = true },
  NeoTreeGitIgnored        = { fg = c.muted },
  NeoTreeDimText           = { fg = c.muted },
  NeoTreeIndentMarker      = { fg = c.muted },

  IblIndent                = { fg = c.muted },
  IblScope                 = { fg = c.blue },

  CmpItemAbbrMatch         = { fg = c.blue, bold = true },
  CmpItemAbbrMatchFuzzy    = { fg = c.blue, bold = true },
  CmpItemAbbrDeprecated    = { fg = c.muted, strikethrough = true },
  CmpItemMenu              = { fg = c.muted },
  CmpItemKind              = { fg = c.magenta },

  WhichKey                 = { fg = c.magenta },
  WhichKeyGroup            = { fg = c.blue },
  WhichKeyDesc             = {},
  WhichKeySeparator        = { fg = c.muted },
  WhichKeyNormal           = { link = "NormalFloat" },

  AlphaHeader              = { fg = c.magenta },
  AlphaButtons             = { fg = c.blue },
  AlphaShortcut            = { fg = c.orange, bold = true },
  AlphaFooter              = { fg = c.muted, italic = true },

  DapBreakpoint            = { fg = c.red },
  DapLogPoint              = { fg = c.blue },
  DapStopped               = { fg = c.green, bold = true },
  DapStoppedLine           = { reverse = true },
}

for name, spec in pairs(groups) do
  hl(name, spec)
end
