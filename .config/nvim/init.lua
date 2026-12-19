local nvim_start_time = vim.uv.hrtime()

vim.loader.enable()

-- Define a global 'Config' table to be able to pass data between scripts
_G.Config = {
  nvim_start_time = nvim_start_time,
  nvim_startup_ms = nil, -- set when Snacks dashboard is initialized
}

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("options")
require("keymaps")
require("autocmds")
require("vim._core.ui2").enable()
