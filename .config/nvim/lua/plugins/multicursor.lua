-- multiple-cursors.nvim: replaces vim-visual-multi with the same muscle memory.
--   C-k / C-j  add cursor up / down        Esc  exit multicursor mode
--   C-a        cursor on every match of word under cursor (VM "Select All")
--   C-n        add cursor at next match and jump to it
-- Split paste: if the register has as many lines as there are cursors,
-- each line is pasted at its own cursor.
require('multiple-cursors').setup({})

local map = vim.keymap.set
map({ 'n', 'x' }, '<C-k>', '<Cmd>MultipleCursorsAddUp<CR>', { desc = 'Add cursor up' })
map({ 'n', 'x' }, '<C-j>', '<Cmd>MultipleCursorsAddDown<CR>', { desc = 'Add cursor down' })
map({ 'n', 'x' }, '<C-a>', '<Cmd>MultipleCursorsAddMatches<CR>', { desc = 'Cursor on all matches' })
map({ 'n', 'x' }, '<C-n>', '<Cmd>MultipleCursorsAddJumpNextMatch<CR>', { desc = 'Add cursor at next match' })
