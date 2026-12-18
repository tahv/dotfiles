require("lazyload").now({ enabled = true }, function()
  vim.pack.add({
    { src = "https://github.com/nvim-mini/mini.icons", version = vim.version.range("*") },
  })

  require("mini.icons").setup({
    file = {
      [".keep"] = { glyph = "󰊢", hl = "MiniIconsGrey" },
    },
  })

  -- Mock nvim-web-devicons for plugins that depend on it.
  -- The mock must be in place before consumers load.
  package.preload["nvim-web-devicons"] = function()
    require("mini.icons").mock_nvim_web_devicons()
    return package.loaded["nvim-web-devicons"]
  end
end)
