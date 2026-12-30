local map = vim.keymap.set

map("n", "<Space>", "", {})
vim.g.mapleader = " "

map("n", "0", "^")

map("i", "jk", "<esc>")
map("i", "<C-d>", "<del>")

map("n", "j", 'v:count == 0 ? "gj" : "j"', { expr = true, silent = true })
map("n", "k", 'v:count == 0 ? "gk" : "k"', { expr = true, silent = true })

vim.keymap.set("n", "<Leader>fb", ":e .<cr>")
vim.keymap.set("n", "<Leader>ff", ":find ", { noremap = true })
