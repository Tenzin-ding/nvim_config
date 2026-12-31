require("functions")

-- random mappings
nmap('gK', switch_diagnostics)
nmap('<leader>l', switch_colorcolumn)
nmap("-", "<cmd>Oil<CR>")
-- nmap('-', '<Plug>(nvim-dir-up)')
nmap('<C-q>', run_last_recorded_macro, { expr = true })
nmap('ZC', git_commit)
imap("<M-i>", '<C-o>O')
map({'n', 'x'}, '<leader>y', '"+y')
nmap('<leader>+', '<cmd>let @+ = @"<CR>')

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

-- Instant multicursor
nmap('<M-n>', place_cursor_next, { expr = true })
-- nmap('<M-p>', place_cursor_prev, { expr = true })
-- vmap('<M-n>', '*NQn')
vmap('<M-n>', 'gv*')

--[[
normal mode:
    no binds:
        + or enter  - does the same thing
        <BS>        - works like h
        ctrl-j      - works like j
        ctrl-n      - works like j
        ctrl-p      - works like k
    removed binds:
        '-'     - same as + and enter, but the other way
        <C-q>   - same as <C-v>

insert mode (all ctrl):
    no binds:
        q - alternative for v
        h - mapped to backspace
        f - autocomplete file that comes after x
    removed binds:
        e - insert character from below
        y - insert character from above
        j - insert newline
    moved binds:
        a -> y - insert last inserted text
        k -> j - insert diagraph

command-line mode (all ctrl):
    no binds:
        idk yet lol
    removed binds:
        j - execute command (still same as enter)
    moved binds:
        k -> j - insert diagraph
        a -> b - insert all possible options
        b -> a - jump to beginning of line
]]
