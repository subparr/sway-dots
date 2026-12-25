-- oil.nvim: file manager that edits a directory like a regular buffer
-- (write the buffer = apply renames/deletes/creations). Replaces netrw.
--
-- <leader>e  open at current file's directory
--   l        open file / enter directory   (like old netrw l)
--   h        go to parent directory        (like old netrw h)
--   q        close
--   -        parent dir, . toggle hidden, gs sort, g? all keybinds
require('oil').setup({
    default_file_explorer = true,
    skip_confirm_for_simple_edits = true,
      columns = { 'icon' },
    keymaps = {
        ['h'] = { 'actions.parent', mode = 'n' },
        ['l'] = { 'actions.select', mode = 'n' },
        ['q'] = { 'actions.close', mode = 'n' },
    },
    view_options = {
        show_hidden = false,
    },
})
