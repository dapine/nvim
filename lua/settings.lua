vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.swapfile = false
vim.opt.wrap = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.laststatus = 3
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.clipboard = "unnamedplus"
vim.opt.completeopt = "menuone,noselect,popup"
vim.opt.mouse = "a"
vim.opt.scrolloff = 10
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.path:append("**")
vim.opt.wildoptions:append({ "pum", "fuzzy" })
vim.opt.wildignore:append({ "**/node_modules/*", "**/.git/*", "**/_build/*" })
vim.opt.grepprg = "rg --vimgrep --smart-case"
vim.opt.grepformat = "%f:%l:%c:%m"

-- Visual
vim.opt.showmatch = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.showmode = false
vim.opt.termguicolors = true
vim.cmd("set background=light")
vim.cmd("colorscheme modus_operandi")

vim.api.nvim_create_user_command("Rg", function(opts)
    vim.cmd("silent grep! " .. opts.args)
    vim.cmd("copen")
end, { nargs = "+" })
