return {
  {
    "williamboman/mason.nvim",
    opts = {},
  },
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "lua_ls", "rust_analyzer", "ts_ls", "pyright" },
    },
    dependencies = {
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      -------------------------------------------------------
      -- 1️⃣ Common on_attach for all LSPs
      -------------------------------------------------------
      local on_attach = function(_, bufnr)
        vim.bo[bufnr].omnifunc = "v:lua.vim.lsp.omnifunc"
        local opts = { buffer = bufnr, silent = true }

        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
        vim.keymap.set("n", "gl", vim.diagnostic.open_float, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = bufnr, desc = "LSP code action" })
        vim.keymap.set("n", "<leader>af", function()
          vim.lsp.buf.format({ async = true })
        end, { buffer = bufnr, desc = "LSP: Format file" })

        vim.api.nvim_create_autocmd("BufWritePre", {
          buffer = bufnr,
          callback = function()
            vim.lsp.buf.format({ async = false })
          end,
        })
      end

      -------------------------------------------------------
      -- 2️⃣ Define configs for all servers
      -------------------------------------------------------
      vim.lsp.config("lua_ls", {
        on_attach = on_attach,
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
            workspace = { checkThirdParty = false },
          },
        },
      })

      vim.lsp.config("rust_analyzer", { on_attach = on_attach })
      vim.lsp.config("ts_ls", { on_attach = on_attach })
      vim.lsp.config("pyright", { on_attach = on_attach })

      -------------------------------------------------------
      -- 3️⃣ Enable all installed servers
      -------------------------------------------------------
      local mason_lsp = require("mason-lspconfig")
      for _, server in ipairs(mason_lsp.get_installed_servers()) do
        vim.lsp.enable(server)
      end
    end,
  },
}
