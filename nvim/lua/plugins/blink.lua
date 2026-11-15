-- ==========================================
-- blink.cmp - Autocompletion
-- Neovim 0.12+
-- ==========================================

return {
  {
    "saghen/blink.cmp",

    -- Stable release only
    version = "1.*",

    lazy = false,

    opts = {
      -- Keyboard controls
      keymap = {
        preset = "default",
      },

      -- Completion window
      completion = {
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 300,
        },

        menu = {
          border = "rounded",
        },
      },

      -- Completion sources
      sources = {
        default = {
          "lsp",
          "path",
          "snippets",
          "buffer",
        },
      },

      -- Native snippets
      snippets = {
        preset = "default",
      },

      -- Prefer prebuilt matcher
      fuzzy = {
        implementation = "prefer_rust",
      },
    },

    opts_extend = {
      "sources.default",
    },
  },
}
