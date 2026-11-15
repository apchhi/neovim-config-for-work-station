-- ==========================================
-- Keymaps
-- Leader = Space
-- ==========================================

local map = vim.keymap.set

-- Save and quit
map("n", "<leader>w", "<cmd>write<cr>",
    { desc = "Save file" })

map("n", "<leader>q", "<cmd>quit<cr>",
    { desc = "Quit window" })

-- Clear search highlighting
map("n", "<Esc>", "<cmd>nohlsearch<cr>",
    { desc = "Clear search" })

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Split windows
map("n", "<leader>sv", "<cmd>vsplit<cr>",
    { desc = "Vertical split" })

map("n", "<leader>sh", "<cmd>split<cr>",
    { desc = "Horizontal split" })

-- Buffers
map("n", "<S-l>", "<cmd>bnext<cr>")
map("n", "<S-h>", "<cmd>bprevious<cr>")

-- Better visual indentation
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Move selected lines
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- ==========================================
-- LSP keymaps
-- ==========================================

map("n", "gd", vim.lsp.buf.definition,
    { desc = "Go to definition" })

map("n", "gr", vim.lsp.buf.references,
    { desc = "Find references" })

map("n", "K", vim.lsp.buf.hover,
    { desc = "Show documentation" })

map("n", "<leader>rn", vim.lsp.buf.rename,
    { desc = "Rename symbol" })

map({ "n", "v" }, "<leader>ca",
    vim.lsp.buf.code_action,
    { desc = "Code actions" })


-- ==========================================
-- Formatting
-- ==========================================

map("n", "<leader>f", function()
  local is_python = vim.bo.filetype == "python"

  vim.lsp.buf.format({
    async = false,
    timeout_ms = 3000,

    filter = function(client)
      if is_python then
        return client.name == "ruff"
      end

      return client.server_capabilities.documentFormattingProvider == true
    end,
  })
end, { desc = "Format code (Ruff for Python)" })


map("n", "<leader>d",
    vim.diagnostic.open_float,
    { desc = "Show diagnostics" })

map("n", "]d", function()
    vim.diagnostic.jump({ count = 1 })
end, { desc = "Next diagnostic" })

map("n", "[d", function()
    vim.diagnostic.jump({ count = -1 })
end, { desc = "Previous diagnostic" })


-- ==========================================
-- File manager
-- ==========================================

map("n", "<leader>e", "<cmd>Oil<cr>",
    { desc = "Open file manager" })


