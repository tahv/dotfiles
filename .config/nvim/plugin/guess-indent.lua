require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/nmac427/guess-indent.nvim" },
  })

  require("guess-indent").setup({
    override_editorconfig = false,
  })
end)
