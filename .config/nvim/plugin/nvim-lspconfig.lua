require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig", version = vim.version.range("*") },
    { src = "https://github.com/j-hui/fidget.nvim" },
  })

  vim.lsp.enable({
    "jsonls",
    "just",
    "lua_ls",
    -- "powershell_es",
    -- "qmlls",
    "ruff",
    "rumdl",
    "rust_analyzer",
    "tombi",
    "ty",
    "typos_lsp",
    "yamlls",
    "mpls",
    "ltex_plus",
  })

  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
    callback = function(args)
      local buf = args.buf
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if not client then
        return
      end

      -- Linked editing, e.g., paired HTML tags
      if client:supports_method("textDocument/linkedEditingRange", buf) then
        vim.lsp.linked_editing_range.enable(true, { bufnr = buf })
      end

      -- Inline color swatches
      if client:supports_method("textDocument/documentColor", buf) then
        vim.lsp.document_color.enable(true, { bufnr = buf })
      end

      -- Disable semantic tokens in TOML files
      if client.name == "tombi" then
        client.server_capabilities.semanticTokensProvider = nil
      end
    end,
  })

  -- Reset diagnostics on detach so `:lsp restart/:lsp stop` don't leave stale state
  vim.api.nvim_create_autocmd("LspDetach", {
    group = vim.api.nvim_create_augroup("lsp-detach-cleanup", { clear = true }),
    callback = function(args)
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if not client then
        return
      end

      local prefix = ("nvim.lsp.%s.%d"):format(client.name, client.id)
      for namespace, metadata in pairs(vim.diagnostic.get_namespaces()) do
        local name = metadata.name or ""
        if name == prefix or vim.startswith(name, prefix .. ".") then
          vim.diagnostic.reset(namespace)
        end
      end
    end,
  })
end)
