local map = vim.keymap.set

map('n', '<leader>e', '<CMD>Oil<CR>', { desc = 'File explorer (oil)' })

map('n', '<leader>u', '<CMD>UndotreeToggle<CR><CMD>UndotreeFocus<CR>', { silent = true })

map('n', '<Enter>', 'm`o<Esc>``', { desc = 'New line below' })
map('n', '<S-Enter>', 'm`O<Esc>``', { desc = 'New line above' })

map('n', '<leader>rr', '<CMD>!cargo run<CR>', { desc = 'Cargo run' })
map('n', '<leader>rl', '<CMD>!cargo clippy<CR>', { desc = 'Cargo clippy' })

map('n', '<leader>K', vim.lsp.buf.hover, { desc = 'LSP hover' })
