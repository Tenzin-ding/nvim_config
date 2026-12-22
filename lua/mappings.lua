require("functions")

mapn('gK', function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end)
mapn('-', '<Plug>(nvim-dir-up)')
mapn('<leader>l', switch_colorcolumn)
mapn('<C-q>', run_last_recorded_macro, { expr = true })
mapn('r<M-CR>', 'r<CR>kddp')
mapn('<M-p>', 'mmyyp`mj')
mapn('<M-P>', 'mmyyP`mk')
-- mapn('ZC', git_commit)

-- random mappings
mapi('<M-p>', '<ESC>mmyyp`mja')
mapi('<M-P>', '<ESC>mmyyP`mka')
mapi("<M-i>", '<C-o>O')
-- consistant ctrl-a and ctrl-e
mapi('<C-y>', '<C-a>')
mapi('<C-a>', '<C-o>I')
mapi('<C-e>', '<C-o>A')
-- hjkl mappings
mapi('<M-h>', '<Left>')
mapi('<M-l>', '<Right>')
mapi('<M-j>', '<Down>')
mapi('<M-k>', '<Up>')
-- all word mappings
mapi('<M-b>', '<C-o>b')
mapi('<M-B>', '<C-o>B')
mapi('<M-f>', '<C-o>w')
mapi('<M-F>', '<C-o>W')
mapi('<M-e>', '<ESC>ea')
mapi('<M-E>', '<ESC>Ea')

-- mapv('<C-p>', 'pg;g;P')
-- mapv('<M-h>', '<gv')
-- mapv('<M-l>', '>gv')
-- mapv('<C-j>', '<cmd>move \'>+1<CR>')
-- mapv('<C-k>', '<cmd>move \'<-2<CR>')
-- mapv('<C-j>', '<cmd>move ’>+1<CR>gv=gv')
-- mapv('<C-k>', '<cmd>move ’>-2<CR>gv=gv')
map({'n', 'v'}, '<M-h>', '<<')
map({'n', 'v'}, '<M-j>', '<cmd>m +1<CR>')
map({'n', 'v'}, '<M-k>', '<cmd>m -2<CR>')
map({'n', 'v'}, '<M-l>', '>>')

-- making it more consistant with the terminal
mapc('<C-a>', '<C-b>')
mapc('<C-b>', '<C-a>')
mapc('<M-p>', '<Up>')
mapc('<M-n>', '<Down>')
mapc('<M-b>', '<C-Left>')
mapc('<M-f>', '<C-Right>')

local no_binds = {
    '<C-h>',
    '<C-j>',
    '<C-k>',
    '<C-s>',
    '<C-\'>',
    '<C-/>',
    '+',
    '<BS>',
    '<space>',
    -- I want these to become like multicursor in Emacs (ctrl-n/p)
    '<C-n>',
    '<C-p>',
}
local insert_no_binds = 'ctrl + qfbhjl'

-- makeshift way to check whether its the nightly version VERSION_CHECK
if vim.hl_op then
    mapn(no_binds, function() print("No bind set yet!") end)
else
    for _, bind in pairs(no_binds) do
        mapn(bind, function() print("No bind set yet!") end)
    end
end

mapn('<leader>bn', function()
    print(vim.inspect(no_binds))
end)
mapn('<leader>bi', function()
    print(insert_no_binds)
end)
