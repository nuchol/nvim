local opt = vim.opt

opt.laststatus = 3
opt.showmode = false

opt.clipboard = "unnamedplus"
opt.cursorline = true

-- Indenting
opt.wrap = false
opt.smartindent = true
opt.expandtab = true
opt.shiftwidth = 4
opt.softtabstop = 4
opt.tabstop = 4

opt.fillchars = { eob = " " }
opt.ignorecase = true
opt.smartcase = true
opt.mouse = "a"

-- Line Numbers
opt.number = true
opt.relativenumber = true
opt.numberwidth = 3
opt.ruler = false
opt.cursorlineopt = 'both'

opt.backupdir = vim.fn.expand("~/.local/share/nvim/data/backup")
opt.undodir = vim.fn.expand("~/.local/share/nvim/data/undo")
opt.directory = vim.fn.expand("~/.local/share/nvim/data/swap")

opt.signcolumn = "yes"
opt.splitbelow = true
opt.splitright = true
opt.termguicolors = true
opt.swapfile = false
opt.undofile = true

opt.backup = false
opt.expandtab = true
opt.scrolloff = 8
opt.updatetime = 250

-- opt.fillchars = 'eob:,fold:,foldopen:,foldsep:,foldinner:,foldclose:'
opt.foldcolumn = '0'
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true
