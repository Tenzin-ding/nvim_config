function map(binds, key, command, other)
    vim.keymap.set(binds, key, command, other)
end
function mapn(key, command, other)
    vim.keymap.set('n', key, command, other)
end
function mapi(key, command, other)
    vim.keymap.set('i', key, command, other)
end
function mapv(key, command, other)
    vim.keymap.set('v', key, command, other)
end
function mapc(key, command, other)
    vim.keymap.set('c', key, command, other)
end

function switch_colorcolumn()
    if vim.tbl_isempty(vim.opt.colorcolumn:get()) then
        vim.opt.colorcolumn = "80"
    else
        vim.opt.colorcolumn = {}
    end
end

function run_last_recorded_macro()
    local reg = vim.fn.reg_recorded()
    return reg == '' and '' or ('@' .. reg)
end

-- functin git_commit()
--     vim.cmd("w")
--     vim.cmd("!git commit -F " .. vim.api.nvim_buf_get_name(0))
--     vim.cmd("q")
-- end
