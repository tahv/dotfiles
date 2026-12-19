require("lazyload").now({ enabled = true }, function()
  vim.pack.add({
    { src = "https://github.com/folke/snacks.nvim", version = vim.version.range("*") },
  })

  Snacks.setup({
    bigfile = {
      enabled = true,
      notify = true,
    },
    quickfile = { enabled = true },
    dashboard = {
      enabled = true,
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 2 },
        function()
          if not _G.nvim_startup_ms then
            _G.nvim_startup_ms = Config.nvim_start_time
                and string.format("%.2f", (vim.uv.hrtime() - Config.nvim_start_time) / 1e6)
              or "?"
          end
          local ms = _G.nvim_startup_ms
          local plugin_count = #vim.fn.glob(vim.fn.stdpath("data") .. "/site/pack/*/*/*", false, true)
          return {
            align = "center",
            text = {
              { "⚡ Neovim started with ", hl = "footer" },
              { tostring(plugin_count), hl = "special" },
              { " plugins in ", hl = "footer" },
              { ms .. "ms", hl = "special" },
            },
          }
        end,
      },
      preset = {
        ---@type snacks.dashboard.Item[]
        keys = {
          { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
          { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
          { icon = "󰏗 ", key = "P", desc = "Pack", action = ":Pack" },
          { icon = " ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
    },
    dim = {
      enabled = false,
      animate = { enabled = false },
    },
    gitbrowse = {
      notify = true,
      url_patterns = {
        ["gitlab%.org"] = {
          branch = "/-/tree/{branch}",
          file = "/-/blob/{branch}/{file}#L{line_start}-L{line_end}",
          permalink = "/-/blob/{commit}/{file}#L{line_start}-L{line_end}",
          commit = "/-/commit/{commit}",
        },
      },
    },
    indent = {
      enabled = true,
      scope = { char = "▏" },
      indent = { char = "▏" },
      animate = { enabled = false },
    },
    input = { enabled = true },
    notifier = { enabled = true },
    picker = {
      show_delay = 0, -- ms to wait before showing the picker while no results yet
      ui_select = true, -- replace `vim.ui.select` with the snacks picker
      main = {
        file = false,
        current = true,
      },
    },
    styles = {
      notification = {
        wo = { wrap = true },
      },
      notification_history = {
        relative = "editor",
        width = 0.9,
        height = 0.9,
      },
    },
    words = {
      enabled = true,
      debounce = 100,
    },
  })

  -- Search

  vim.keymap.set("n", "<leader><space>", function()
    Snacks.picker.buffers()
  end, { desc = "[ ] search buffers" })

  vim.keymap.set("n", "<leader>sm", function()
    Snacks.picker.buffers({ modified = true })
  end, { desc = "search [m]odified buffers" })

  vim.keymap.set("n", "<leader>sD", function()
    Snacks.picker.diagnostics()
  end, { desc = "search [D]iagnostics" })

  vim.keymap.set("n", "<leader>sd", function()
    Snacks.picker.diagnostics_buffer()
  end, { desc = "search buffer [d]iagnostics" })

  vim.keymap.set("n", "<leader>sb", function()
    Snacks.picker.lines()
  end, { desc = "search [b]uffer lines" })

  vim.keymap.set("n", "<leader>sf", function()
    Snacks.picker.files({ hidden = true })
  end, { desc = "search [f]iles" })

  vim.keymap.set("n", "<leader>sc", function()
    local dir = vim.fs.dirname(vim.uv.fs_realpath(vim.fn.stdpath("config")))
    Snacks.picker.files({ cwd = dir, hidden = true })
  end, { desc = "search [c]onfig dotfiles" })

  vim.keymap.set("n", "<leader>sC", function()
    Snacks.picker.colorschemes()
  end, { desc = "select [c]olorschemes" })

  vim.keymap.set("n", "<leader>sg", function()
    Snacks.picker.grep({ hidden = true })
  end, { desc = "[g]rep" })

  vim.keymap.set("n", "<leader>sG", function()
    Snacks.picker.grep_word()
  end, { desc = "[G]rep word" })

  vim.keymap.set("n", "<leader>sh", function()
    Snacks.picker.help()
  end, { desc = "search [h]elp" })

  vim.keymap.set("n", "<leader>sk", function()
    Snacks.picker.keymaps()
  end, { desc = "search [k]eymaps" })

  vim.keymap.set("n", "<leader>sr", function()
    Snacks.picker.resume()
  end, { desc = "[r]esume last search" })

  -- Git

  vim.keymap.set("n", "<leader>gl", function()
    Snacks.picker.git_log()
  end, { desc = "search git [l]og" })

  vim.keymap.set("n", "<leader>gL", function()
    Snacks.picker.git_log_line()
  end, { desc = "search git log [L]ine" })

  vim.keymap.set("n", "<leader>gf", function()
    Snacks.picker.git_log_file()
  end, { desc = "search git log [f]ile" })

  vim.keymap.set("n", "<leader>gs", function()
    Snacks.picker.git_status()
  end, { desc = "search git [s]tatus" })

  vim.keymap.set("n", "<leader>gB", function()
    Snacks.git.blame_line()
  end, { desc = "[b]lame line" })

  vim.keymap.set("n", "<leader>go", function()
    Snacks.gitbrowse.open({ what = "repo" })
  end, { desc = "[o]pen git repo" })

  vim.keymap.set("n", "<leader>gO", function()
    Snacks.gitbrowse.open({ what = "file" })
  end, { desc = "[O]pen git file" })

  -- LSP

  vim.keymap.set("n", "gd", function()
    Snacks.picker.lsp_definitions({ auto_confirm = true })
  end, { desc = "goto [d]efinition" })

  vim.keymap.set("n", "gD", function()
    Snacks.picker.lsp_declarations()
  end, { desc = "goto [D]eclaration" })

  vim.keymap.set("n", "grr", function()
    Snacks.picker.lsp_references({ include_current = true })
  end, { desc = "goto [r]eferences" })

  vim.keymap.set("n", "gri", function()
    Snacks.picker.lsp_implementations()
  end, { desc = "goto [i]mplementation" })

  vim.keymap.set("n", "grt", function()
    Snacks.picker.lsp_type_definitions()
  end, { desc = "goto [t]ype definition" })

  vim.keymap.set("n", "<leader>ss", function()
    Snacks.picker.lsp_symbols()
  end, { desc = "search document [s]ymbols" })

  vim.keymap.set("n", "gO", function()
    Snacks.picker.lsp_symbols()
  end, { desc = "search document symb[O]ls" })

  vim.keymap.set("n", "<leader>sS", function()
    Snacks.picker.lsp_workspace_symbols()
  end, { desc = "search workspace [S]ymbols" })

  -- Other

  vim.keymap.set("n", "<leader>bd", function()
    Snacks.bufdelete.delete()
  end, { desc = "buffer [d]elete" })

  vim.keymap.set("n", "<leader>bD", function()
    Snacks.bufdelete.delete({ force = true })
  end, { desc = "buffer [D]elete (force)" })

  vim.keymap.set("n", "<leader>gg", function()
    Snacks.lazygit()
  end, { desc = "Lazy[g]it" })

  vim.keymap.set("n", "z=", function()
    Snacks.picker.spelling()
  end, { desc = "Spelling suggestions" })

  vim.keymap.set("n", "<leader>tn", function()
    Snacks.notifier.show_history()
  end, { desc = "[n]otification History" })

  -- Floating terminal

  vim.keymap.set("n", "<leader>tt", function()
    Snacks.terminal(nil, { win = { position = "float", border = "rounded" } })
  end, { desc = "Toggle [t]erminal" })

  vim.keymap.set("n", "<leader>tr", function()
    Snacks.terminal.toggle("tuicr --theme tokyo-night-storm", { win = { position = "float", border = "rounded" } })
  end, { desc = "tuic[r]" })

  -- Words

  vim.keymap.set({ "n", "t" }, "]]", function()
    Snacks.words.jump(vim.v.count1)
  end, { desc = "next LSP reference" })

  vim.keymap.set({ "n", "t" }, "[[", function()
    Snacks.words.jump(-vim.v.count1)
  end, { desc = "previous LSP reference" })
end)
