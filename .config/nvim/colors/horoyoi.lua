-- horoyoi: a 256-color (cterm) dark scheme with a transparent background.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "horoyoi"

local api = vim.api

api.nvim_set_hl(0, "Comment", { ctermfg = 146 })
api.nvim_set_hl(0, "LineNr",  { ctermfg = 146 })
api.nvim_set_hl(0, "NonText", { ctermfg = 146 })
api.nvim_set_hl(0, "EndOfBuffer", { ctermfg = 146, bg = "none", ctermbg = "none" })

api.nvim_set_hl(0, "Statement",    { ctermfg = 153, bold = true })
api.nvim_set_hl(0, "Function",     { ctermfg = 153, bold = true })
api.nvim_set_hl(0, "Type",         { ctermfg = 255 })
api.nvim_set_hl(0, "StorageClass", { ctermfg = 153, bold = true })

api.nvim_set_hl(0, "String",       { ctermfg = 223 })

api.nvim_set_hl(0, "Number",       { ctermfg = 194 })
api.nvim_set_hl(0, "Boolean",      { ctermfg = 194 })
api.nvim_set_hl(0, "Constant",     { ctermfg = 194 })

api.nvim_set_hl(0, "Operator",     { ctermfg = 255 })
api.nvim_set_hl(0, "Delimiter",    { ctermfg = 255 })

-- bg = "none" lets the terminal background show through.
api.nvim_set_hl(0, "Normal",       { ctermfg = 255, bg = "none", ctermbg = "none" })
api.nvim_set_hl(0, "NormalNC",     { bg = "none", ctermbg = "none" })
api.nvim_set_hl(0, "SignColumn",   { bg = "none", ctermbg = "none" })

api.nvim_set_hl(0, "StatusLine",   { bg = "none", ctermbg = "none", reverse = false })
api.nvim_set_hl(0, "StatusLineNC", { bg = "none", ctermbg = "none", reverse = false })
-- Without an explicit ctermfg the separator falls back to Normal's 255 and
-- draws a glaring white bar; 244 is a mid gray that recedes.
api.nvim_set_hl(0, "WinSeparator", { ctermfg = 244, bg = "none", ctermbg = "none" })
api.nvim_set_hl(0, "VertSplit",    { ctermfg = 244, bg = "none", ctermbg = "none" })

api.nvim_set_hl(0, "Search",       { ctermbg = 22, ctermfg = 223 })
api.nvim_set_hl(0, "Visual",       { ctermbg = 255, ctermfg = 0 })
api.nvim_set_hl(0, "ModeMsg",      { ctermfg = 183, bold = true })
api.nvim_set_hl(0, "MatchParen",   { ctermbg = 153, ctermfg = 0 })
api.nvim_set_hl(0, "Cursor",       { ctermbg = 255, ctermfg = 0 })
api.nvim_set_hl(0, "TermCursor",   { ctermbg = 255, ctermfg = 0 })

-- tree-sitter captures
api.nvim_set_hl(0, "@string.regexp", { ctermfg = 217 })
api.nvim_set_hl(0, "@variable.builtin", { ctermfg = 219 })
api.nvim_set_hl(0, "@function.builtin", { ctermfg = 153 })
api.nvim_set_hl(0, "@type.builtin", { ctermfg = 153 })
api.nvim_set_hl(0, "@constant.builtin", { ctermfg = 194 })
api.nvim_set_hl(0, "@keyword", { ctermfg = 153, bold = true })
api.nvim_set_hl(0, "@attribute.builtin", { ctermfg = 153, bold = true })

api.nvim_set_hl(0, "@string.escape", { ctermfg = 225 })
api.nvim_set_hl(0, "@string.special", { ctermfg = 225 })
api.nvim_set_hl(0, "@punctuation.special", { ctermfg = 225 })
api.nvim_set_hl(0, "@variable", { ctermfg = 225 })
api.nvim_set_hl(0, "@variable.member", { ctermfg = 225 })

api.nvim_set_hl(0, "@module", { ctermfg = 255 })
api.nvim_set_hl(0, "@module.builtin", { ctermfg = 153 })

api.nvim_set_hl(0, "@function", { ctermfg = 255 })
api.nvim_set_hl(0, "@function.call", { ctermfg = 255 })
api.nvim_set_hl(0, "@function.method", { ctermfg = 255 })
api.nvim_set_hl(0, "@function.method.call", { ctermfg = 255 })

api.nvim_set_hl(0, "@constructor", { ctermfg = 153 })
api.nvim_set_hl(0, "@property", { ctermfg = 153 })

api.nvim_set_hl(0, "@tag.delimiter", { ctermfg = 146 })
api.nvim_set_hl(0, "@tag", { ctermfg = 224 })
api.nvim_set_hl(0, "@tag.attribute", { ctermfg = 230 })
api.nvim_set_hl(0, "@markup.raw", { ctermfg = 223 })
api.nvim_set_hl(0, "@markup.list", { ctermfg = 225 })
api.nvim_set_hl(0, "@markup.raw.block", { ctermfg = 225 })
api.nvim_set_hl(0, "@markup.quote", { ctermfg = 255 })

-- Single source of the blue in neo-tree: NeoTreeDirectoryName and
-- NeoTreeDirectoryIcon link to Directory, and NeoTreeFileIcon links to the
-- latter. Everything else in the tree either inherits Normal or is defined
-- with guifg only — dead under termguicolors=false — so it stays white.
-- Retinting Directory alone keeps the default blue/white split intact.
--
-- The gui fg is inert here (termguicolors is off) but must be present:
-- neo-tree decides whether to link by probing the target's *gui* color, and
-- a cterm-only Directory reads as "unset", which would drop the link and
-- leave directories white. #87afff is the truecolor twin of 153.
api.nvim_set_hl(0, "Directory", { fg = "#87afff", ctermfg = 153 })

-- Title of the bufferline offset column sitting above the tree.
api.nvim_set_hl(0, "HoroyoiTitle", { ctermfg = 255, bold = true, bg = "none", ctermbg = "none" })
