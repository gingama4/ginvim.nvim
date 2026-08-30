---@class ginvim.util.keymap
local M = {}

function M.set(map)
  local key = map.key or map[1]
  local action = map.action or map[2]
  local mode = map.mode or "n"
  local opts = vim.tbl_extend("force", { noremap = true, silent = true }, map.opts or {})

  if map.desc then
    opts.desc = map.desc
  end

  vim.keymap.set(mode, key, action, opts)
end

return M
