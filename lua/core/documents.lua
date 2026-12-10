vim.api.nvim_create_autocmd("FileType", {
    pattern = "typst,markdown",
    callback = function()
        vim.opt_local.expandtab = true
        vim.opt_local.shiftwidth = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.spell = true

        -- vim.opt_local.wrap = true
        -- vim.opt_local.linebreak = true
        -- vim.opt_local.list = false
        vim.opt_local.textwidth = 80

        vim.keymap.set('n', 'j', 'gj', { buffer = true })
        vim.keymap.set('n', 'k', 'gk', { buffer = true })
        vim.keymap.set('v', 'j', 'gj', { buffer = true })
        vim.keymap.set('v', 'k', 'gk', { buffer = true })
    end,
})
