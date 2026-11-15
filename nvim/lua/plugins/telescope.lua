-- ==========================================
-- Telescope.nvim - Project search
-- ==========================================

return {
  {
    "nvim-telescope/telescope.nvim",

    version = "*",

    dependencies = {
      "nvim-lua/plenary.nvim",
    },

    cmd = "Telescope",

    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>",
        desc = "Find files" },

      { "<leader>fg", "<cmd>Telescope live_grep<cr>",
        desc = "Search text in project" },

      { "<leader>fb", "<cmd>Telescope buffers<cr>",
        desc = "Open buffers" },

      { "<leader>fr", "<cmd>Telescope oldfiles<cr>",
        desc = "Recent files" },

      { "<leader>fh", "<cmd>Telescope help_tags<cr>",
        desc = "Search help" },
    },

    opts = {
      defaults = {
        prompt_prefix = " > ",
        selection_caret = "> ",

        sorting_strategy = "ascending",

        layout_config = {
          horizontal = {
            prompt_position = "top",
            preview_width = 0.55,
          },
        },

        file_ignore_patterns = {
          "%.git/",
          "%.venv/",
          "__pycache__/",
          "node_modules/",
        },
      },

      pickers = {
        find_files = {
          hidden = true,
          find_command = {
            "rg",
            "--files",
            "--hidden",
            "--glob",
            "!.git",
            "--glob",
            "!.venv",
            "--glob",
            "!node_modules",
          },
        },
      },
    },
  },
}
