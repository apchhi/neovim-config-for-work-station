-- ==========================================
-- General
-- ==========================================

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"

vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"

vim.opt.sidescrolloff = 8

-- ==========================================
-- Scrolling and line wrapping
-- ==========================================

-- Keep 7 screen lines around the cursor
vim.opt.scrolloff = 7

-- Visually wrap long lines
vim.opt.wrap = true

-- Wrap at word boundaries where possible
vim.opt.linebreak = true

-- Indent wrapped screen lines
vim.opt.breakindent = true

-- Don't split words unnecessarily
vim.opt.showbreak = "↪ "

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
-- Whitespace visualization
-- ==========================================

-- Always show whitespace characters
vim.opt.list = true

-- Display spaces as dots and tabs as arrows
vim.opt.listchars = {
  space = "·",
  tab = ">-",
  trail = "•",
  nbsp = "␣",
}

-- ==========================================
-- Syntax highlighting
-- ==========================================

vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")

-- ==========================================
-- Python indentation
-- ==========================================

vim.g.python_indent = {
  -- One indentation level after opening (
  open_paren = "shiftwidth()",

  -- One level for nested parentheses
  nested_paren = "shiftwidth()",

  -- One level for continued expressions
  continue = "shiftwidth()",

  -- Align closing ) with beginning of expression
  closed_paren_align_last_line = false,
}
