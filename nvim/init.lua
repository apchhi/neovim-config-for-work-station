-- ==========================================
-- Neovim configuration
-- Debian 13 / Neovim 0.12.6
-- ==========================================

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Basic configuration
require("config.options")
require("config.keymaps")

-- Plugin manager
require("config.lazy")

-- Language servers
require("config.lsp")
