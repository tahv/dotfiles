require("lazyload").now({ enabled = true }, function()
  vim.pack.add({
    { src = "https://github.com/barrettruth/canola.nvim" },
    { src = "https://github.com/malewicz1337/oil-git.nvim" },
  })

  --- Returns the current directory
  function _G.get_oil_winbar()
    local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
    local dir = require("oil").get_current_dir(bufnr)
    if dir then
      return vim.fn.fnamemodify(dir, ":~")
    else
      return vim.api.nvim_buf_get_name(0)
    end
  end

  require("oil").setup({
    lsp_file_methods = {
      enabled = true,
    },
    win_options = {
      winbar = "%!v:lua.get_oil_winbar()",
    },
    view_options = {
      show_hidden = true,
    },
    float = {
      padding = 3,
    },
    skip_confirm_for_simple_edits = true,
    delete_to_trash = true,
    keymaps = {
      ["<C-s>"] = false,
      ["<C-h>"] = false,
      ["<C-l>"] = false,
      ["<C-r>"] = "actions.refresh",
      ["q"] = "actions.close",
    },
  })

  vim.keymap.set("n", "<leader>e", "<cmd>Oil<cr>", { desc = "[e]xplorer (buffer dir)" })
  vim.keymap.set("n", "<leader>E", function()
    require("oil.actions").open_cwd.callback()
  end, { desc = "[E]xplorer (root)" })
end)
