require("lazyload").now({ enabled = true }, function()
  vim.pack.add({
    { src = "https://github.com/OXY2DEV/markview.nvim" },
  })

  require("markview").setup({
    preview = {
      icon_provider = "mini",
      debounce = 0,
      enable = false,
      enable_hybrid_mode = false,
      hybrid_modes = { "n", "no", "c" },
      linewise_hybrid_mode = true,
      edit_range = { 0, 0 },
    },
    markdown = {
      headings = {
        heading_1 = { icon_hl = "@markup.link", icon = "[%d] " },
        heading_2 = { icon_hl = "@markup.link", icon = "[%d.%d] " },
        heading_3 = { icon_hl = "@markup.link", icon = "[%d.%d.%d] " },
      },
    },
  })

  vim.keymap.set("n", "<leader>tm", ":Markview toggle<CR>", { desc = "toggle render [m]arkdown" })
end)
