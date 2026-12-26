vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function() vim.highlight.on_yank() end,
})

vim.api.nvim_create_autocmd("BufReadCmd", {
  desc = "Open Python wheel",
  pattern = "*.whl",
  group = vim.api.nvim_create_augroup("whl-ft", { clear = true }),
  command = 'call zip#Browse(expand("<amatch>"))',
})

vim.api.nvim_create_autocmd("FileType", {
  desc = "Open help in vertical split",
  pattern = "help",
  command = "wincmd L",
})

vim.api.nvim_create_autocmd("VimResized", {
  desc = "Auto resize splits when resizing the terminal window",
  command = "wincmd =",
})

vim.api.nvim_create_autocmd("BufRead", {
  desc = "Syntax highlighting for dotenv files",
  group = vim.api.nvim_create_augroup("dotenv-ft", { clear = true }),
  pattern = { ".env", ".env.*" },
  callback = function() vim.bo.filetype = "dosini" end,
})

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
  desc = "Show cursorline in active window",
  group = vim.api.nvim_create_augroup("active-cursorline", { clear = true }),
  callback = function() vim.opt_local.cursorline = true end,
})

vim.api.nvim_create_autocmd({ "WinLeave", "BufLeave" }, {
  desc = "Hide cursorline in inactive window",
  group = vim.api.nvim_create_augroup("active-cursorline", { clear = false }),
  callback = function() vim.opt_local.cursorline = false end,
})
