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
function cut_till_end_of_word()
  local line, pos = vim.fn.getcmdline(), vim.fn.getcmdpos()
  local rest = line:sub(pos)
  local n = vim.fn.matchend(rest, [[^\s*\(\k\+\|\%(\k\@!\S\)\+\)]])
  vim.fn.setcmdline(line:sub(1, pos - 1) .. rest:sub(n + 1), pos)
end
function git_commit()
    vim.cmd("w")
    vim.cmd("!git commit -F " .. vim.api.nvim_buf_get_name(0))
    vim.cmd("q")
end
function switch_diagnostics()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end

-- instant multicursor stuff
function on_search_patttern()
    if not vim.v.hlsearch == 1 and vim.o.hlsearch then
        return false
    end
    return vim.fn.searchcount({ maxcount = 0 }).exact_match == 1
end
function place_cursor_next()
    if on_search_patttern() then
        return "Qn"
    else
        return "*NQn"
    end
end
