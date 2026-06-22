return {
    'kevinhwang91/nvim-ufo',
    dependencies = { 'kevinhwang91/promise-async' },
    config = function(_, opts)
        -- vim.api.nvim_create_autocmd('FileType', {
        --     group = vim.api.nvim_create_augroup('local_detach_ufo', { clear = true }),
        --     pattern = opts.filetype_exclude,
        --     callback = function()
        --         require('ufo').detach()
        --     end,
        -- })

        require('ufo').setup({
            filetype_exclude = { 'help', 'alpha', 'dashboard', 'neo-tree', 'Trouble', 'lazy', 'mason' },

            provider_selector = function(bufnr, filetype, buftype)
                return {'lsp', 'indent'}
            end,
        })
    end,
}
