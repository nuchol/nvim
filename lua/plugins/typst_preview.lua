vim.keymap.set("n","<Leader>t", "zen-browser | :TypstPreview<cr>", { noremap = true, silent = true })

return {
    "chomosuke/typst-preview.nvim",
    lazy = false, -- or ft = 'typst'
    version = '1.*',
    opts = {}, -- lazy.nvim will implicitly calls `setup {}`
}
