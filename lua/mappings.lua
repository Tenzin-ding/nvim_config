require("functions")

-- random mappings
nmap('gK', function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end)
nmap('-', '<Plug>(nvim-dir-up)')
nmap('<leader>l', switch_colorcolumn)
nmap('<C-q>', run_last_recorded_macro, { expr = true })
nmap('r<M-CR>', 'r<CR>kddp')
nmap('ZC', git_commit)
imap("<M-i>", '<C-o>O')
-- <leader>y pastes into the clipboard
map({'n', 'x'}, '<leader>y', '"+y')
nmap('<leader>+', '<cmd>let @+ = @"<CR>')
-- To show stuff idk
map({'n', 'i', 'v', 'c', 't', 'o'}, '<M-s>', function()
    vim.cmd('let @s = "' .. vim.fn.mode() .. '"') end)

-- motion commands for insert mode
imap('<M-h>', '<Left>')
imap('<M-l>', '<Right>')
imap('<M-j>', '<Down>')
imap('<M-k>', '<Up>')
imap('<M-e>', '<ESC>ea')
imap('<M-E>', '<ESC>Ea')

-- consistancy with terminal
--     for insert mode
imap('<C-y>', '<C-a>')
imap('<C-a>', '<C-o>I')
imap('<C-e>', '<C-o>A')
imap('<C-j>', '<C-k>')
imap('<C-k>', '<C-o>D')
imap('<M-b>', '<C-o>b')
imap('<M-B>', '<C-o>B')
imap('<M-f>', '<C-o>w')
imap('<M-F>', '<C-o>W')
imap('<M-d>', '<C-o>de')
imap('<M-D>', '<C-o>dE')
--     for the command line
cmap('<C-a>', '<C-b>')
cmap('<C-b>', '<C-a>')
cmap('<C-j>', '<C-k>')
cmap('<C-k>', cut_till_end_of_line)
cmap('<M-d>', cut_till_end_of_word)
cmap('<M-p>', '<Up>')
cmap('<M-n>', '<Down>')
cmap('<M-b>', '<C-Left>')
cmap('<M-f>', '<C-Right>')

-- moving stuff around with <M-hjkl>
nmap('<M-h>', '<<')
nmap('<M-j>', '<cmd>m +1<CR>')
nmap('<M-k>', '<cmd>m -2<CR>')
nmap('<M-l>', '>>')
vmap('<M-h>', '<gv')
vmap('<M-j>', ":m '>+1<CR>gv", { silent = true })
vmap('<M-k>', ":m '<-2<CR>gv", { silent = true })
vmap('<M-l>', '>gv')
imap('<M-S-h>', '<C-d>')
imap('<M-S-j>', '<ESC><cmd>m +1<CR>a')
imap('<M-S-k>', '<ESC><cmd>m -2<CR>a')
imap('<M-S-l>', '<C-t>')

-- Copying-pasting things instantly <M-'>
nmap('<M-\'>', 'mmyyp`mj')
nmap('<M-S-\'>', 'mmyyp`m')
vmap('<M-\'>', 'yPgv')
vmap('<M-S-\'>', 'y\'>pgv')
imap('<M-\'>', '<ESC>mmyyp`mja')
imap('<M-S-\'>', '<ESC>mmyyp`ma')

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
    nmap(no_binds, function() print("No bind set yet!") end)
else
    for _, bind in pairs(no_binds) do
        nmap(bind, function() print("No bind set yet!") end)
    end
end

nmap('<leader>bn', function()
    print(vim.inspect(no_binds))
end)
nmap('<leader>bi', function()
    print(insert_no_binds)
end)
