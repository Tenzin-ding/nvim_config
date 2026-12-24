-- VERSION_CHECK
local function_call = vim.hl.hl_op and "hl_op" or "on_yank"
if function_call == "on_yank" then
    print("No multicursor :(")
end

vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
    callback = function() vim.hl[function_call]() end,
})
