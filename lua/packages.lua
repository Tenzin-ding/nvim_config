local function gh(repo) return 'https://github.com/' .. repo end
vim.pack.add({
    { src = gh 'bluz71/vim-moonfly-colors',     name = "moonfly" },
    { src = gh 'tpope/vim-surround.git',        name = "surround" },
    { src = gh 'NMAC427/guess-indent.nvim',     name = "guess-indent" },
    { src = gh 'tpope/vim-repeat.git',          name = "vim-repeat" },
    { src = gh 'mason-org/mason.nvim',          name = "mason" },
    { src = gh 'neovim/nvim-lspconfig',         name = "lspconfig" },
    -- { src = gh 'wellle/targets.vim.git',        name = "targets" },
})

require('mason').setup()
require('guess-indent').setup({})
vim.cmd("colorscheme moonfly")
-- vim.cmd("MasonInstall clangd")
vim.lsp.enable("clangd")
vim.lsp.enable("lua_ls")
-- vim.lsp.enable("flake8")
-- vim.lsp.enable("mypy")
