-- VERSION_CHECK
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
