return {
    {
        "mason-org/mason.nvim",
        cmd = "Mason",
        keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
        build = ":MasonUpdate",
        opts_extend = { "ensure_installed" },
        opts = {
            ensure_installed = {
                "stylua",
                "shfmt",
                "lua-language-server",
                "clangd",
                "typescript-language-server",
                "tinymist",
                "rust-analyzer"
            },
            ui = {
                border = "rounded",
            },
            handlers = {
                ["tinymist"] = function()
                    require("lspconfig")["tinymist"].setup({
                        settings = {
                            formatterMode = "typstyle",
                            exportPdf = "never",
                        },
                    })
                end
            },
        },
        config = function(_, opts)
            require("mason").setup(opts)
            local mr = require("mason-registry")
            mr:on("package:install:success", function()
                vim.defer_fn(function()
                    -- trigger FileType event to possibly load this newly installed LSP server
                    require("lazy.core.handler.event").trigger({
                        event = "FileType",
                        buf = vim.api.nvim_get_current_buf(),
                    })
                end, 100)
            end)

            mr.refresh(function()
                for _, tool in ipairs(opts.ensure_installed) do
                    local p = mr.get_package(tool)
                    if not p:is_installed() then
                        p:install()
                    end
                end
            end)
        end,
    },
    {
        "mason-org/mason-lspconfig.nvim",
        lazy = false,
        opts = {
            auto_install = true,
        },
    },
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            -- local lspconfig = require("lspconfig")
            local lspconfig = vim.lsp.config

            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            vim.keymap.set("n", "K", vim.lsp.buf.hover, { silent = true })
            vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { silent = true })
            vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { silent = true })

            vim.diagnostic.config({
                virtual_text = true,
                signs = true,
                update_in_insert = false,
                underline = true,
                severity_sort = false,
                float = true,
            })
        end,
    },
}
