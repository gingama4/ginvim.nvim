---@class GinVimConfig: GinVimOptions
local M = {}

---Merge user options with the defaults.
---@param opts? GinVimOptions
function M.resolve(opts)
  local defaults = require("ginvim.config.defaults")
  opts = opts or {}
  local config = vim.tbl_deep_extend("force", defaults, opts)

  return config
end

return M
