local parsers = {
    'bash', 'c', 'lua', 'markdown', 'markdown_inline', 'rust', 'scheme', 'toml',
}

require('nvim-treesitter').setup({})
require('nvim-treesitter').install(parsers)

vim.api.nvim_create_autocmd('FileType', {
    callback = function()
        pcall(vim.treesitter.start)
    end,
})

-- after :packupdate bumps nvim-treesitter, rebuild parsers against the new revision
vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
        local d = ev.data or {}
        if d.spec and d.spec.name == 'nvim-treesitter'
            and (d.kind == 'install' or d.kind == 'update') then
            require('nvim-treesitter').install(parsers)
        end
    end,
})
