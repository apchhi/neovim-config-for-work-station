-- ==========================================
-- Oil.nvim - File manager
-- ==========================================

return {
  {
    "stevearc/oil.nvim",
    lazy = false,

    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },

    opts = {
      default_file_explorer = true,

      columns = {
        "icon",
      },

      view_options = {
        show_hidden = true,
      },

      skip_confirm_for_simple_edits = false,

      keymaps = {
        ["<CR>"] = "actions.select",
        ["<C-p>"] = "actions.preview",
        ["-"] = "actions.parent",
        ["g."] = "actions.toggle_hidden",
        ["q"] = "actions.close",
      },
    },
  },
}
