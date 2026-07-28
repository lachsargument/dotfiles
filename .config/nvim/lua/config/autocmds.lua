-- dynamic cursor shape in insert mode
local function update_cursor_shape()
    local cursor = vim.api.nvim_win_get_cursor(0)
    local line = vim.api.nvim_get_current_line()
    local col = cursor[2]

    local char_at = line:sub(col + 1, col + 1)
    local char_before = line:sub(col, col)
    local brackets = "()[]{}<>"

    local is_bracket = (char_at ~= "" and brackets:find(char_at, 1, true) ~= nil) or
                       (char_before ~= "" and brackets:find(char_before, 1, true) ~= nil)

    -- A block cursor next to a bracket keeps the matchparen highlight visible.
    if is_bracket then
        vim.opt.guicursor:append("i:block-Cursor")
    else
        vim.opt.guicursor:remove("i:block-Cursor")
    end
end

local cursor_group = vim.api.nvim_create_augroup("InsertCursorBracket", { clear = true })
vim.api.nvim_create_autocmd({ "CursorMovedI", "InsertEnter" }, {
    group = cursor_group,
    callback = update_cursor_shape,
})
vim.api.nvim_create_autocmd("InsertLeave", {
    group = cursor_group,
    callback = function()
        vim.opt.guicursor:remove("i:block-Cursor")
    end,
})
