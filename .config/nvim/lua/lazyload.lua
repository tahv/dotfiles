local M = {}

--- @param opts? { enabled?: boolean }
--- @param fn fun()
M.now = function(opts, fn)
  if opts and opts.enabled == false then
    return
  end
  fn()
end

--- @param opts? { enabled?: boolean }
--- @param fn fun()
M.later = function(opts, fn)
  if opts and opts.enabled == false then
    return
  end
  vim.schedule(fn)
end

--- @param opts? { enabled?: boolean, pattern?: string | string[] }
--- @param event vim.api.keyset.events | vim.api.keyset.events[]
--- @param fn fun()
M.on_event = function(opts, event, fn)
  if opts and opts.enabled == false then
    return
  end
  vim.api.nvim_create_autocmd(event, {
    once = true,
    callback = fn,
    pattern = opts and opts.pattern,
  })
end

--- @param opts? { enabled?: boolean }
--- @param pattern string | string[]
--- @param fn fun()
M.on_filetype = function(opts, pattern, fn)
  if opts and opts.enabled == false then
    return
  end
  vim.api.nvim_create_autocmd("FileType", {
    once = true,
    pattern = pattern,
    callback = fn,
  })
end

--- @param plugin_name string
--- @param kinds ('install' |'update' |'delete')[]
--- @param callback string | fun(args: vim.api.keyset.create_autocmd.callback_args): boolean?
--- @param desc? string
M.on_pack_changed = function(plugin_name, kinds, callback, desc)
  vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("custom-pack-changed", {}),
    pattern = "*",
    desc = desc,
    callback = function(ev)
      local name = ev.data.spec.name
      local kind = ev.data.kind
      if not (name == plugin_name and vim.tbl_contains(kinds, kind)) then
        return
      end
      if not ev.data.active then
        vim.cmd.packadd(plugin_name)
      end
      callback(ev.data)
    end,
  })
end

return M
