return {
    "nvim-lualine/lualine.nvim",
    dependencies = { 'nvim-tree/nvim-web-devicons' },

    opts = {
        options = {
            theme = "catppuccin",
            globalstatus = true,
            disabled_filetypes = { statusline = { "dashboard", "alpha", "ministarter", "snacks_dashboard" } },
        },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { "branch" },

            lualine_c = {
                "diagnostics",
                { "filetype", icon_only = true, separator = "", padding = { left = 1, right = 0 } },
            },

            lualine_x = {"diff"},
            source = function()
                local gitsigns = vim.b.gitsigns_status_dict
                if gitsigns then
                    return {
                        added = gitsigns.added,
                        modified = gitsigns.changed,
                        removed = gitsigns.removed,
                    }
                end
            end,
            lualine_y = {
                { "progress", separator = " ", padding = { left = 1, right = 0 } },
                { "location", padding = { left = 0, right = 1 } },
            },
            lualine_z = {
                function()
                    return " " .. os.date("%R")
                end,
            },
        },
      extensions = { "neo-tree", "lazy", "fzf" },
    },

    config = function()
        require('lualine').setup()
    end
}
