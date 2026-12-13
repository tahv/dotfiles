-- Top-level, other plugins requires it to be on runtimepath.
vim.pack.add({
  {
    src = "https://github.com/Saghen/blink.cmp",
    version = vim.version.range("1.*"),
  },
  { src = "https://github.com/rafamadriz/friendly-snippets" },
})

require("lazyload").on_vim_enter(function()
  require("blink.cmp").setup({
    keymap = {
      preset = "none", -- Disable the default preset
      ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "hide", "fallback" },
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      ["<CR>"] = { "accept", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      ["<C-s>"] = { "show_signature", "hide_signature", "fallback" },
    },
    completion = {
      trigger = {
        prefetch_on_insert = false,
        show_on_keyword = true,
      },
      list = {
        selection = {
          preselect = false,
          auto_insert = true,
        },
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 500,
      },
      menu = {
        draw = {
          treesitter = { "lsp" },
        },
        border = "rounded",
      },
      accept = {
        auto_brackets = {
          enabled = false,
        },
      },
    },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    cmdline = {
      enabled = false,
    },
    signature = {
      enabled = true,
      window = {
        border = "rounded",
      },
    },
  })
end)
