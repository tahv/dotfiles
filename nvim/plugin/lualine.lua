require("lazyload").on_vim_enter(function()
  vim.pack.add({
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
  })

  require("lualine").setup({
    options = {
      disabled_filetypes = { "NvimTree" },
      theme = "auto",
      component_separators = { left = "", right = "" },
      section_separators = { left = "", right = "" },
      globalstatus = true,
    },
  })

  vim.opt.showmode = false
end, { sync = true })
