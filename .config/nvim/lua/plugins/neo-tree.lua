return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "MunifTanjim/nui.nvim",
    },
    -- Must load at startup, not on keypress: hijacking netrw only works if
    -- neo-tree is already loaded when a directory buffer is opened (`nvim .`).
    lazy = false,
    keys = {
        { "<leader>e", ":Neotree toggle<CR>", silent = true, desc = "Toggle file explorer" },
    },
    opts = {
        -- Leaving a lone tree window behind after closing the last file just
        -- gets in the way of :q.
        close_if_last_window = true,
        sort_case_insensitive = true,

        default_component_configs = {
            -- Plain ASCII markers: no nerd font is assumed.
            icon = {
                folder_closed = "[+]",
                folder_open   = "[-]",
                folder_empty  = "[ ]",
                default       = " ",
                highlight     = "NeoTreeFileIcon",
            },
            git_status = {
                symbols = {
                    added     = "A",
                    modified  = "M",
                    deleted   = "D",
                    renamed   = "R",
                    untracked = "U",
                    ignored   = "I",
                    unstaged  = "G",
                    staged    = "S",
                    conflict  = "C",
                },
            },
        },
        filesystem = {
            filtered_items = {
                hide_dotfiles = false,
                hide_gitignored = false,
            },
            follow_current_file = {
                enabled = true,
                leave_dirs_open = false,
            },
            -- OS-level watchers instead of autocmds: picks up changes made
            -- outside nvim (git checkout, another editor) without a manual R.
            use_libuv_file_watcher = true,
        },
    },
}
