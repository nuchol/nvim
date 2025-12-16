vim.keymap.set('n', '<leader>e', ':Neotree focus<CR>', { silent = true })
vim.keymap.set('n', '<C-n>', ':Neotree toggle<CR>', { silent = true })

return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
        "MunifTanjim/nui.nvim",
    },

    lazy = false,
    opts = {
        enable_cursor_hijack = true,
        hide_root_node = true,
        popup_border_style = "rounded",

        filesystem = {
            filtered_items = {
                visible = false, -- when true, they will just be displayed differently than normal items
                hide_dotfiles = true,
                hide_gitignored = true,
                hide_hidden = true, -- only works on Windows for hidden files/directories
            },
        },

        window = {
            width = 30,
            position = "float",
            mappings = {
                ["y"] = {
                    function(state)
                        local node = state.tree:get_node()
                        local path = node:get_id()
                        vim.fn.setreg("+", path, "c")
                    end,
                    desc = "Copy Path to Clipboard",
                },
            },
        },
    },
}
