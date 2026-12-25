local specs = {
    -- input: must be added + set up before anything creates keymaps (see below)
    'https://github.com/Wansmer/langmapper.nvim',

    -- completion (replaces nvim-cmp + cmp-* + LuaSnip)
    { src = 'https://github.com/Saghen/blink.cmp', version = vim.version.range('v1.*') },
    'https://github.com/rafamadriz/friendly-snippets',

    -- LSP configs + treesitter
    'https://github.com/neovim/nvim-lspconfig',
    'https://github.com/nvim-treesitter/nvim-treesitter',

    -- file explorer (replaces netrw), multicursor (replaces vim-visual-multi)
    'https://github.com/stevearc/oil.nvim',
    'https://github.com/brenton-leighton/multiple-cursors.nvim',

    -- fuzzy finding, git, keymap discovery
    'https://github.com/ibhagwan/fzf-lua',
    'https://github.com/lewis6991/gitsigns.nvim',
    'https://github.com/folke/which-key.nvim',

    -- statusline, icons, colorscheme
    'https://github.com/nvim-lualine/lualine.nvim',
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/RRethy/base16-nvim',

    -- editing
    'https://github.com/windwp/nvim-autopairs',
    'https://github.com/MeanderingProgrammer/render-markdown.nvim',
    'https://github.com/mbbill/undotree',
}

vim.pack.add(specs, { confirm = false })

-- Plugin configs. Order matters only for langmapper (it hacks keymap creation,
-- so it has to run before every other config and before lua/keymap.lua).
require('plugins.langmapper')
require('plugins.blink')
require('plugins.lsp')
require('plugins.treesitter')
require('plugins.oil')
require('plugins.multicursor')
require('plugins.fzf')
require('plugins.gitsigns')
require('plugins.whichkey')
require('plugins.lualine')
require('plugins.render-markdown')
require('plugins.autopairs')
