vim.loader.enable()

-- Define a global 'Config' table to be able to pass data between scripts
_G.Config = {}

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("options")
require("keymaps")
require("autocmds")
require("vim._core.ui2").enable()
