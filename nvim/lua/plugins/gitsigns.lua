-- ==========================================
-- Gitsigns.nvim - Git integration
-- ==========================================

return {
  {
    "lewis6991/gitsigns.nvim",

    event = { "BufReadPre", "BufNewFile" },

    opts = {
      signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
        untracked = { text = "┆" },
      },

      current_line_blame = false,

      on_attach = function(bufnr)
        local gs = require("gitsigns")

        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, {
            buffer = bufnr,
            desc = desc,
          })
        end

        -- Navigate changes
        map("n", "]c", function()
          gs.nav_hunk("next")
        end, "Next Git change")

        map("n", "[c", function()
          gs.nav_hunk("prev")
        end, "Previous Git change")

        -- Preview changes
        map("n", "<leader>gp",
          gs.preview_hunk,
          "Preview Git change")

        -- Stage changes
        map("n", "<leader>gs",
          gs.stage_hunk,
          "Stage Git change")

        -- Show blame
        map("n", "<leader>gb", function()
          gs.blame_line({ full = true })
        end, "Git blame")

        -- Toggle inline blame
        map("n", "<leader>gB",
          gs.toggle_current_line_blame,
          "Toggle Git blame")
      end,
    },
  },
}
