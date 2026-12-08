return {
    -- codediff downloads its prebuilt diff library on first :CodeDiff,
    -- so no build step is needed here.
    { "esmuellert/codediff.nvim", cmd = "CodeDiff" },
    {
        "georgeguimaraes/review.nvim",
        version = "*",
        dependencies = {
            "esmuellert/codediff.nvim",
            "MunifTanjim/nui.nvim",
        },
        -- VeryLazy rather than cmd: notes from earlier sessions only show
        -- in buffers once the plugin is loaded.
        event = "VeryLazy",
        keys = {
            { "<leader>rr", "<cmd>Review<cr>", desc = "Review working tree" },
            { "<leader>rc", "<cmd>Review commits<cr>", desc = "Review commits" },
            { "<leader>rb", "<cmd>Review branch<cr>", desc = "Review branch" },
            -- ":" instead of <cmd> so visual mode expands to a range note.
            { "<leader>rn", ":Review note<cr>", mode = { "n", "v" }, desc = "Review: note here" },
            { "<leader>re", "<cmd>Review edit<cr>", desc = "Review: edit comment" },
            { "<leader>rd", "<cmd>Review delete<cr>", desc = "Review: delete comment" },
            { "<leader>rx", "<cmd>Review export<cr>", desc = "Review: export" },
        },
        opts = {
            comment_types = {
                -- The default "⚠️" carries U+FE0F, which forces color-emoji
                -- presentation, so Ghostty skips the monochrome Noto Emoji
                -- fallback. Bare U+26A0 is text presentation and uses it.
                issue = { icon = "\u{26a0}" },
            },
        },
    },
}
