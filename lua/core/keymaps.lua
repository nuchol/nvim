local function opts(desc)
    return { noremap = true, silent = true, desc = desc }
end
local map = vim.keymap.set

----- Normal Mode -----
map("n", ";", ":", { silent = false, noremap = true })

map("n", "<Esc>", ":noh <CR>", opts("Clear highlights"))
map("n", "<leader>x", ":bd!<CR>", opts("Close buffer"))

--- Terminal
map("n", "<leader>h", ":split | term <CR>",  opts("Opens horisonal terminal"))
map("n", "<leader>v", ":vsplit | term <CR>", opts("Opens vertical terminal"))
-----------------------

----- Insert Mode -----
map("i", "<C-b>", "<ESC>^i",    opts("Move beginning of line"))
map("i", "<C-e>", "<End>",      opts("Move end of line"))
map("i", "<C-h>", "<Left>",     opts("Move left"))
map("i", "<C-l>", "<Right>",    opts("Move right"))
map("i", "<C-j>", "<Down>",     opts("Move down"))
map("i", "<C-k>", "<Up>",       opts("Move up"))
map("i", "<C-BS>", "<C-w>",     opts("Delete word"))
-----------------------

----- Terminal Mode -----
map("t", "<C-x>", "<C-\\><C-n>", opts("Exit terminal mode"))
-------------------------
