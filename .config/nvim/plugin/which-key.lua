require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/folke/which-key.nvim", version = vim.version.range("*") },
  })

  require("which-key").setup({
    preset = "helix",
    icons = { mappings = true },
  } --[[@as wk.Opts]])

  require("which-key").add({
    { "<leader>b", group = "[b]uffer", icon = "󰈔" },
    { "<leader>c", group = "[c]ode", icon = "" },
    { "<leader>s", group = "[s]earch", icon = "" },
    { "<leader>t", group = "[t]oggle", icon = "" },
    { "<leader>w", group = "[w]indow", icon = "" },
    { "<leader>g", group = "[g]it", icon = "" },
    { "gs", desc = "[s]urround" },
    -- Default LSP keymaps
    { "grn", desc = "LSP re[n]ame", mode = "n" },
    { "gra", desc = "LSP code [a]ction", mode = { "n", "x" } },
    { "grr", desc = "LSP [r]eferences", mode = "n" },
    { "gri", desc = "LSP [i]implementation", mode = "n" },
    { "grt", desc = "LSP [t]ype definition", mode = "n" },
    { "grx", desc = "LSP run codelens", mode = "n" },
    { "gO", desc = "LSP document symb[O]ls", mode = "n" },
    { "<C-S>", desc = "[s]ignature help", mode = { "i", "s" } },
  })
end)
