-- ============================================================
-- Neovim Theme - Moss Dark (Grises neutros / Verde musgo)
-- ============================================================

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "moss-dark"
vim.o.background = "dark"

local c = {
  bg       = "NONE",
  bg_alt   = "#141414",
  surface  = "#1e1e1e",
  border   = "#2a2a2a",
  fg       = "#e6e6e6",
  fg_dim   = "#d4d4d4",
  muted    = "#9a9a9a",
  moss     = "#52796f",
  sage     = "#6b9080",
  sage_lt  = "#a3c1ad",
  red      = "#b85c5c",
  yellow   = "#b5a46d",
  purple   = "#8f7a9c",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Interfaz general
hi("Normal",       { fg = c.fg_dim, bg = c.bg })
hi("NormalNC",     { fg = c.muted,  bg = c.bg })
hi("NormalFloat",  { fg = c.fg_dim, bg = c.bg_alt })
hi("FloatBorder",  { fg = c.moss,   bg = c.bg_alt })
hi("FloatTitle",   { fg = c.fg,     bg = c.bg_alt, bold = true })
hi("WinSeparator", { fg = c.border, bg = c.bg })
hi("EndOfBuffer",  { fg = c.bg,     bg = c.bg })

-- Cursor, líneas y selección
hi("CursorLine",   { bg = c.surface })
hi("CursorLineNr", { fg = c.sage_lt, bg = c.surface, bold = true })
hi("LineNr",       { fg = c.border })
hi("SignColumn",   { bg = c.bg })
hi("Visual",       { bg = c.border })
hi("Search",       { fg = c.bg_alt, bg = c.sage_lt, bold = true })
hi("IncSearch",    { fg = c.fg,     bg = c.moss,    bold = true })
hi("CurSearch",    { fg = c.fg,     bg = c.moss,    bold = true })

-- Menús emergentes (autocompletado)
hi("Pmenu",        { fg = c.fg_dim, bg = c.bg_alt })
hi("PmenuSel",     { fg = c.fg,     bg = c.border, bold = true })
hi("PmenuSbar",    { bg = c.surface })
hi("PmenuThumb",   { bg = c.moss })

-- Barra de estado (StatusLine) totalmente cuadrada
hi("StatusLine",   { fg = c.fg,    bg = c.moss, bold = true })
hi("StatusLineNC", { fg = c.muted, bg = c.bg_alt })
hi("TabLine",      { fg = c.muted, bg = c.surface })
hi("TabLineSel",   { fg = c.fg,    bg = c.moss, bold = true })
hi("TabLineFill",  { bg = c.bg_alt })

-- Sintaxis básica
hi("Comment",      { fg = c.muted,   italic = true })
hi("Constant",     { fg = c.purple })
hi("String",       { fg = c.sage_lt })
hi("Character",    { fg = c.sage_lt })
hi("Number",       { fg = c.yellow })
hi("Boolean",      { fg = c.yellow })
hi("Identifier",   { fg = c.fg })
hi("Function",     { fg = c.sage,    bold = true })
hi("Statement",    { fg = c.moss,    bold = true })
hi("Keyword",      { fg = c.moss,    bold = true })
hi("Operator",     { fg = c.muted })
hi("Type",         { fg = c.sage })
hi("Special",      { fg = c.sage_lt })
hi("PreProc",      { fg = c.yellow })

-- Diagnósticos (LSP)
hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn",  { fg = c.yellow })
hi("DiagnosticInfo",  { fg = c.sage })
hi("DiagnosticHint",  { fg = c.sage_lt })

-- Mensajes y comandos
hi("ErrorMsg",     { fg = c.red,    bold = true })
hi("WarningMsg",   { fg = c.yellow, bold = true })
hi("MoreMsg",      { fg = c.sage })
hi("Question",     { fg = c.sage_lt })
hi("Directory",    { fg = c.sage,   bold = true })
hi("MatchParen",   { fg = c.fg,     bg = c.border, bold = true })
