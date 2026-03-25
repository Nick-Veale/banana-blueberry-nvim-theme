-- banana-blueberry.lua
-- A Neovim colorscheme ported from an iTerm2 theme.
-- Dark theme with deep purple background and vibrant colors.

local M = {}

-- Clear existing highlights and reset syntax
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end
vim.g.colors_name = "banana-blueberry"
vim.o.termguicolors = true
vim.o.background = "dark"

-- ============================================================================
-- Palette
-- ============================================================================
local p = require("banana-blueberry.palette").colors

-- ============================================================================
-- Helper
-- ============================================================================
local function hi(group, opts)
	vim.api.nvim_set_hl(0, group, opts)
end

-- ============================================================================
-- Terminal colors
-- ============================================================================
vim.g.terminal_color_0  = p.black
vim.g.terminal_color_1  = p.red
vim.g.terminal_color_2  = p.green
vim.g.terminal_color_3  = p.yellow
vim.g.terminal_color_4  = p.blue
vim.g.terminal_color_5  = p.magenta
vim.g.terminal_color_6  = p.cyan
vim.g.terminal_color_7  = p.white
vim.g.terminal_color_8  = p.bright_black
vim.g.terminal_color_9  = p.bright_red
vim.g.terminal_color_10 = p.bright_green
vim.g.terminal_color_11 = p.bright_yellow
vim.g.terminal_color_12 = p.bright_blue
vim.g.terminal_color_13 = p.bright_magenta
vim.g.terminal_color_14 = p.bright_cyan
vim.g.terminal_color_15 = p.bright_white

-- ============================================================================
-- Editor highlights
-- ============================================================================

-- Core editor
hi("Normal",         { fg = p.fg, bg = p.bg })
hi("NormalFloat",    { fg = p.fg, bg = p.bg_lighter })
hi("NormalNC",       { fg = p.fg, bg = p.bg })
hi("Cursor",         { fg = p.cursor_fg, bg = p.cursor_bg })
hi("lCursor",        { fg = p.cursor_fg, bg = p.cursor_bg })
hi("CursorIM",       { fg = p.cursor_fg, bg = p.cursor_bg })
hi("TermCursor",     { fg = p.cursor_fg, bg = p.cursor_bg })
hi("TermCursorNC",   { fg = p.cursor_fg, bg = p.bright_black })
hi("CursorLine",     { bg = p.bg_cursorline })
hi("CursorColumn",   { bg = p.bg_cursorline })
hi("ColorColumn",    { bg = p.bg_light })
hi("Visual",         { bg = p.bg_visual })
hi("VisualNOS",      { bg = p.bg_visual })

-- Line numbers
hi("LineNr",         { fg = p.line_nr })
hi("CursorLineNr",  { fg = p.line_nr_cur, bold = true })
hi("SignColumn",     { fg = p.line_nr, bg = p.bg })
hi("FoldColumn",     { fg = p.line_nr, bg = p.bg })

-- Status line / tab line
hi("StatusLine",     { fg = p.fg, bg = p.bg_light })
hi("StatusLineNC",   { fg = p.bright_black, bg = p.bg_light })
hi("TabLine",        { fg = p.bright_black, bg = p.bg_light })
hi("TabLineFill",    { bg = p.bg_light })
hi("TabLineSel",     { fg = p.fg, bg = p.bg, bold = true })
hi("WinBar",         { fg = p.fg, bg = p.bg })
hi("WinBarNC",       { fg = p.bright_black, bg = p.bg })

-- Window / UI elements
hi("WinSeparator",   { fg = p.border, bg = p.bg })
hi("VertSplit",      { fg = p.border, bg = p.bg })
hi("FloatBorder",    { fg = p.border, bg = p.bg_lighter })
hi("FloatTitle",     { fg = p.bright_yellow, bg = p.bg_lighter, bold = true })
hi("Folded",         { fg = p.comment, bg = p.bg_light })
hi("NonText",        { fg = p.non_text })
hi("SpecialKey",     { fg = p.non_text })
hi("EndOfBuffer",    { fg = p.non_text })
hi("Whitespace",     { fg = p.non_text })

-- Search / substitute
hi("Search",         { fg = p.black, bg = p.bright_yellow })
hi("IncSearch",      { fg = p.black, bg = p.link })
hi("CurSearch",      { fg = p.black, bg = p.link, bold = true })
hi("Substitute",     { fg = p.black, bg = p.red })

-- Messages
hi("ErrorMsg",       { fg = p.error, bold = true })
hi("WarningMsg",     { fg = p.warn, bold = true })
hi("ModeMsg",        { fg = p.bold, bold = true })
hi("MoreMsg",        { fg = p.green })
hi("Question",       { fg = p.green })
hi("Title",          { fg = p.bright_blue, bold = true })
hi("Directory",      { fg = p.blue })

-- Popup menu (completion)
hi("Pmenu",          { fg = p.fg, bg = p.bg_lighter })
hi("PmenuSel",       { fg = p.selection_fg, bg = p.bg_visual })
hi("PmenuSbar",      { bg = p.bg_light })
hi("PmenuThumb",     { bg = p.bright_black })

-- Diff
hi("DiffAdd",        { bg = "#1a2e24" })
hi("DiffChange",     { bg = "#2a2518" })
hi("DiffDelete",     { fg = p.red, bg = "#2e1520" })
hi("DiffText",       { bg = "#3a3520", bold = true })

-- Spelling
hi("SpellBad",       { sp = p.red, undercurl = true })
hi("SpellCap",       { sp = p.yellow, undercurl = true })
hi("SpellLocal",     { sp = p.cyan, undercurl = true })
hi("SpellRare",      { sp = p.bright_magenta, undercurl = true })

-- Misc
hi("MatchParen",     { fg = p.bright_yellow, bg = p.bg_visual, bold = true })
hi("Conceal",        { fg = p.bright_black })
hi("WildMenu",       { fg = p.black, bg = p.bright_yellow })

-- ============================================================================
-- Syntax highlights
-- ============================================================================
hi("Comment",        { fg = p.comment, italic = true })

hi("Constant",       { fg = p.bright_red })
hi("String",         { fg = p.bright_green })
hi("Character",      { fg = p.bright_green })
hi("Number",         { fg = p.link })
hi("Boolean",        { fg = p.link })
hi("Float",          { fg = p.link })

hi("Identifier",     { fg = p.fg })
hi("Function",       { fg = p.blue, bold = true })

hi("Statement",      { fg = p.magenta })
hi("Conditional",    { fg = p.magenta })
hi("Repeat",         { fg = p.magenta })
hi("Label",          { fg = p.magenta })
hi("Operator",       { fg = p.bold })
hi("Keyword",        { fg = p.magenta, italic = true })
hi("Exception",      { fg = p.magenta })

hi("PreProc",        { fg = p.cyan })
hi("Include",        { fg = p.magenta })
hi("Define",         { fg = p.magenta })
hi("Macro",          { fg = p.cyan })
hi("PreCondit",      { fg = p.cyan })

hi("Type",           { fg = p.yellow })
hi("StorageClass",   { fg = p.yellow })
hi("Structure",      { fg = p.yellow })
hi("Typedef",        { fg = p.yellow })

hi("Special",        { fg = p.bright_magenta })
hi("SpecialChar",    { fg = p.bright_magenta })
hi("Tag",            { fg = p.red })
hi("Delimiter",      { fg = p.fg })
hi("SpecialComment", { fg = p.cyan, italic = true })
hi("Debug",          { fg = p.red })

hi("Underlined",     { fg = p.link, underline = true })
hi("Ignore",         { fg = p.bright_black })
hi("Error",          { fg = p.error, bold = true })
hi("Todo",           { fg = p.black, bg = p.bright_yellow, bold = true })

hi("Added",          { fg = p.added })
hi("Changed",        { fg = p.changed })
hi("Removed",        { fg = p.removed })

-- ============================================================================
-- Treesitter highlights
-- ============================================================================
hi("@variable",              { fg = p.fg })
hi("@variable.builtin",      { fg = p.red, italic = true })
hi("@variable.parameter",    { fg = p.bright_red })
hi("@variable.member",       { fg = p.cyan })

hi("@constant",              { fg = p.bright_red })
hi("@constant.builtin",      { fg = p.link })
hi("@constant.macro",        { fg = p.link })

hi("@module",                { fg = p.bright_cyan })
hi("@label",                 { fg = p.magenta })

hi("@string",                { fg = p.bright_green })
hi("@string.escape",         { fg = p.bright_magenta })
hi("@string.regexp",         { fg = p.bright_magenta })
hi("@string.special",        { fg = p.bright_magenta })
hi("@string.special.url",    { fg = p.link, underline = true })

hi("@character",             { fg = p.bright_green })
hi("@character.special",     { fg = p.bright_magenta })

hi("@boolean",               { fg = p.link })
hi("@number",                { fg = p.link })
hi("@number.float",          { fg = p.link })

hi("@type",                  { fg = p.yellow })
hi("@type.builtin",          { fg = p.yellow, italic = true })
hi("@type.definition",       { fg = p.yellow })
hi("@type.qualifier",        { fg = p.magenta })

hi("@attribute",             { fg = p.cyan })
hi("@property",              { fg = p.cyan })

hi("@function",              { fg = p.blue, bold = true })
hi("@function.builtin",      { fg = p.blue })
hi("@function.call",         { fg = p.blue })
hi("@function.macro",        { fg = p.cyan })
hi("@function.method",       { fg = p.blue })
hi("@function.method.call",  { fg = p.blue })

hi("@constructor",           { fg = p.yellow })
hi("@operator",              { fg = p.bold })

hi("@keyword",               { fg = p.magenta, italic = true })
hi("@keyword.coroutine",     { fg = p.magenta, italic = true })
hi("@keyword.function",      { fg = p.magenta, italic = true })
hi("@keyword.operator",      { fg = p.bold })
hi("@keyword.import",        { fg = p.magenta })
hi("@keyword.repeat",        { fg = p.magenta })
hi("@keyword.return",        { fg = p.magenta })
hi("@keyword.exception",     { fg = p.magenta })
hi("@keyword.conditional",   { fg = p.magenta })

hi("@punctuation.bracket",   { fg = p.fg })
hi("@punctuation.delimiter", { fg = p.fg })
hi("@punctuation.special",   { fg = p.bright_magenta })

hi("@comment",               { fg = p.comment, italic = true })
hi("@comment.todo",          { fg = p.black, bg = p.bright_yellow, bold = true })
hi("@comment.note",          { fg = p.black, bg = p.cyan, bold = true })
hi("@comment.warning",       { fg = p.black, bg = p.yellow, bold = true })
hi("@comment.error",         { fg = p.black, bg = p.red, bold = true })

hi("@markup.heading",        { fg = p.bright_blue, bold = true })
hi("@markup.heading.1",      { fg = p.bright_blue, bold = true })
hi("@markup.heading.2",      { fg = p.blue, bold = true })
hi("@markup.heading.3",      { fg = p.cyan, bold = true })
hi("@markup.heading.4",      { fg = p.bright_green, bold = true })
hi("@markup.heading.5",      { fg = p.green, bold = true })
hi("@markup.heading.6",      { fg = p.bright_black, bold = true })
hi("@markup.strong",         { bold = true })
hi("@markup.italic",         { italic = true })
hi("@markup.strikethrough",  { strikethrough = true })
hi("@markup.underline",      { underline = true })
hi("@markup.link",           { fg = p.link, underline = true })
hi("@markup.link.url",       { fg = p.link, underline = true })
hi("@markup.raw",            { fg = p.bright_green })
hi("@markup.list",           { fg = p.magenta })

hi("@tag",                   { fg = p.red })
hi("@tag.attribute",         { fg = p.yellow, italic = true })
hi("@tag.delimiter",         { fg = p.bright_black })

-- ============================================================================
-- LSP semantic tokens
-- ============================================================================
hi("@lsp.type.class",         { link = "@type" })
hi("@lsp.type.decorator",     { link = "@attribute" })
hi("@lsp.type.enum",          { link = "@type" })
hi("@lsp.type.enumMember",    { link = "@constant" })
hi("@lsp.type.function",      { link = "@function" })
hi("@lsp.type.interface",     { link = "@type" })
hi("@lsp.type.macro",         { link = "@function.macro" })
hi("@lsp.type.method",        { link = "@function.method" })
hi("@lsp.type.namespace",     { link = "@module" })
hi("@lsp.type.parameter",     { link = "@variable.parameter" })
hi("@lsp.type.property",      { link = "@property" })
hi("@lsp.type.struct",        { link = "@type" })
hi("@lsp.type.type",          { link = "@type" })
hi("@lsp.type.typeParameter", { link = "@type" })
hi("@lsp.type.variable",      { link = "@variable" })

-- ============================================================================
-- Diagnostics
-- ============================================================================
hi("DiagnosticError",          { fg = p.error })
hi("DiagnosticWarn",           { fg = p.warn })
hi("DiagnosticInfo",           { fg = p.info })
hi("DiagnosticHint",           { fg = p.hint })
hi("DiagnosticOk",             { fg = p.added })

hi("DiagnosticVirtualTextError", { fg = p.error, bg = "#2e1520" })
hi("DiagnosticVirtualTextWarn",  { fg = p.warn, bg = "#2a2518" })
hi("DiagnosticVirtualTextInfo",  { fg = p.info, bg = "#1a2530" })
hi("DiagnosticVirtualTextHint",  { fg = p.hint, bg = "#1a2a2b" })

hi("DiagnosticUnderlineError", { sp = p.error, undercurl = true })
hi("DiagnosticUnderlineWarn",  { sp = p.warn, undercurl = true })
hi("DiagnosticUnderlineInfo",  { sp = p.info, undercurl = true })
hi("DiagnosticUnderlineHint",  { sp = p.hint, undercurl = true })

hi("DiagnosticSignError",     { fg = p.error, bg = p.bg })
hi("DiagnosticSignWarn",      { fg = p.warn, bg = p.bg })
hi("DiagnosticSignInfo",      { fg = p.info, bg = p.bg })
hi("DiagnosticSignHint",      { fg = p.hint, bg = p.bg })

-- ============================================================================
-- LSP highlights
-- ============================================================================
hi("LspReferenceText",        { bg = p.bg_light })
hi("LspReferenceRead",        { bg = p.bg_light })
hi("LspReferenceWrite",       { bg = p.bg_visual })
hi("LspSignatureActiveParameter", { fg = p.link, bold = true })
hi("LspInfoBorder",           { fg = p.border })
hi("LspCodeLens",             { fg = p.comment })
hi("LspCodeLensSeparator",    { fg = p.non_text })

-- ============================================================================
-- Git signs (gitsigns.nvim)
-- ============================================================================
hi("GitSignsAdd",             { fg = p.added, bg = p.bg })
hi("GitSignsChange",          { fg = p.changed, bg = p.bg })
hi("GitSignsDelete",          { fg = p.removed, bg = p.bg })
hi("GitSignsAddNr",           { fg = p.added })
hi("GitSignsChangeNr",        { fg = p.changed })
hi("GitSignsDeleteNr",        { fg = p.removed })
hi("GitSignsAddLn",           { bg = "#1a2e24" })
hi("GitSignsChangeLn",        { bg = "#2a2518" })
hi("GitSignsDeleteLn",        { bg = "#2e1520" })

-- ============================================================================
-- Telescope
-- ============================================================================
hi("TelescopeNormal",         { fg = p.fg, bg = p.bg_lighter })
hi("TelescopeBorder",         { fg = p.border, bg = p.bg_lighter })
hi("TelescopeTitle",          { fg = p.bright_yellow, bold = true })
hi("TelescopePromptNormal",   { fg = p.fg, bg = p.bg_light })
hi("TelescopePromptBorder",   { fg = p.border, bg = p.bg_light })
hi("TelescopePromptTitle",    { fg = p.black, bg = p.blue, bold = true })
hi("TelescopePromptPrefix",   { fg = p.blue })
hi("TelescopeResultsNormal",  { fg = p.fg, bg = p.bg_lighter })
hi("TelescopeResultsBorder",  { fg = p.border, bg = p.bg_lighter })
hi("TelescopePreviewNormal",  { fg = p.fg, bg = p.bg })
hi("TelescopePreviewBorder",  { fg = p.border, bg = p.bg })
hi("TelescopePreviewTitle",   { fg = p.black, bg = p.green, bold = true })
hi("TelescopeSelection",      { bg = p.bg_visual })
hi("TelescopeMatching",       { fg = p.bright_yellow, bold = true })

-- ============================================================================
-- nvim-cmp
-- ============================================================================
hi("CmpItemAbbr",             { fg = p.fg })
hi("CmpItemAbbrMatch",        { fg = p.blue, bold = true })
hi("CmpItemAbbrMatchFuzzy",   { fg = p.blue, bold = true })
hi("CmpItemAbbrDeprecated",   { fg = p.bright_black, strikethrough = true })
hi("CmpItemKind",             { fg = p.bright_magenta })
hi("CmpItemMenu",             { fg = p.comment })
hi("CmpItemKindFunction",     { fg = p.blue })
hi("CmpItemKindMethod",       { fg = p.blue })
hi("CmpItemKindVariable",     { fg = p.fg })
hi("CmpItemKindKeyword",      { fg = p.magenta })
hi("CmpItemKindText",         { fg = p.bright_green })
hi("CmpItemKindProperty",     { fg = p.cyan })
hi("CmpItemKindUnit",         { fg = p.link })
hi("CmpItemKindSnippet",      { fg = p.bright_yellow })
hi("CmpItemKindClass",        { fg = p.yellow })
hi("CmpItemKindInterface",    { fg = p.yellow })
hi("CmpItemKindStruct",       { fg = p.yellow })
hi("CmpItemKindModule",       { fg = p.bright_cyan })

-- ============================================================================
-- indent-blankline / mini.indentscope
-- ============================================================================
hi("IblIndent",               { fg = p.non_text })
hi("IblScope",                { fg = p.bright_black })
hi("MiniIndentscopeSymbol",   { fg = p.bright_black })

-- ============================================================================
-- Which-key
-- ============================================================================
hi("WhichKey",                { fg = p.blue })
hi("WhichKeyGroup",           { fg = p.bright_magenta })
hi("WhichKeySeparator",       { fg = p.comment })
hi("WhichKeyDesc",            { fg = p.fg })
hi("WhichKeyFloat",           { bg = p.bg_lighter })

-- ============================================================================
-- Notify (nvim-notify)
-- ============================================================================
hi("NotifyERRORBorder",       { fg = p.error })
hi("NotifyERRORIcon",         { fg = p.error })
hi("NotifyERRORTitle",        { fg = p.error })
hi("NotifyWARNBorder",        { fg = p.warn })
hi("NotifyWARNIcon",          { fg = p.warn })
hi("NotifyWARNTitle",         { fg = p.warn })
hi("NotifyINFOBorder",        { fg = p.info })
hi("NotifyINFOIcon",          { fg = p.info })
hi("NotifyINFOTitle",         { fg = p.info })
hi("NotifyDEBUGBorder",       { fg = p.comment })
hi("NotifyDEBUGIcon",         { fg = p.comment })
hi("NotifyDEBUGTitle",        { fg = p.comment })
hi("NotifyTRACEBorder",       { fg = p.bright_magenta })
hi("NotifyTRACEIcon",         { fg = p.bright_magenta })
hi("NotifyTRACETitle",        { fg = p.bright_magenta })

-- ============================================================================
-- Noice
-- ============================================================================
hi("NoiceCmdline",            { fg = p.fg, bg = p.bg_lighter })
hi("NoiceCmdlinePopup",       { fg = p.fg, bg = p.bg_lighter })
hi("NoiceCmdlinePopupBorder", { fg = p.border })
hi("NoiceCmdlineIcon",        { fg = p.blue })
hi("NoiceConfirm",            { fg = p.fg, bg = p.bg_lighter })
hi("NoiceConfirmBorder",      { fg = p.border })

-- ============================================================================
-- Bufferline
-- ============================================================================
hi("BufferLineFill",          { bg = p.bg_light })
hi("BufferLineBackground",   { fg = p.bright_black, bg = p.bg_light })
hi("BufferLineBufferSelected",{ fg = p.fg, bg = p.bg, bold = true })
hi("BufferLineBufferVisible", { fg = p.comment, bg = p.bg })

-- ============================================================================
-- Lualine
-- ============================================================================
hi("lualine_transitional",    { bg = p.bg_light })

-- ============================================================================
-- Illuminate (vim-illuminate)
-- ============================================================================
hi("IlluminatedWordText",     { bg = p.bg_light })
hi("IlluminatedWordRead",     { bg = p.bg_light })
hi("IlluminatedWordWrite",    { bg = p.bg_visual })

-- ============================================================================
-- Lazy.nvim
-- ============================================================================
hi("LazyButton",              { fg = p.fg, bg = p.bg_light })
hi("LazyButtonActive",        { fg = p.black, bg = p.blue })
hi("LazyH1",                  { fg = p.black, bg = p.blue, bold = true })
hi("LazySpecial",             { fg = p.bright_yellow })

return M
