-- Plugin management: vim.pack (Neovim >= 0.12 built-in). No lazy.nvim.
--   first launch : everything installs automatically
--   :packupdate  : update all plugins (review buffer, :write to apply / :q to discard)
--   :packdel X   : remove a plugin from disk (also delete it from lua/plugins.lua)
--   lockfile     : nvim-pack-lock.json next to this file — commit it with your dots

require('options')
require('plugins')
require('keymap')
require('matugen')
