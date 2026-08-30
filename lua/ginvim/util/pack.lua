---@class ginvim.util.pack
local M = {}

function M.add(specs)
  vim.pack.add(specs)
end

function M.remove_unused()
  local unused = vim.iter(vim.pack.get(nil, { info = false }))
    :filter(function(plugin)
      return not plugin.active
    end)
    :map(function(plugin)
      return plugin.spec.name
    end)
    :totable()

  if #unused > 0 then
    vim.pack.del(unused)
  end
end

function M.on_change(plugin_name, kinds, callback, desc)
  require("ginvim.util.autocmd").create("PackChanged", "*", function(event)
    local name, kind = event.data.spec.name, event.data.kind
    if name ~= plugin_name or not vim.tbl_contains(kinds, kind) then
      return
    end
    if not event.data.active then
      vim.cmd.packadd(plugin_name)
    end
    callback(event.data)
  end, desc)
end

return M
