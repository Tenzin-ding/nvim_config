require("functions")

-- random mappings
mapn('gK', function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end)
mapn('-', '<Plug>(nvim-dir-up)')
mapn('<leader>l', switch_colorcolumn)
mapn('<C-q>', run_last_recorded_macro, { expr = true })
mapn('r<M-CR>', 'r<CR>kddp')
mapn('ZC', git_commit)
mapi("<M-i>", '<C-o>O')
-- <leader>y pastes into the clipboard
map({'n', 'x'}, '<leader>y', '"+y')
mapn('<leader>+', '<cmd>let @+ = @"<CR>')
-- To show stuff idk
map({'n', 'i', 'v', 'c', 't', 'o'}, '<M-s>', function()
    vim.cmd('let @s = "' .. vim.fn.mode() .. '"') end)

-- motion commands for insert mode
mapi('<M-h>', '<Left>')
mapi('<M-l>', '<Right>')
mapi('<M-j>', '<Down>')
mapi('<M-k>', '<Up>')
mapi('<M-e>', '<ESC>ea')
mapi('<M-E>', '<ESC>Ea')

-- consistancy with terminal
-- consistancy for insert mode
mapi('<C-y>', '<C-a>')
mapi('<C-a>', '<C-o>I')
mapi('<C-e>', '<C-o>A')
mapi('<C-j>', '<C-k>')
mapi('<C-k>', '<C-o>D')
mapi('<M-b>', '<C-o>b')
mapi('<M-B>', '<C-o>B')
mapi('<M-f>', '<C-o>w')
mapi('<M-F>', '<C-o>W')
-- consistancy for the command line
mapc('<C-a>', '<C-b>')
mapc('<C-b>', '<C-a>')
mapc('<C-j>', '<C-k>')
mapc('<C-k>', cut_till_end_of_line)
mapc('<M-p>', '<Up>')
mapc('<M-n>', '<Down>')
mapc('<M-b>', '<C-Left>')
mapc('<M-f>', '<C-Right>')

-- moving stuff around with <M-hjkl>
mapn('<M-h>', '<<')
mapn('<M-j>', '<cmd>m +1<CR>')
mapn('<M-k>', '<cmd>m -2<CR>')
mapn('<M-l>', '>>')
mapv('<M-h>', '<gv')
mapv('<M-j>', ":m '>+1<CR>gv", { silent = true })
mapv('<M-k>', ":m '<-2<CR>gv", { silent = true })
mapv('<M-l>', '>gv')
mapi('<M-S-h>', '<C-d>')
mapi('<M-S-j>', '<ESC><cmd>m +1<CR>a')
mapi('<M-S-k>', '<ESC><cmd>m -2<CR>a')
mapi('<M-S-l>', '<C-t>')

-- Copying-pasting things instantly <M-'>
mapn('<M-\'>', 'mmyyp`mj')
mapn('<M-S-\'>', 'mmyyp`m')
mapv('<M-\'>', 'yPgv')
mapv('<M-S-\'>', 'y\'>pgv')
mapi('<M-\'>', '<ESC>mmyyp`mja')
mapi('<M-S-\'>', '<ESC>mmyyp`ma')

local no_binds = {
    '<C-/>',
    '+',
    '<BS>',
    '<space>',
    -- I want these to become like multicursor in Emacs
    '<M-n>',
    '<M-p>',
}
local insert_no_binds = 'ctrl + qfbhjl'

-- makeshift way to check whether its 0.13+ VERSION_CHECK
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
