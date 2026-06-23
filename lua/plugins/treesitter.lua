return {
    "nvim-treesitter/nvim-treesitter",
    branch = 'master',
    lazy = false,
    priority = 1000,
    build = ":TSUpdate",

    config = function()
        require("nvim-treesitter").setup({
            ensure_installed = {
                "c", "cpp", "lua", "python", "css",
                "javascript", "typescript", "gitignore",
                "gitattributes", "rust", "yaml",
            },

            sync_install = false,
            auto_install = true,

            highlight = {
                enable = true,
                use_languagetree = true,
                additional_vim_regex_highlighting = false,
            },

            indent = { enable = true },
        })

        -- vim.api.nvim_create_autocmd("FileType", {
        --     group = vim.api.nvim_create_augroup('tree-sitter-enable', { clear = true }),
        --     callback = function(args)
        --         local lang = vim.treesitter.language.get_lang(args.match)
        --         if not lang then return end
        --
        --         if vim.treesitter.query.get(lang, 'highlights') then vim.treesitter.start(args.buf) end
        --
        --         if vim.treesitter.query.get(lang, 'indents') then
        --             vim.opt_local.indentexpr = 'v:lua.require("nvim-treesitter").indentexpr()'
        --         end
        --
        --         if vim.treesitter.query.get(lang, 'folds') then
        --             vim.opt_local.foldmethod = 'expr'
        --             vim.opt_local.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
        --         end
        --     end,
        -- })
    end
}
