require("lazyload").on_vim_enter(function()
  vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
      if ev.data.spec.name ~= "nvim-treesitter" then
        return
      end
      if ev.data.kind == "update" then
        -- TODO(tga): check mingw64 on Windows
        vim.cmd("TSUpdate")
      end
    end,
  })

  vim.pack.add({
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
  })

  require("vim.treesitter.query").add_predicate("is-mise?", function(_, _, bufnr, _)
    local filepath = vim.fs.normalize(vim.api.nvim_buf_get_name(tonumber(bufnr) or 0))
    local filename = vim.fn.fnamemodify(filepath, ":t")
    return filename:match("^%.?mise.*%.toml$") ~= nil
        or filepath:match("/%.?mise/config%.toml$") ~= nil
        or filepath:match("/%.?mise/config%.local%.toml$") ~= nil
        or filepath:match("/%.?mise/config%.[^/]+%.toml$") ~= nil
        or filepath:match("/%.config/mise/mise%.toml$") ~= nil
        or filepath:match("/%.config/mise/mise%.local%.toml$") ~= nil
        or filepath:match("/%.?mise/conf%.d/[^/]+%.toml$") ~= nil
  end, { force = true, all = false })

  --- Registered at `plugin/` sourcing time (step 11) so it runs before LSP's
  --- FileType handlers (registered at VimEnter), preventing race conditions
  --- with plugins that use treesitter queries on LspAttach."
  vim.api.nvim_create_autocmd("FileType", {
    desc = "Auto-start treesitter highlighting for every buffer",
    group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
    callback = function(args)
      local bufnr = args.buf
      local ft = args.match

      if ft == "" then
        return
      end

      local lang = vim.treesitter.language.get_lang(ft)
      if not lang then
        return
      end

      local ok = pcall(vim.treesitter.start, bufnr, lang)
      if ok then
        return
      end

      if not require("nvim-treesitter.parsers")[lang] then
        return
      end

      if vim.fn.executable("tree-sitter") == 0 then
        vim.api.nvim_echo(
          { { "error: Missing 'tree-sitter' CLI, install it with 'mason.nvim'", "ErrorMsg" } },
          true,
          {}
        )
        return
      end

      require("nvim-treesitter").install({ lang }, { summary = true }):wait(30000)
      pcall(vim.treesitter.start, bufnr, lang)
      -- vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
  })
end)
