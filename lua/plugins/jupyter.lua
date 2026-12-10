-- Jupyter notebooks (.ipynb) in neovim
--   jupytext.nvim : opens .ipynb as markdown (```python cells) and writes it back on save
--   molten-nvim   : runs code on a jupyter kernel, shows output inline
--   image.nvim    : renders plots/images through the kitty graphics protocol
--   quarto-nvim   : cell runner + LSP/completion inside code cells (via otter.nvim)

local function is_notebook(buf)
    return vim.api.nvim_buf_get_name(buf):match("%.ipynb$") ~= nil
end

-- Start the kernel named in the notebook metadata and load its saved outputs
local function init_notebook(e)
    vim.schedule(function()
        local ok, kernels = pcall(vim.fn.MoltenAvailableKernels)
        if not ok then
            return -- molten's remote plugin isn't registered (see :checkhealth molten)
        end

        local kernel = "python3"
        pcall(function()
            local f = assert(io.open(e.file, "r"))
            kernel = vim.json.decode(f:read("a")).metadata.kernelspec.name
            f:close()
        end)

        if vim.tbl_contains(kernels, kernel) then
            vim.cmd(("MoltenInit %s"):format(kernel))
            vim.cmd("MoltenImportOutput")
        end
    end)
end

local function notebook_keymaps(buf)
    local runner = require("quarto.runner")
    local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = buf, silent = true, desc = desc })
    end

    map("n", "<leader>jc", runner.run_cell, "Run cell")
    map("n", "<leader>ja", runner.run_above, "Run cell and above")
    map("n", "<leader>jA", runner.run_all, "Run all cells")
    map("n", "<leader>jl", runner.run_line, "Run line")
    map("v", "<leader>j", runner.run_range, "Run selection")

    map("n", "<leader>ji", ":MoltenInit<CR>", "Start kernel")
    map("n", "<leader>jr", ":MoltenRestart!<CR>", "Restart kernel")
    map("n", "<leader>jx", ":MoltenInterrupt<CR>", "Interrupt kernel")
    map("n", "<leader>jo", ":noautocmd MoltenEnterOutput<CR>", "Enter output window")
    map("n", "<leader>jh", ":MoltenHideOutput<CR>", "Hide output")
    map("n", "<leader>jd", ":MoltenDelete<CR>", "Delete cell output")
    map("n", "<leader>je", ":MoltenExportOutput!<CR>", "Save outputs to .ipynb")
end

return {
    {
        "GCBallesteros/jupytext.nvim",
        lazy = false, -- must be loaded before an .ipynb is opened
        opts = {
            style = "markdown",
            output_extension = "md",
            force_ft = "markdown",
        },
    },

    {
        "3rd/image.nvim",
        build = false, -- skip the magick luarock, use the ImageMagick CLI instead
        opts = {
            backend = "kitty",
            processor = "magick_cli",
            max_width = 100,
            max_height = 12,
            max_height_window_percentage = math.huge,
            max_width_window_percentage = math.huge,
            window_overlap_clear_enabled = true,
            window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
        },
    },

    {
        "benlubas/molten-nvim",
        -- version = "^1.0.0",
        build = ":UpdateRemotePlugins",
        dependencies = { "3rd/image.nvim" },
        init = function()
            vim.g.molten_image_provider = "image.nvim"
            vim.g.molten_output_win_max_height = 20
            vim.g.molten_auto_open_output = false
            vim.g.molten_wrap_output = true
            vim.g.molten_virt_text_output = true
            vim.g.molten_virt_lines_off_by_1 = true

            -- molten writes kernel connection files to <jupyter data dir>/runtime but never creates it
            local jupyter_data = vim.env.JUPYTER_DATA_DIR
                or (vim.env.XDG_DATA_HOME or vim.fn.expand("~/.local/share")) .. "/jupyter"
            vim.fn.mkdir(jupyter_data .. "/runtime", "p")

            local group = vim.api.nvim_create_augroup("JupyterNotebook", { clear = true })

            vim.api.nvim_create_autocmd("BufAdd", {
                group = group,
                pattern = "*.ipynb",
                callback = init_notebook,
            })

            -- BufAdd doesn't fire for files passed on the command line (nvim foo.ipynb)
            vim.api.nvim_create_autocmd("BufEnter", {
                group = group,
                pattern = "*.ipynb",
                callback = function(e)
                    if vim.v.vim_did_enter ~= 1 then
                        init_notebook(e)
                    end
                end,
            })

            -- Keep cell outputs in the .ipynb when saving
            vim.api.nvim_create_autocmd("BufWritePost", {
                group = group,
                pattern = "*.ipynb",
                callback = function()
                    local ok, status = pcall(require, "molten.status")
                    if ok and status.initialized() == "Molten" then
                        vim.cmd("MoltenExportOutput!")
                    end
                end,
            })

            -- Only turn quarto/otter on for notebooks, not every markdown file
            vim.api.nvim_create_autocmd("FileType", {
                group = group,
                pattern = "markdown",
                callback = function(e)
                    if is_notebook(e.buf) then
                        require("quarto").activate()
                        notebook_keymaps(e.buf)
                    end
                end,
            })
        end,
    },

    {
        "quarto-dev/quarto-nvim",
        lazy = true, -- loaded by require("quarto") from the FileType autocmd above
        dependencies = {
            "jmbuhr/otter.nvim",
            "nvim-treesitter/nvim-treesitter",
        },
        opts = {
            lspFeatures = {
                enabled = true,
                languages = { "python" },
                chunks = "all",
                diagnostics = {
                    enabled = true,
                    triggers = { "BufWritePost" },
                },
                completion = { enabled = true },
            },
            codeRunner = {
                enabled = true,
                default_method = "molten",
            },
        },
    },
}
