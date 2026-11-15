-- ==========================================
-- Treesitter
-- Syntax highlighting
-- ==========================================

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",

    config = function()
      local ts = require("nvim-treesitter")

      -- Install language parsers
      ts.install({
        "python",
        "bash",
        "lua",
        "json",
        "yaml",
        "markdown",
        "markdown_inline",
        "vim",
        "vimdoc",
      })

      -- Enable highlighting
      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "python",
          "sh",
          "bash",
          "lua",
          "json",
          "yaml",
          "markdown",
          "vim",
          "help",
        },

        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
}
