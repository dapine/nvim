-- thx to https://nuxsh.is-a.dev/blog/custom-nvim-statusline.html

local function set_highlights()
    local stl = vim.api.nvim_get_hl(0, { name = "StatusLine", link = false })
    vim.api.nvim_set_hl(0, "StatusLineBold", { fg = stl.fg, bg = stl.bg, bold = true })
end

set_highlights()
vim.api.nvim_create_autocmd("ColorScheme", {
    callback = set_highlights,
})

local modes = {
    ["n"] = "NORMAL",
    ["no"] = "NORMAL",
    ["v"] = "VISUAL",
    ["V"] = "VISUAL LINE",
    [""] = "VISUAL BLOCK",
    ["s"] = "SELECT",
    ["S"] = "SELECT LINE",
    [""] = "SELECT BLOCK",
    ["i"] = "INSERT",
    ["ic"] = "INSERT",
    ["R"] = "REPLACE",
    ["Rv"] = "VISUAL REPLACE",
    ["c"] = "COMMAND",
    ["cv"] = "VIM EX",
    ["ce"] = "EX",
    ["r"] = "PROMPT",
    ["rm"] = "MOAR",
    ["r?"] = "CONFIRM",
    ["!"] = "SHELL",
    ["t"] = "TERMINAL",
}

local function mode()
    local current_mode = vim.api.nvim_get_mode().mode
    return string.format(" %s ", modes[current_mode]):upper()
end

local function filepath()
    local fpath = vim.fn.fnamemodify(vim.fn.expand("%"), ":~:.:h")
    if fpath == "" or fpath == "." then
        return " "
    end

    return string.format(" %%<%s/", fpath)
end

local function file_modified()
    return "%m"
end

local function filename()
    local fname = vim.fn.expand("%:t")
    if fname == "" then
        return ""
    end
    return fname .. " "
end

local function diagnostics()
    return string.format(" %s ", vim.diagnostic.status())
end

local function filetype()
    return string.format(" %s ", vim.bo.filetype)
end

local function lineinfo()
    if vim.bo.filetype == "alpha" then
        return ""
    end
    return " %P %l:%c "
end

local function git_branch()
    local branch_name = vim.fn.system("git rev-parse --abbrev-ref HEAD 2>/dev/null | tr -d '\n'")
    if string.len(branch_name) > 0 then
        return string.format(" %s ", branch_name)
    end

    return ""
end

Statusline = {}

Statusline.active = function()
    return table.concat({
        "%#StatusLineBold#",
        mode(),
        "%#StatusLine#",
        git_branch(),
        file_modified(),
        filepath(),
        filename(),
        "%=",
        diagnostics(),
        filetype(),
        lineinfo(),
    })
end

vim.cmd([[set statusline=%!v:lua.Statusline.active()]])
