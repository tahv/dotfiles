vim.o.mouse = "a" -- Enable mouse in all modes
vim.o.clipboard = "unnamedplus" -- Sync clipboard between OS and vim
vim.o.completeopt = "menu,menuone,noselect" -- Completion options

-- Scroll off
vim.o.scrolloff = 5 -- Keep n lines above & below cursor
vim.o.sidescrolloff = 5 -- Keep n lines left & right of cursor

-- Indentation
vim.o.tabstop = 4 -- Tab width
-- vim.opt.softtabstop = 2
-- vim.opt.shiftwidth = 2
vim.o.expandtab = true -- Use spaces instead of tabs
vim.o.autoindent = true -- Copy indent from current line
vim.o.smartindent = false -- Smart auto-indenting

-- Search
vim.o.ignorecase = true -- Case insensitive search
vim.o.smartcase = true -- Case sensitive search if uppercase in search
vim.o.hlsearch = true -- Highlight search results
vim.o.incsearch = true -- Show matches as you type

-- Line numbers
vim.o.number = true -- Show line numbers
vim.o.relativenumber = true -- Relative line numbers

-- Display
vim.o.signcolumn = "yes" -- Always show sign column
vim.o.termguicolors = true -- Enable 24-bit colors (make sure terminal supports it)
vim.o.cursorline = true -- Highlight cursor line
-- vim.o.winborder = "solid" -- Floating windows style
vim.o.wrap = false -- No line wrap
vim.o.breakindent = true
vim.o.colorcolumn = "80,88" -- Vertical rulers

-- Undo and Swap
vim.o.undofile = true -- Save undo history
vim.o.undolevels = 10000 -- Max number if changes that can be undone
vim.o.updatetime = 250 -- Faster completion: fire 'CursorHold' autocommand
vim.o.backupcopy = "yes" -- Write in-place; keeps file watchers on symlinked files working
vim.o.swapfile = false -- Don't create swap
vim.o.timeoutlen = 300 -- Key timeout duration

vim.opt.fillchars = {
  diff = "╱",
}

vim.diagnostic.config({
  jump = { float = true },
  virtual_text = {
    format = function(diag)
      if diag.source and diag.code then
        return string.format("%s [%s]", diag.source, diag.code)
      elseif diag.source then
        return string.format("%s", diag.source)
      elseif diag.code then
        return string.format("[%s]", diag.code)
      end
      return diag.message
    end,
  },
  float = {
    border = "rounded",
    format = function(diag)
      if diag.source then
        return string.format("%s: %s", diag.source, diag.message)
      end
      return diag.message
    end,
  },
})
