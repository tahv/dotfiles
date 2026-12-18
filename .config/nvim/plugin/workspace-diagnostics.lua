require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/artemave/workspace-diagnostics.nvim" },
  })

  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("lsp-attach-diagnostics", { clear = true }),
    callback = function(args)
      local buf = args.buf
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if not client then
        return
      end

      if client:supports_method("workspace/diagnostic", buf) then
        vim.lsp.buf.workspace_diagnostics({ client_id = client.id })
      else
        require("workspace-diagnostics").populate_workspace_diagnostics(client, buf)
      end
    end,
  })
end)
