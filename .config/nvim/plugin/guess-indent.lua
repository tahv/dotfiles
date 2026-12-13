require("lazyload").on_vim_enter(function()
  vim.pack.add({
    { src = "https://github.com/nmac427/guess-indent.nvim" },
  })
  require("guess-indent").setup({
    override_editorconfig = false, -- override settings set by .editorconfig
  })
end)
