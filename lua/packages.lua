local function gh(repo) return 'https://github.com/' .. repo end
vim.pack.add({
    { src = gh 'bluz71/vim-moonfly-colors',     name = "moonfly" },
    { src = gh 'tpope/vim-surround.git',        name = "surround" },
    { src = gh 'NMAC427/guess-indent.nvim',     name = "guess-indent" },
    { src = gh 'tpope/vim-repeat.git',          name = "vim-repeat" },
    { src = gh 'vim-scripts/transpose-words',   name = "transpose-words" },
    { src = gh 'stevearc/oil.nvim',   		name = "oil" },
    -- { src = gh 'neovim/nvim-lspconfig',         name = "lspconfig" },
    -- { src = gh 'wellle/targets.vim.git',        name = "targets" },
})

require('guess-indent').setup()
require("oil").setup()
vim.cmd("colorscheme moonfly")
