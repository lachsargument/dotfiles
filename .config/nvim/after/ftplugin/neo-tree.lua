-- The global statusline's ruler and flags are noise in a file tree, so this
-- window gets a plain label instead.
--
-- 'statusline' is window-local, and at ftplugin time neo-tree has not yet
-- moved the buffer into its final window — so defer, then set it on whatever
-- window ends up displaying this buffer.
local buf = vim.api.nvim_get_current_buf()

vim.schedule(function()
    if not vim.api.nvim_buf_is_valid(buf) then
        return
    end
    for _, win in ipairs(vim.fn.win_findbuf(buf)) do
        vim.wo[win].statusline = "Neo-tree"
    end
end)
