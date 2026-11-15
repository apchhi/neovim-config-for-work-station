-- ==========================================
-- Plugin manager: lazy.nvim
-- ==========================================

local lazypath =
  vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  error("lazy.nvim is not installed")
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { import = "plugins" },
  },

  install = {
    colorscheme = { "habamax" },
  },

  rocks = {
    enabled = false,
  },

  checker = {
    enabled = false,
  },

  change_detection = {
    notify = false,
  },
})
