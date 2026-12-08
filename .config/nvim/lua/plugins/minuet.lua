return {
    "milanglacier/minuet-ai.nvim",
    -- Disabled but kept: flip to true to bring local FIM completion back.
    enabled = false,
    dependencies = { "nvim-lua/plenary.nvim" },
    -- load only when entering insert mode
    event = "InsertEnter",
    cmd = "Minuet",
    keys = {
        { "<leader>mt", "<cmd>Minuet virtualtext toggle<cr>", desc = "Toggle FIM virtualtext" },
    },
    opts = {
        provider = "openai_fim_compatible",
        -- single candidate for low-latency local inference
        n_completions = 1,
        context_window = 4096,
        throttle = 400,
        debounce = 200,
        notify = "warn",

        provider_options = {
            openai_fim_compatible = {
                api_key = "TERM",
                name = "Ollama",
                end_point = "http://localhost:11434/v1/completions",
                model = "qwen2.5-coder:1.5b-base",
                stream = true,
                optional = {
                    max_tokens = 128,
                    top_p = 0.9,
                },
            },
        },

        virtualtext = {
            auto_trigger_ft = { "*" },
            auto_trigger_ignore_ft = { "neo-tree", "markdown", "text", "help" },
            keymap = {
                accept = "<A-a>",
                accept_line = "<A-l>",
                accept_n_lines = "<A-z>",
                prev = "<A-[>",
                next = "<A-]>",
                dismiss = "<A-e>",
            },
        },
    },
}
