require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter-context" },
  })

  require("treesitter-context").setup({
    multiwindow = true,
    mode = "cursor",
    max_lines = 5,
    multiline_threshold = 1,
  })

  vim.keymap.set("n", "<leader>tc", ":TSContext toggle<CR>", { desc = "[t]oggle code [c]ontext" })
  -- vim.keymap.set("n", "[c", function() require("treesitter-context").go_to_context(vim.v.count1) end, { desc = "Go to [c]ontext" })
end)
