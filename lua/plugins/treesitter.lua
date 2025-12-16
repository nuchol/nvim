return {
    "nvim-treesitter/nvim-treesitter",
    branch = 'master',
    lazy = false,
    priority = 1000,
    build = ":TSUpdate",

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
}
