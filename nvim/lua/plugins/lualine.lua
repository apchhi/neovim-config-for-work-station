-- ==========================================
-- Lualine.nvim
-- Catppuccin Mocha statusline
-- ==========================================

return {
  {
    "nvim-lualine/lualine.nvim",

    event = "VeryLazy",

    dependencies = {
      "nvim-tree/nvim-web-devicons",
      "catppuccin",
    },

    opts = {
      options = {
        theme = "catppuccin-nvim",

        globalstatus = true,

        icons_enabled = true,

        component_separators = {
          left = "|",
          right = "|",
        },

        section_separators = {
          left = "",
          right = "",
        },

        disabled_filetypes = {
          statusline = {
            "lazy",
          },
        },
      },

      sections = {
        lualine_a = {
          "mode",
        },

        lualine_b = {
          "branch",
          "diff",
        },

        lualine_c = {
          {
            "filename",
            path = 1,
            symbols = {
              modified = " [+]",
              readonly = " [RO]",
              unnamed = "[No Name]",
            },
          },
        },

        lualine_x = {
          {
            "diagnostics",
            sources = { "nvim_diagnostic" },
            symbols = {
              error = "E:",
              warn = "W:",
              info = "I:",
              hint = "H:",
            },
          },

          "filetype",
          "encoding",
        },

        lualine_y = {
          "progress",
        },

        lualine_z = {
          "location",
        },
      },

      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },

      extensions = {
        "oil",
        "quickfix",
      },
    },
  },
}
