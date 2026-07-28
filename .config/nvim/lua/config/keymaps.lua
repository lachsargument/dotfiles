-- buffer / bufferline
vim.keymap.set("n", "<leader>x", function()
    -- Closing the tree buffer would leave a dangling split, so ignore it here.
    if vim.bo.filetype == "neo-tree" then
        return
    end
    vim.cmd("Bdelete")
end, { silent = true, desc = "Delete buffer gently" })

vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { silent = true })
vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { silent = true })

-- inspect highlight group under cursor
vim.keymap.set("n", "<F10>", function()
    local pos = vim.api.nvim_win_get_cursor(0)
    local row, col = pos[1] - 1, pos[2]

    local captures = vim.treesitter.get_captures_at_pos(0, row, col)
    local ts_msg = "Tree-sitter: None"
    if #captures > 0 then
        local names = {}
        for _, capture in ipairs(captures) do
            table.insert(names, "@" .. capture.capture)
        end
        ts_msg = "Tree-sitter: " .. table.concat(names, ", ")
    end

    local syn_id = vim.fn.synID(pos[1], pos[2] + 1, 1)
    local syn_msg = "Syntax: " .. vim.fn.synIDattr(syn_id, "name")
    local trans_id = vim.fn.synIDtrans(syn_id)
    local trans_msg = "Link: " .. vim.fn.synIDattr(trans_id, "name")

    print(ts_msg .. " | " .. syn_msg .. " | " .. trans_msg)
end, { desc = "Inspect Highlight Group" })
