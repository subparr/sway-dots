-- LSP: lua, c, rust, guile scheme, bash/sh, markdown.
-- Servers needed on $PATH (Arch: pacman -S ... / AUR):
--   lua-language-server   clang   rust-analyzer
--   bash-language-server  marksman
--   guile-lsp-server      (AUR: guile-lsp-server, or: guix install guile-lsp-server)
local capabilities = require('blink.cmp').get_lsp_capabilities()

vim.lsp.config('*', { capabilities = capabilities })

vim.lsp.config('rust_analyzer', {
    settings = {
        ['rust-analyzer'] = {
            checkOnSave = true,
            cargo = { allFeatures = true },
        },
    },
})

vim.lsp.config('lua_ls', {
    settings = {
        Lua = {
            runtime = { version = 'LuaJIT' },
            workspace = {
                checkThirdParty = false,
                library = { vim.env.VIMRUNTIME },
            },
        },
    },
})

-- guile-lsp-server. lspconfig targets the 'scheme.guile' filetype only;
-- widen it so any .scm / .guile buffer gets the server.
vim.lsp.config('guile_ls', {
    filetypes = { 'scheme', 'scheme.guile' },
})
vim.filetype.add({ extension = { guile = 'scheme' } })

vim.lsp.enable({
    'lua_ls',
    'clangd',
    'rust_analyzer',
    'guile_ls',
    'bashls',
    'marksman',
})

vim.api.nvim_create_autocmd('LspAttach', {
    callback = function(ev)
        local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
        end
        map('n', 'gd', vim.lsp.buf.definition, 'Go to definition')
        map('n', 'gD', vim.lsp.buf.declaration, 'Go to declaration')
        map('n', '<leader>f', function()
            vim.lsp.buf.format({ async = true })
        end, 'Format')
    end,
})
