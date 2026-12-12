vim.diagnostic.config({
    virtual_text = { current_line = false },
    virtual_lines = { current_line = true },
    signs = true,
    underline = true,
})
vim.filetype.add({
    filename = {
        ["DRAFT_MSG"] = "gitcommit",
        ["commit_message"] = "gitcommit",
    },
})

vim.diagnostic.enable(false)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.undofile = true
vim.opt.splitright = true
vim.opt.splitbelow = false
vim.opt.cursorline = true
vim.opt.scrolloff = 1
vim.opt.tabstop = 8
vim.opt.colorcolumn = "80"
vim.opt.list = true
vim.opt.listchars = { tab = '→ ', trail = '·', nbsp = '␣' }
