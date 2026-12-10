return {
    "chomosuke/typst-preview.nvim",
    lazy = false,
    version = '1.*',
    opts = {
        dependencies_bin = {
            ['tinymist'] = 'tinymist', -- use the Nix-installed binary from PATH
        },
    },
}
