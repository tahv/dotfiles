require("lazyload").on_vim_enter(function()
  vim.pack.add({
    {
      src = "https://github.com/saghen/blink.pairs",
      version = vim.version.range("*"),
    },
    { src = "https://github.com/saghen/blink.lib" },
  })

  require("blink.pairs").download():pwait(60000)
  require("blink.pairs").setup({
    highlights = {
      groups = { "BlinkPairs" }, -- disable rainbow highlighting
    },
    mappings = {
      wrap = {},
    },
  })
end)
