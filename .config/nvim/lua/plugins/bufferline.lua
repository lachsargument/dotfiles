return {
    { "famiu/bufdelete.nvim" },
    {
        "akinsho/bufferline.nvim",
        version = "*",
        opts = {
            options = {
                mode = "buffers",
                always_show_bufferline = false,

                -- No nerd font anywhere in this config: text markers only.
                show_buffer_icons = false,
                show_buffer_close_icons = false,
                show_close_icon = false,
                modified_icon = "[+]",
                separator_style = "thin",

                indicator = { icon = "▎", style = "icon" },

                -- Long paths get elided from the left, keeping the distinctive
                -- tail of the name visible.
                max_name_length = 24,
                max_prefix_length = 12,
                truncate_names = true,
                tab_size = 16,
                enforce_regular_tabs = false,

                custom_filter = function(buf_number)
                    if vim.bo[buf_number].filetype == "neo-tree" then
                        return false
                    end
                    return true
                end,

                offsets = {
                    {
                        filetype = "neo-tree",
                        text = "File Explorer",
                        text_align = "left",
                        highlight = "HoroyoiTitle",
                        separator = true,
                    },
                },
            },

            -- cterm-only: this config runs with termguicolors off. Palette
            -- follows colors/horoyoi.lua — 255 active, 146 dim, 153 accent,
            -- 244 separators. ctermbg "none" keeps the bar transparent.
            highlights = {
                fill = { ctermfg = 146, ctermbg = "none" },

                background = { ctermfg = 146, ctermbg = "none" },
                buffer_visible = { ctermfg = 255, ctermbg = "none" },
                -- Active tab is a solid light-blue block with dark navy text.
                -- Swap 153/17 to invert it (deep blue block, light text).
                buffer_selected = {
                    ctermfg = 17,
                    ctermbg = 153,
                    bold = true,
                    italic = false,
                },

                modified = { ctermfg = 194, ctermbg = "none" },
                modified_visible = { ctermfg = 194, ctermbg = "none" },
                modified_selected = { ctermfg = 17, ctermbg = 153, bold = true },

                duplicate = { ctermfg = 146, ctermbg = "none", italic = false },
                duplicate_visible = { ctermfg = 146, ctermbg = "none", italic = false },
                duplicate_selected = { ctermfg = 17, ctermbg = 153, italic = false },

                separator = { ctermfg = 244, ctermbg = "none" },
                separator_visible = { ctermfg = 244, ctermbg = "none" },
                separator_selected = { ctermfg = 153, ctermbg = 153 },
                offset_separator = { ctermfg = 244, ctermbg = "none" },

                -- The block itself marks the active buffer, so the indicator
                -- bar is hidden into its background.
                indicator_selected = { ctermfg = 153, ctermbg = 153 },
                indicator_visible = { ctermfg = 244, ctermbg = "none" },

                tab = { ctermfg = 146, ctermbg = "none" },
                tab_selected = { ctermfg = 153, ctermbg = "none", bold = true },
                tab_separator = { ctermfg = 244, ctermbg = "none" },
                tab_separator_selected = { ctermfg = 244, ctermbg = "none" },

                trunc_marker = { ctermfg = 146, ctermbg = "none" },
            },
        },
    },
}
