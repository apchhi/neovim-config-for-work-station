-- ==========================================
-- Catppuccin Mocha
-- Neovim colorscheme
-- ==========================================

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",

    lazy = false,
    priority = 1000,

    opts = {
      flavour = "mocha",

      transparent_background = false,

      term_colors = true,

      dim_inactive = {
        enabled = false,
      },

      styles = {
        comments = { "italic" },
        keywords = { "italic" },
        functions = {},
        variables = {},
      },

      auto_integrations = true,

      integrations = {
        treesitter = true,
        native_lsp = {
          enabled = true,
        },
        gitsigns = true,
        telescope = {
          enabled = true,
        },
        blink_cmp = {
          style = "bordered",
        },
      },
    },

    config = function(_, opts)
      require("catppuccin").setup(opts)
      vim.cmd.colorscheme("catppuccin-mocha")
    end,
  },
}
