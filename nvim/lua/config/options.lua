-- ==========================================
-- General
-- ==========================================

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"

vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

vim.opt.wrap = false
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- ==========================================
-- Indentation
-- ==========================================

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.smartindent = true

-- ==========================================
-- Search
-- ==========================================

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

-- ==========================================
-- Files
-- ==========================================

vim.opt.swapfile = true
vim.opt.undofile = true
vim.opt.backup = false

-- ==========================================
-- Interface
-- ==========================================

vim.opt.termguicolors = true
vim.opt.showmode = false
vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.timeoutlen = 400
vim.opt.updatetime = 250

-- ==========================================
-- Syntax highlighting
-- ==========================================

vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")
