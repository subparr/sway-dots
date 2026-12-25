-- gitsigns.nvim: git gutter signs + hunk staging.
--   ]h / [h       next / previous hunk
--   <leader>hs    stage hunk (works in visual mode too)
--   <leader>hr    reset hunk
--   <leader>hp    preview hunk
--   <leader>hb    blame current line
require('gitsigns').setup({})

local map = vim.keymap.set
map('n', ']h', '<Cmd>Gitsigns next_hunk<CR>', { desc = 'Next hunk' })
map('n', '[h', '<Cmd>Gitsigns prev_hunk<CR>', { desc = 'Prev hunk' })
map({ 'n', 'x' }, '<leader>hs', '<Cmd>Gitsigns stage_hunk<CR>', { desc = 'Stage hunk' })
map({ 'n', 'x' }, '<leader>hr', '<Cmd>Gitsigns reset_hunk<CR>', { desc = 'Reset hunk' })
map('n', '<leader>hp', '<Cmd>Gitsigns preview_hunk<CR>', { desc = 'Preview hunk' })
map('n', '<leader>hb', '<Cmd>Gitsigns blame_line<CR>', { desc = 'Blame line' })
