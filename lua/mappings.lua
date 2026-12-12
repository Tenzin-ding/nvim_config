require("functions")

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

mapn('<leader>bn', function()
    print(vim.inspect(no_binds))
end)
mapn('<leader>bi', function()
    print(insert_no_binds)
end)
mapn('gK', function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end)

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

