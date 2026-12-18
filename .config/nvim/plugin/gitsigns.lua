require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
  })

  require("gitsigns").setup({
    signs = {
      -- stylua: ignore start
      add =          { text = "▎" },
      change =       { text = "▎" },
      delete =       { text = "▁" },
      topdelete =    { text = "▔" },
      changedelete = { text = "▎" },
      untracked =    { text = "▎" },
      -- stylua: ignore end
    },
    signs_staged = {
      -- stylua: ignore start
      add =          { text = "▎" },
      change =       { text = "▎" },
      delete =       { text = "▁" },
      topdelete =    { text = "▔" },
      changedelete = { text = "▎" },
      untracked =    { text = "▎" },
      -- stylua: ignore end
    },
    current_line_blame_formatter = "<author_time:%x %X> • <author> • <summary>",
    current_line_blame_opts = {
      delay = 100,
    },
    numhl = true,
    signcolumn = false,
  } --[[@as Gitsigns.Config]])

  vim.keymap.set("n", "]h", function()
    if vim.wo.diff then
      vim.cmd.normal({ "]c", bang = true })
    else
      require("gitsigns").nav_hunk("next")
    end
  end, { desc = "Next [h]unk" })

  vim.keymap.set("n", "[h", function()
    if vim.wo.diff then
      vim.cmd.normal({ "[c", bang = true })
    else
      require("gitsigns").nav_hunk("prev")
    end
  end, { desc = "Previous [h]unk" })

  vim.keymap.set("n", "[H", function()
    require("gitsigns").nav_hunk("first")
  end, { desc = "First [H]unk" })

  vim.keymap.set("n", "]H", function()
    require("gitsigns").nav_hunk("last")
  end, { desc = "Last [H]unk" })

  vim.keymap.set("n", "<leader>gd", function()
    require("gitsigns").diffthis(nil, { unified = true })
  end, { desc = "[D]iff this" })

  vim.keymap.set("n", "<leader>gb", function()
    require("gitsigns").toggle_current_line_blame()
  end, { desc = "Toggle line [b]lame" })

  vim.keymap.set("n", "<leader>gB", function()
    require("gitsigns").blame()
  end, { desc = "Blame [B]uffer" })

  vim.keymap.set("n", "<leader>gh", function()
    require("gitsigns").stage_hunk()
  end, { desc = "Stage [h]unk" })

  vim.keymap.set("x", "<leader>gh", function()
    require("gitsigns").stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
  end, { desc = "Stage [h]unk" })

  vim.keymap.set("n", "<leader>gR", function()
    require("gitsigns").reset_hunk()
  end, { desc = "[R]eset hunk" })

  vim.keymap.set("x", "<leader>gR", function()
    require("gitsigns").reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
  end, { desc = "[R]eset hunk" })

  -- vim.keymap.set({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", { desc = "Select Hunk" })
end)
