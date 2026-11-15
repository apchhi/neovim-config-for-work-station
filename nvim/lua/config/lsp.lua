-- ==========================================
-- Python LSP: Pyright + Ruff
-- Neovim 0.12+
-- ==========================================

-- ==========================================
-- Common LSP capabilities
-- ==========================================

local capabilities = vim.lsp.protocol.make_client_capabilities()

capabilities.general.positionEncodings = {
  "utf-16",
}

-- ==========================================
-- Pyright: types and code navigation
-- ==========================================

vim.lsp.config("pyright", {
  capabilities = vim.deepcopy(capabilities),

  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },

  root_markers = {
    "pyrightconfig.json",
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    "requirements.txt",
    ".git",
  },

  settings = {
    pyright = {
      disableOrganizeImports = true,
    },

    python = {
      analysis = {
        typeCheckingMode = "basic",
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "openFilesOnly",
      },
    },
  },
})

-- ==========================================
-- Ruff: linting and formatting
-- ==========================================

vim.lsp.config("ruff", {
  capabilities = vim.deepcopy(capabilities),

  cmd = { "ruff", "server" },
  filetypes = { "python" },

  root_markers = {
    "pyproject.toml",
    "ruff.toml",
    ".ruff.toml",
    ".git",
  },

  init_options = {
    settings = {
      configurationPreference = "filesystemFirst",
    },
  },
})

-- ==========================================
-- Prefer Pyright for hover information
-- ==========================================

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup(
    "python_lsp_attach",
    { clear = true }
  ),

  callback = function(args)
    local client = vim.lsp.get_client_by_id(
      args.data.client_id
    )

    if client and client.name == "ruff" then
      client.server_capabilities.hoverProvider = false
    end
  end,
})

-- ==========================================
-- Enable language servers
-- ==========================================

-- ==========================================
-- Automatic Python .venv detection
-- ==========================================

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup(
    "python_venv_detection",
    { clear = true }
  ),

  callback = function(args)
    local client = vim.lsp.get_client_by_id(
      args.data.client_id
    )

    if not client or client.name ~= "pyright" then
      return
    end

    local root = client.root_dir

    if not root then
      return
    end

    local python = root .. "/.venv/bin/python"

    if vim.fn.executable(python) ~= 1 then
      return
    end

    client.settings = client.settings or {}
    client.settings.python =
      client.settings.python or {}

    client.settings.python.pythonPath = python

    client:notify(
      "workspace/didChangeConfiguration",
      { settings = client.settings }
    )
  end,
})

vim.lsp.enable({ "pyright", "ruff" })
