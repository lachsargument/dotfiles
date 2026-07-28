return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
        local status_ok, ts = pcall(require, "nvim-treesitter")
        if not status_ok then
            vim.notify("failed to load nvim-treesitter", vim.log.levels.ERROR)
            return
        end
        ts.setup()
        -- ts.install({
        --     "c", "python", "lua", "vim", "vimdoc", "query",
        --     "javascript", "typescript", "html", "css", "json",
        --     "markdown", "markdown_inline", "bash"
        -- })

        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
