-- Material You → base16 маппинг:
-- base00: background        base08: error (red)
-- base01: surface_container base09: tertiary (orange-ish)
-- base02: surface_bright    base0A: secondary (yellow-ish)
-- base03: outline           base0B: primary (green/accent)
-- base04: on_surface_variant base0C: tertiary_container
-- base05: on_surface (fg)   base0D: primary (blue/funcs)
-- base06: on_background     base0E: secondary (purple/kw)
-- base07: inverse_surface   base0F: error_container

require('base16-colorscheme').setup({
    base00 = '#0D0F14',
    base01 = '#1f2022',
    base02 = '#38393c',
    base03 = '#8e9098',
    base04 = '#c4c6cf',
    base05 = '#e3e2e5',
    base06 = '#e3e2e5',
    base07 = '#e3e2e5',
    base08 = '#ffb4ab',
    base09 = '#e4b9e1',
    base0A = '#bfc7d8',
    base0B = '#b2c7ef',
    base0C = '#ab84aa',
    base0D = '#b2c7ef',
    base0E = '#bfc7d8',
    base0F = '#8e9098',
})

vim.api.nvim_set_hl(0, 'Comment', { fg = '#8e9098', italic = true })
vim.api.nvim_set_hl(0, '@comment', { link = 'Comment' })

vim.api.nvim_set_hl(0, 'Visual', {
    bg = '#7c91b7',
    fg = '#000000',
})

pcall(function()
    require('lualine').setup({ options = { theme = 'base16' } })
end)
