-- blink.cmp: completion engine (replaces nvim-cmp + cmp-nvim-lsp + cmp-buffer
-- + cmp-path + cmp_luasnip + LuaSnip — snippets now use native vim.snippet,
-- with friendly-snippets providing the actual snippet bodies).
--
-- Bindings (same as the old nvim-cmp ones):
--   C-n/C-p   select next/prev item      C-Space  open completion
--   C-b/C-f   scroll docs                C-e      abort
--   CR        accept (only if selected)  Tab/S-Tab menu nav, then snippet jump
--
-- The Rust fuzzy binary downloads by itself (checkout is on a release tag);
-- if that ever fails it silently falls back to the Lua matcher. Build it
-- manually any time with :BlinkCmp build (needs cargo).
require('blink.cmp').setup({
    appearance = {
        nerd_font_variant = 'mono',
    },

    keymap = {
        preset = 'default',
        ['<Tab>'] = { 'select_next', 'snippet_forward', 'fallback' },
        ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
    },

    completion = {
        documentation = { auto_show = true },
        accept = { auto_brackets = { enabled = false } },
    },

    sources = {
        default = { 'lsp', 'path', 'snippets', 'buffer' },
    },

    fuzzy = { implementation = 'prefer_rust' },
})
