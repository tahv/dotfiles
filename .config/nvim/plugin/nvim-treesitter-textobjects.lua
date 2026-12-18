---@param query_string string
---@param query_group? string
---@return fun() function
local function select_textobject(query_string, query_group)
  return function()
    local select = require("nvim-treesitter-textobjects.select")
    select.select_textobject(query_string, query_group)
  end
end

---@param query_string string
---@param query_group? string
---@return fun() function
local function goto_next_start(query_string, query_group)
  return function()
    local select = require("nvim-treesitter-textobjects.move")
    select.goto_next_start(query_string, query_group)
  end
end

---@param query_string string
---@param query_group? string
---@return fun() function
local function goto_next_end(query_string, query_group)
  return function()
    local select = require("nvim-treesitter-textobjects.move")
    select.goto_next_end(query_string, query_group)
  end
end

---@param query_string string
---@param query_group? string
---@return fun() function
local function goto_prev_start(query_string, query_group)
  return function()
    local select = require("nvim-treesitter-textobjects.move")
    select.goto_previous_start(query_string, query_group)
  end
end

---@param query_string string
---@param query_group? string
---@return fun() function
local function goto_prev_end(query_string, query_group)
  return function()
    local select = require("nvim-treesitter-textobjects.move")
    select.goto_previous_end(query_string, query_group)
  end
end

---@param query_string string
---@param query_group? string
---@return fun() function
local function swap_next(query_string, query_group)
  return function()
    local select = require("nvim-treesitter-textobjects.swap")
    select.swap_next(query_string, query_group)
  end
end

---@param query_string string
---@param query_group? string
---@return fun() function
local function swap_prev(query_string, query_group)
  return function()
    local select = require("nvim-treesitter-textobjects.swap")
    select.swap_previous(query_string, query_group)
  end
end

require("lazyload").on_event({ enabled = true }, "VimEnter", function()
  vim.pack.add({
    {
      src = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
      version = "main",
    },
  })

  require("nvim-treesitter-textobjects").setup({
    select = {},
    move = {
      set_jumps = true, -- Add to jumplist
    },
  })

  vim.g.no_plugin_maps = true

  -- Select text objects
  vim.keymap.set("n", "<leader>tc", ":TSContext toggle<CR>", { desc = "[t]oggle code [c]ontext" })
  vim.keymap.set({ "x", "o" }, "aa", select_textobject("@parameter.outer"), { desc = "outer p[a]rameter" })
  vim.keymap.set({ "x", "o" }, "ia", select_textobject("@parameter.inner"), { desc = "[i]nner p[a]rameter" })
  vim.keymap.set({ "x", "o" }, "af", select_textobject("@function.outer"), { desc = "outer [f]unction" })
  vim.keymap.set({ "x", "o" }, "if", select_textobject("@function.inner"), { desc = "[i]nner [f]unction" })
  vim.keymap.set({ "x", "o" }, "ac", select_textobject("@class.outer"), { desc = "outer [c]lass" })
  vim.keymap.set({ "x", "o" }, "ic", select_textobject("@class.inner"), { desc = "[i]nner [c]lass" })

  -- Move to the next or previous text object
  vim.keymap.set({ "n", "x", "o" }, "]f", goto_next_start("@function.outer"), { desc = "next [f]unction start" })
  vim.keymap.set({ "n", "x", "o" }, "]c", goto_next_start("@class.outer"), { desc = "next [c]lass start" })
  vim.keymap.set({ "n", "x", "o" }, "]F", goto_next_end("@function.outer"), { desc = "next [F]unction end" })
  vim.keymap.set({ "n", "x", "o" }, "]C", goto_next_end("@class.outer"), { desc = "next [C]lass end" })
  vim.keymap.set({ "n", "x", "o" }, "[f", goto_prev_start("@function.outer"), { desc = "previous [f]unction start" })
  vim.keymap.set({ "n", "x", "o" }, "[c", goto_prev_start("@class.outer"), { desc = "previous [c]lass start" })
  vim.keymap.set({ "n", "x", "o" }, "[F", goto_prev_end("@function.outer"), { desc = "previous [F]unction end" })
  vim.keymap.set({ "n", "x", "o" }, "[C", goto_prev_end("@class.outer"), { desc = "previous [C]lass end" })

  -- Swap text objects
  vim.keymap.set("n", "<leader>a", swap_next("@parameter.inner"), { desc = "swap p[a]rameter with next" })
  vim.keymap.set("n", "<leader>A", swap_prev("@parameter.inner"), { desc = "swap p[A]rameter with previous" })

  -- Repeat movement with ; and ,
  vim.keymap.set({ "n", "x", "o" }, ";", function()
    require("nvim-treesitter-textobjects.repeatable_move").repeat_last_move_next()
  end)
  vim.keymap.set({ "n", "x", "o" }, ",", function()
    require("nvim-treesitter-textobjects.repeatable_move").repeat_last_move_previous()
  end)
end)
