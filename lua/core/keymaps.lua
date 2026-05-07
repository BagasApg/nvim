local keymap = vim.keymap

-- Keluar dari mode insert dengan 'jk' (lebih cepat dari Esc)
keymap.set("i", "jk", "<ESC>", { desc = "Exit Insert Mode" })

-- Clear search highlight dengan 'Space + h'
keymap.set("n", "<leader>h", ":nohlsearch<CR>", { desc = "Clear search highlight" })

-- Navigasi antar window (Ctrl + h,j,k,l)
keymap.set("n", "<C-h>", "<C-w>h")
keymap.set("n", "<C-j>", "<C-w>j")
keymap.set("n", "<C-k>", "<C-w>k")
keymap.set("n", "<C-l>", "<C-w>l")
