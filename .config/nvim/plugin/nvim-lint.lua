require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/mfussenegger/nvim-lint" },
  })

  require("lint").linters_by_ft = {
    python = { "mypy" },
  }

  vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
    group = vim.api.nvim_create_augroup("lint", { clear = true }),
    -- TODO(tga): progression: https://github.com/mfussenegger/nvim-lint/issues/906
    callback = function()
      require("lint").try_lint()
    end,
  })
end)
