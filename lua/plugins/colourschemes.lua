return {
    {
        "catppuccin/nvim",
        tag = "v1.10.0", -- FIX STRANGE BUFFERLINE BUG
        name = "catppuccin",
        priority = 1000,
        opts = {
            transparent_background = true,

            integrations = {
                cmp = true,
                gitsigns = true,
                harpoon = true,
                illuminate = true,
                indent_blankline = {
                    enabled = false,
                    scope_color = "sapphire",
                    colored_indent_levels = false,
                },
                mason = true,
                native_lsp = { enabled = true },
                notify = true,
                neotree = true,
                symbols_outline = true,
                telescope = true,
                treesitter = true,
                treesitter_context = true,
            },
        },
    },
    {
        "ellisonleao/gruvbox.nvim",
        priority = 1000,
        config = true,
        opts = { },
    },
}
