-- horoyoi: a 256-color (cterm) dark scheme with a transparent background.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "horoyoi"

-- palette: xterm-256 indices, named by hue
local c = {
    black    = 0,
    white    = 255,
    gray     = 244,
    silver   = 250,
    lavender = 146,
    sky      = 153,
    periwinkle = 111, -- unused, kept for later
    mint     = 194,
    peach    = 223,
    pink     = 225,
    orchid   = 219,
    salmon   = 217,
    rose     = 224,
    cream    = 230,
    lilac    = 183,
    -- backgrounds
    bg_green = 22,
    bg_red   = 52,
    bg_gray  = 236,
    bg_blue  = 24,
    bg_olive = 58,
}

local function hl(name, spec)
    vim.api.nvim_set_hl(0, name, spec)
end

local function link(name, target)
    hl(name, { link = target })
end

-- editor UI
-- bg = "none" lets the terminal background show through.
hl("Normal",       { ctermfg = c.white, bg = "none", ctermbg = "none" })
hl("NormalNC",     { bg = "none", ctermbg = "none" })
hl("SignColumn",   { bg = "none", ctermbg = "none" })
hl("LineNr",       { ctermfg = c.lavender })
hl("NonText",      { ctermfg = c.lavender })
hl("EndOfBuffer",  { ctermfg = c.lavender, bg = "none", ctermbg = "none" })

hl("StatusLine",   { bg = "none", ctermbg = "none", reverse = false })
hl("StatusLineNC", { bg = "none", ctermbg = "none", reverse = false })
-- Without an explicit ctermfg the separator falls back to Normal's 255 and
-- draws a glaring white bar; 244 is a mid gray that recedes.
hl("WinSeparator", { ctermfg = c.gray, bg = "none", ctermbg = "none" })
hl("VertSplit",    { ctermfg = c.gray, bg = "none", ctermbg = "none" })

hl("Cursor",       { ctermfg = c.black, ctermbg = c.white })
hl("TermCursor",   { ctermfg = c.black, ctermbg = c.white })
hl("Visual",       { ctermfg = c.black, ctermbg = c.white })
hl("Search",       { ctermfg = c.peach, ctermbg = c.bg_olive })
hl("MatchParen",   { ctermfg = c.black, ctermbg = c.sky })
hl("ModeMsg",      { ctermfg = c.lilac, bold = true })

-- Single source of the blue in neo-tree: NeoTreeDirectoryName and
-- NeoTreeDirectoryIcon link to Directory, and NeoTreeFileIcon links to the
-- latter. Everything else in the tree either inherits Normal or is defined
-- with guifg only — dead under termguicolors=false — so it stays white.
-- Retinting Directory alone keeps the default blue/white split intact.
--
-- The gui fg is inert here (termguicolors is off) but must be present:
-- neo-tree decides whether to link by probing the target's *gui* color, and
-- a cterm-only Directory reads as "unset", which would drop the link and
-- leave directories white. #afd7ff is the truecolor twin of 153.
hl("Directory",    { fg = "#afd7ff", ctermfg = c.sky })

-- neo-tree's own defaults for these are guifg-only, which renders as plain
-- white here. Defining them up front also stops neo-tree from installing
-- its defaults, since it only fills in groups that are still unset.
-- A git-ignored entry is drawn with NeoTreeGitIgnored instead of its
-- file or directory color, so ignored directories recede in gray. Text
-- strokes are thinner than separator lines and read darker at the same
-- index, hence 250 here against 244 for separators.
hl("NeoTreeGitIgnored",     { ctermfg = c.silver })
link("NeoTreeDotfile",      "Comment")
link("NeoTreeGitAdded",     "Added")
link("NeoTreeGitStaged",    "Added")
link("NeoTreeGitModified",  "Changed")
link("NeoTreeGitUnstaged",  "Changed")
link("NeoTreeGitRenamed",   "Changed")
link("NeoTreeGitDeleted",   "Removed")
hl("NeoTreeGitUntracked",   { ctermfg = c.mint, italic = true })
hl("NeoTreeGitConflict",    { ctermfg = c.salmon, bold = true })
hl("NeoTreeModified",       { ctermfg = c.peach })
hl("NeoTreeDimText",        { ctermfg = c.gray })
hl("NeoTreeMessage",        { ctermfg = c.gray, italic = true })

-- Title of the bufferline offset column sitting above the tree.
hl("HoroyoiTitle", { ctermfg = c.white, bold = true, bg = "none", ctermbg = "none" })

-- diff
-- Diff backgrounds only, no ctermfg, so syntax colors stay readable.
-- Without these, Neovim's defaults (ctermbg 10/14) are used, which are glaring
-- light green/cyan. codediff.nvim reads DiffAdd/DiffDelete as its line color
-- and uses fixed 28/88 for the char-level highlight on top.
hl("DiffAdd",    { ctermbg = c.bg_green })
hl("DiffDelete", { ctermbg = c.bg_red })
hl("DiffChange", { ctermbg = c.bg_gray })
hl("DiffText",   { ctermbg = c.bg_blue })

-- Foreground counterparts used by git signs and file trees. Neovim's
-- defaults here are the bright ANSI 9/10/14.
hl("Added",   { ctermfg = c.mint })
hl("Changed", { ctermfg = c.peach })
hl("Removed", { ctermfg = c.salmon })

-- legacy syntax groups
hl("Comment",      { ctermfg = c.lavender })
hl("Statement",    { ctermfg = c.sky, bold = true })
hl("StorageClass", { ctermfg = c.sky, bold = true })
hl("Function",     { ctermfg = c.white, bold = true })
hl("Type",         { ctermfg = c.sky })
hl("String",       { ctermfg = c.peach })
hl("Constant",     { ctermfg = c.mint })
hl("Number",       { ctermfg = c.mint })
hl("Boolean",      { ctermfg = c.mint })
hl("Operator",     { ctermfg = c.white })
hl("Delimiter",    { ctermfg = c.white })

-- tree-sitter: keywords and types
hl("@keyword",           { ctermfg = c.sky, bold = true })
hl("@attribute.builtin", { ctermfg = c.sky, bold = true })
link("@type",            "Type")
link("@type.builtin",    "@type")
hl("@constructor",       { ctermfg = c.sky })
hl("@module",            { ctermfg = c.white })
hl("@module.builtin",    { ctermfg = c.sky })

-- tree-sitter: names
-- C captures struct fields as @property, other parsers as
-- @variable.member; both are names, not types.
hl("@variable",          { ctermfg = c.pink })
hl("@variable.builtin",  { ctermfg = c.orchid })
link("@variable.member", "@variable")
link("@property",        "@variable.member")
hl("@constant.builtin",  { ctermfg = c.mint })

-- Only definitions are bold; calls stay plain so they do not crowd
-- the line.
link("@function",             "Function")
link("@function.method",      "@function")
hl("@function.call",          { ctermfg = c.white })
link("@function.method.call", "@function.call")
hl("@function.builtin",       { ctermfg = c.sky })

-- tree-sitter: strings and special characters
hl("@string.regexp",       { ctermfg = c.salmon })
link("@string.escape",     "String")
hl("@string.special",      { ctermfg = c.pink })
hl("@character.special",   { ctermfg = c.orchid })
hl("@punctuation.special", { ctermfg = c.white })

-- tree-sitter: markup and tags
hl("@tag",              { ctermfg = c.rose })
hl("@tag.attribute",    { ctermfg = c.cream })
hl("@tag.delimiter",    { ctermfg = c.lavender })
hl("@markup.raw",       { ctermfg = c.lilac })
hl("@markup.raw.block", { ctermfg = c.pink })
hl("@markup.list",      { ctermfg = c.pink })
hl("@markup.quote",     { ctermfg = c.white })
