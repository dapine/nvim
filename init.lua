local colorscheme = "modus_operandi"

require("plugins")
require("maps")
require("settings")
require("lsp")
require("statusline").setup({
    colorscheme = colorscheme
})
require("autocmds")

vim.cmd("set background=light")
vim.cmd("colorscheme " .. colorscheme)
