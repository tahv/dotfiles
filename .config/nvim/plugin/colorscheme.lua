require("lazyload").now({ enabled = true }, function()
  vim.pack.add({
    { src = "https://github.com/folke/tokyonight.nvim" },
  })
  require("tokyonight").setup({
    on_highlights = function(hl, c)
      hl.GitSignsChangeInline = { link = "diffChanged" }
      hl.GitSignsAddInline = { link = "diffAdded" }
      hl.GitSignsDeleteInline = { link = "diffRemoved" }
    end,
  })
end)

require("lazyload").now({ enabled = false }, function()
  vim.pack.add({
    { src = "https://github.com/AlexvZyl/nordic.nvim" },
  })
  require("nordic").setup({
    on_highlight = function(hl, p)
      -- Snacks derived from: https://github.com/AlexvZyl/nordic.nvim/pull/182
      hl.SnacksPicker = { bg = p.bg }
      hl.SnacksPickerInput = { bg = p.bg }
      hl.SnacksPickerPreview = { bg = p.bg }
      hl.SnacksPickerCursorLine = { bg = p.gray2 }
      hl.SnacksPickerTitle = { fg = p.white0, bg = p.bg, bold = true }
      hl.SnacksPickerBorder = { fg = p.white0, bg = p.bg }
      hl.SnacksPickerMatch = { bg = p.gray1, fg = p.orange.bright }
      hl.WhichKeyBorder = { fg = p.white0, bg = p.bg }
    end,
  })
end)

vim.o.background = "dark"
vim.cmd.colorscheme("tokyonight")
