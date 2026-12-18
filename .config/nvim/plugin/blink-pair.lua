require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/saghen/blink.pairs", version = vim.version.range("*") },
    { src = "https://github.com/saghen/blink.lib" },
  })

  ---@diagnostic disable-next-line: undefined-field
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
