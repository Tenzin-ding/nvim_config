local function gh(repo) return 'https://github.com/' .. repo end
vim.pack.add({
    { src = gh 'bluz71/vim-moonfly-colors',     name = "moonfly" },
    { src = gh 'tpope/vim-surround.git',        name = "surround" },
    { src = gh 'NMAC427/guess-indent.nvim',     name = "guess-indent" },
    { src = gh 'tpope/vim-repeat.git',          name = "vim-repeat" },
    { src = gh 'mason-org/mason.nvim',          name = "mason" },
    { src = gh 'neovim/nvim-lspconfig',         name = "lspconfig" },
    -- { src = gh 'wellle/targets.vim.git',        name = "targets" },
})

require('mason').setup()
require('guess-indent').setup({})
vim.cmd("colorscheme moonfly")
-- vim.cmd("MasonInstall clangd")
vim.lsp.enable("clangd")
vim.lsp.enable("lua_ls")
-- vim.lsp.enable("flake8")
-- vim.lsp.enable("mypy")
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

local function mapn(key, command, other)
    vim.keymap.set('n', key, command, other)
end
local function mapi(key, command, other)
    vim.keymap.set('i', key, command, other)
end
local function mapv(key, command, other)
    vim.keymap.set('v', key, command, other)
end

local function switch_colorcolumn()
    if vim.tbl_isempty(vim.opt.colorcolumn:get()) then
        vim.opt.colorcolumn = "80"
    else
        vim.opt.colorcolumn = {}
    end
end

local function run_last_recorded_macro()
    local reg = vim.fn.reg_recorded()
    return reg == '' and '' or ('@' .. reg)
end

-- local functin git_commit()
--     vim.cmd("w")
--     vim.cmd("!git commit -F " .. vim.api.nvim_buf_get_name(0))
--     vim.cmd("q")
-- end

local no_binds = {
    '<BS>',
    '<C-h>',
    '<C-j>',
    '<C-k>',
    '<C-s>',
    '<C-;>',
    '+',
    '<space>',
    -- I want these to become like multicursor in Emacs (ctrl-n/p)
    '<C-n>',
    '<C-p>',
}
local insert_no_binds = 'ctrl + qfbhjl'

mapn(no_binds, function() print("No bind set yet!") end)

mapn('<leader>bn', function()
    print(vim.inspect(no_binds))
end)
mapn('<leader>bi', function()
    print(insert_no_binds)
end)
mapn('gK', function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end)

mapn('<leader>l', switch_colorcolumn)
mapn('<C-q>', run_last_recorded_macro, { expr = true })
mapn('<C-u>', '<C-u>zz')
mapn('<C-d>', '<C-d>zz')
mapn('r<M-CR>', 'r<CR>kddp')
mapn('<M-j>', 'ddpkJ')
-- mapn('ZC', git_commit)

mapi('<C-y>', '<C-a>')
mapi('<C-a>', '<C-o>I')
mapi('<C-e>', '<C-o>A')

-- hjkl mappings
mapi('<M-h>', '<Left>')
mapi('<M-l>', '<Right>')
mapi('<M-j>', '<Down>')
mapi('<M-k>', '<Up>')
-- all wbe mappings
mapi('<M-b>', '<C-o>b')
mapi('<M-B>', '<C-o>B')
mapi('<M-w>', '<C-o>w')
mapi('<M-W>', '<C-o>W')
mapi('<M-e>', '<ESC>ea')
mapi('<M-E>', '<ESC>Ea')

-- I would rather want these set to ctrl-i and ctrl-m, but the terminal doesn't allow that sadly.
mapi("<M-i>", '<C-o>O')

-- mapv('<C-p>', 'pg;g;P')
-- mapv('<M-h>', '<gv')
-- mapv('<M-l>', '>gv')
-- mapv('<C-j>', '<cmd>move \'>+1<CR>')
-- mapv('<C-k>', '<cmd>move \'<-2<CR>')
-- mapv('<C-j>', ':m ’>+1<CR>gv=gv')
-- mapv('<C-k>', ':m ’>-2<CR>gv=gv')

-- so ctrl-a and ctrl-e stay consistant with insert mode and bash
vim.keymap.set('c', '<C-a>', '<C-b>')
vim.keymap.set('c', '<C-b>', '<C-a>')

local function_call
if vim.hl.hl_op then
    function_call = "hl_op"
else
    function_call = "on_yank"
    print("No multicursor :(")
end

vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
    callback = function() vim.hl[function_call]() end,
})
