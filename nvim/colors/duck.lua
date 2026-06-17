-- Port of the Helix "duck" theme.
-- Muted dark background, warm text, brown accents, green selections.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "duck"
vim.o.background = "dark"

local c = {
  bg = "#161616",
  fg = "#d9c9ac",
  grey = "#666666",
  dark_grey = "#191919",
  yellow = "#f2e0c0",
  brown = "#ac7151",
  pink = "#fdc0ce",
  green = "#51ac71",
  dark_green = "#285638",
  error = "#ce4141",
  warning = "#cece41",
  info = "#4141ce",
  hint = "#666666",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Base UI
hi("Normal", { fg = c.fg, bg = c.bg })
hi("NormalNC", { fg = c.fg, bg = c.bg })
hi("Cursor", { fg = c.bg, bg = c.green })
hi("CursorLine", { bg = c.dark_grey })
hi("CursorColumn", { bg = c.dark_grey })
hi("ColorColumn", { bg = c.dark_grey })
hi("LineNr", { fg = c.grey, bg = c.bg })
hi("CursorLineNr", { fg = c.fg, bg = c.bg, bold = true })
hi("SignColumn", { fg = c.grey, bg = c.bg })
hi("FoldColumn", { fg = c.grey, bg = c.bg })
hi("VertSplit", { fg = c.dark_grey, bg = c.bg })
hi("WinSeparator", { fg = c.dark_grey, bg = c.bg })
hi("EndOfBuffer", { fg = c.dark_grey, bg = c.bg })
hi("NonText", { fg = c.grey, bg = c.bg })
hi("SpecialKey", { fg = c.grey, bg = c.bg })
hi("Visual", { fg = c.fg, bg = c.dark_green })
hi("Search", { fg = c.bg, bg = c.green })
hi("IncSearch", { fg = c.bg, bg = c.brown })
hi("CurSearch", { fg = c.bg, bg = c.green })
hi("MatchParen", { fg = c.fg, bg = c.dark_green, bold = true })

-- Status and menus
hi("StatusLine", { fg = c.fg, bg = c.dark_grey })
hi("StatusLineNC", { fg = c.grey, bg = c.bg })
hi("ModeMsg", { fg = c.grey })
hi("MsgArea", { fg = c.fg, bg = c.bg })
hi("MoreMsg", { fg = c.green })
hi("Question", { fg = c.brown })
hi("Pmenu", { fg = c.fg, bg = c.dark_grey })
hi("PmenuSel", { fg = c.fg, bg = c.dark_green })
hi("PmenuSbar", { bg = c.dark_grey })
hi("PmenuThumb", { bg = c.grey })
hi("WildMenu", { fg = c.bg, bg = c.brown })

-- Syntax
hi("Comment", { fg = c.grey, italic = true })
hi("Constant", { fg = c.brown })
hi("String", { fg = c.brown })
hi("Character", { fg = c.brown })
hi("Number", { fg = c.brown })
hi("Boolean", { fg = c.brown })
hi("Float", { fg = c.brown })
hi("Identifier", { fg = c.fg })
hi("Function", { fg = c.fg })
hi("Statement", { fg = c.grey })
hi("Conditional", { fg = c.grey })
hi("Repeat", { fg = c.grey })
hi("Label", { fg = c.grey })
hi("Operator", { fg = c.grey })
hi("Keyword", { fg = c.grey })
hi("Exception", { fg = c.grey })
hi("PreProc", { fg = c.grey })
hi("Include", { fg = c.grey })
hi("Define", { fg = c.grey })
hi("Macro", { fg = c.grey })
hi("PreCondit", { fg = c.grey })
hi("Type", { fg = c.fg })
hi("StorageClass", { fg = c.fg })
hi("Structure", { fg = c.fg })
hi("Typedef", { fg = c.fg })
hi("Special", { fg = c.grey })
hi("Delimiter", { fg = c.grey })
hi("Underlined", { fg = c.fg, underline = true })
hi("Todo", { fg = c.warning, bold = true })
hi("Title", { fg = c.brown, bold = true })

-- Diagnostics and LSP
hi("Error", { fg = c.error })
hi("ErrorMsg", { fg = c.error })
hi("WarningMsg", { fg = c.warning })
hi("DiagnosticError", { fg = c.error })
hi("DiagnosticWarn", { fg = c.warning })
hi("DiagnosticInfo", { fg = c.info })
hi("DiagnosticHint", { fg = c.hint })
hi("DiagnosticUnderlineError", { sp = c.error, undercurl = true })
hi("DiagnosticUnderlineWarn", { sp = c.warning, undercurl = true })
hi("DiagnosticUnderlineInfo", { sp = c.info, undercurl = true })
hi("DiagnosticUnderlineHint", { sp = c.hint, undercurl = true })

-- Diff
hi("DiffAdd", { fg = c.green, bg = c.bg })
hi("DiffChange", { fg = c.fg, bg = c.dark_grey })
hi("DiffDelete", { fg = c.error, bg = c.bg })
hi("DiffText", { fg = c.warning, bg = c.dark_grey })

-- Markdown
hi("markdownHeadingDelimiter", { fg = c.grey })
hi("markdownH1", { fg = c.brown, bold = true })
hi("markdownH2", { fg = c.brown, bold = true })
hi("markdownH3", { fg = c.brown })
hi("markdownH4", { fg = c.brown })
hi("markdownListMarker", { fg = c.grey })
hi("markdownBlockquote", { fg = c.grey, italic = true })
hi("markdownCode", { fg = c.grey })
hi("markdownCodeBlock", { fg = c.grey })
hi("markdownLinkText", { fg = c.fg, underline = true })
hi("markdownUrl", { fg = c.grey })

-- Treesitter captures
hi("@comment", { link = "Comment" })
hi("@string", { link = "String" })
hi("@number", { link = "Number" })
hi("@boolean", { link = "Boolean" })
hi("@constant", { link = "Constant" })
hi("@keyword", { link = "Keyword" })
hi("@keyword.function", { link = "Keyword" })
hi("@operator", { link = "Operator" })
hi("@punctuation", { fg = c.grey })
hi("@punctuation.bracket", { fg = c.grey })
hi("@punctuation.delimiter", { fg = c.grey })
hi("@function", { fg = c.fg })
hi("@function.call", { fg = c.fg })
hi("@variable", { fg = c.fg })
hi("@type", { fg = c.fg })
hi("@tag", { fg = c.grey })
hi("@tag.delimiter", { fg = c.grey })
hi("@markup.heading", { fg = c.brown, bold = true })
hi("@markup.heading.marker", { fg = c.grey })
hi("@markup.link", { fg = c.fg, underline = true })
hi("@markup.raw", { fg = c.grey })
hi("@markup.quote", { fg = c.grey, italic = true })
hi("@markup.list", { fg = c.grey })

-- Common plugins
hi("TelescopeNormal", { fg = c.fg, bg = c.bg })
hi("TelescopeBorder", { fg = c.dark_grey, bg = c.bg })
hi("TelescopeSelection", { fg = c.fg, bg = c.dark_green })
hi("TelescopeMatching", { fg = c.brown, bold = true })
hi("NvimTreeNormal", { fg = c.fg, bg = c.bg })
hi("NvimTreeFolderName", { fg = c.fg })
hi("NvimTreeOpenedFolderName", { fg = c.brown, bold = true })
hi("NvimTreeGitDirty", { fg = c.brown })
hi("NvimTreeGitNew", { fg = c.green })
hi("NvimTreeGitDeleted", { fg = c.error })
hi("CmpItemAbbrMatch", { fg = c.brown, bold = true })
hi("CmpItemAbbrMatchFuzzy", { fg = c.green, bold = true })
hi("CmpItemKind", { fg = c.grey })

vim.g.terminal_color_0 = c.dark_grey
vim.g.terminal_color_1 = c.error
vim.g.terminal_color_2 = c.green
vim.g.terminal_color_3 = c.warning
vim.g.terminal_color_4 = c.info
vim.g.terminal_color_5 = c.brown
vim.g.terminal_color_6 = c.pink
vim.g.terminal_color_7 = c.fg
vim.g.terminal_color_8 = c.grey
vim.g.terminal_color_9 = c.error
vim.g.terminal_color_10 = c.green
vim.g.terminal_color_11 = c.yellow
vim.g.terminal_color_12 = c.info
vim.g.terminal_color_13 = c.brown
vim.g.terminal_color_14 = c.pink
vim.g.terminal_color_15 = c.fg
