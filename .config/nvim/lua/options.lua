local opt = vim.opt

opt.number = true
opt.cursorline = true

opt.expandtab = false
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.smarttab = true

opt.scrolloff = 5

opt.autoindent = true
opt.smartindent = true
opt.copyindent = true
opt.preserveindent = true

opt.clipboard = 'unnamedplus'
opt.termguicolors = true
opt.showmode = false

vim.g.mapleader = ' '

local ag = vim.api.nvim_create_augroup

vim.api.nvim_create_autocmd('TextYankPost', {
    pattern = '*',
    group = ag('YankHighlight', { clear = true }),
    callback = function()
        vim.hl.on_yank({ timeout = 170 })
    end,
})

vim.api.nvim_create_autocmd('FileType', {
    pattern = 'markdown',
    callback = function()
        vim.opt_local.conceallevel = 2
    end,
})
