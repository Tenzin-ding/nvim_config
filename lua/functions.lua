map = vim.keymap.set
function nmap(key, command, other)
    map('n', key, command, other)
end
function imap(key, command, other)
    map('i', key, command, other)
end
function vmap(key, command, other)
    map('v', key, command, other)
end
function cmap(key, command, other)
    map('c', key, command, other)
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

function cut_till_end_of_line()
  local pos = vim.fn.getcmdpos()
  vim.fn.setcmdline(vim.fn.getcmdline():sub(1, pos - 1), pos)
end

function git_commit()
    vim.cmd("w")
    vim.cmd("!git commit -F " .. vim.api.nvim_buf_get_name(0))
    vim.cmd("q")
end
