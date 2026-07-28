require("config.options")
require("config.keymaps")
require("config.autocmds")

-- Set before lazy.setup(): plugins register their own highlight groups on
-- setup, and a colorscheme applied afterwards would clear them.
vim.cmd.colorscheme("horoyoi")

-- lazy.nvim bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = { { import = "plugins" } },
    change_detection = { notify = false },
})
