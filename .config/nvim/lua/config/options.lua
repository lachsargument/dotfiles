local opt = vim.opt

-- Treat ambiguous .h headers as C, not C++, so after/ftplugin/c.lua
-- (tabs, 8 wide) applies to them instead of the C++ default.
vim.g.c_syntax_for_h = 1

opt.maxmempattern = 2000

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.softtabstop = 4
opt.number = true
opt.relativenumber = true
opt.background = "dark"

-- Colors are authored as 256-color cterm attributes, so truecolor stays off.
opt.termguicolors = false

opt.clipboard = "unnamedplus"
vim.o.statusline = vim.o.statusline .. " %{winwidth(0)}"
