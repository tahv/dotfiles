require("lazyload").on_event({ enabled = true, pattern = "Cargo.toml" }, "BufRead", function()
  vim.pack.add({
    { src = "https://github.com/saecki/crates.nvim" },
  })
end)
