local opt = vim.opt

opt.maxmempattern = 2000

opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.softtabstop = 4
opt.number = true
opt.background = "dark"

-- Colors are authored as 256-color cterm attributes, so truecolor stays off.
opt.termguicolors = false

opt.clipboard = "unnamedplus"
vim.o.statusline = vim.o.statusline .. " %{winwidth(0)}"
