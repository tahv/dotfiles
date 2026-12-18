---@param lsp_fallback boolean
local function get_formatter_names(lsp_fallback)
  local formatters = require("conform").list_formatters()
  if not vim.tbl_isempty(formatters) then
    return vim.tbl_map(function(f)
      return f.name
    end, formatters)
  elseif lsp_fallback then
    return { "lsp" }
  else
    return {}
  end
end

---@param opts? conform.FormatOpts
local function conform_with_fidget(opts)
  local lsp_fallback = (opts ~= nil) and (opts.lsp_format == "fallback")
  local formatters = get_formatter_names(lsp_fallback)
  local msg_handle = require("fidget.progress").handle.create({
    title = string.format("conform: %s", table.concat(formatters, ", ")),
    lsp_client = { name = "conform.nvim" },
    percentage = nil,
  })
  require("conform").format(opts, function(err)
    msg_handle:finish()
    if err then
      vim.notify(err, vim.log.levels.WARN, { title = "formatting failed" })
    end
  end)
end

--- Format current buffer with `conform.nvim` and report progression with `fidget.nvim`.
--- Adapted from: https://github.com/stevearc/conform.nvim/issues/250#issuecomment-1871929168
---@param opts? conform.FormatOpts
local function conform_with_spinner(opts)
  local lsp_fallback = (opts ~= nil) and (opts.lsp_format == "fallback")
  local formatters = get_formatter_names(lsp_fallback)
  local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
  vim.notify(table.concat(formatters, ", "), vim.log.levels.INFO, {
    id = "conform_progress",
    title = "Conform Progress",
    timeout = 0,
    opts = function(notif)
      notif.icon = spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
    end,
  })

  require("conform").format(opts, function(err)
    local msg = err and err or "Format finished"
    local level = err and vim.log.levels.ERROR or vim.log.levels.INFO
    vim.notify(msg, level, {
      id = "conform_progress",
      title = "Conform Progress",
      timeout = 3000,
    })
  end)
end

--- Format current buffer with `conform.nvim` and report progression.
---@param opts? conform.FormatOpts
local function conform_format_with_progression(opts)
  local have_fidget, _ = pcall(require, "fidget.progress")
  if have_fidget then
    conform_with_fidget(opts)
  else
    conform_with_spinner(opts)
  end
end

require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    { src = "https://github.com/stevearc/conform.nvim" },
  })
  require("conform").setup({
    formatters_by_ft = {
      lua = { "stylua" },
      rust = { "rustfmt", lsp_format = "fallback" },
      nu = { "nufmt", "trim_newlines", "trim_whitespace" },
      toml = { "tombi" },
      yaml = { lsp_format = "first", "trim_newlines", "trim_whitespace" },
      markdown = { "rumdl", "trim_newlines", "trim_whitespace" },
      python = { "ruff_organize_imports", "ruff_format" },
      json = { lsp_format = "first" },
      just = { "just", lsp_format = "first" },
      ["_"] = { "trim_newlines", "trim_whitespace" },
    },
    formatters = {
      rustfmt = {
        options = {
          default_edition = "2024",
          nightly = true,
        },
      },
      rumdl = {
        prepend_args = {
          -- Fallback defaults for projects without a rumdl.toml of their own.
          -- MD034: leave bare URLs/emails
          -- MD036: don't rewrite bold text (e.g. **Example:**) into level-2 headings.
          -- MD041: First line h1
          "--config",
          'global.disable = ["MD034", "MD036", "MD041"]',
          "--config",
          "MD013.line-length = 80",
          "--config",
          "MD013.reflow = true",
          "--config",
          'MD013.reflow-mode = "semantic-line-breaks"',
        },
      },
    },
  })

  vim.keymap.set({ "n", "v" }, "<leader>cf", function()
    conform_format_with_progression({
      timeout_ms = 3000,
      async = true,
      quiet = false,
      lsp_format = "fallback",
    })
  end, { desc = "[f]ormat code" })
end)
