---@class ginvim.util
---@field autocmd ginvim.util.autocmd
---@field keymap ginvim.util.keymap
---@field pack ginvim.util.pack
---@field scheduler ginvim.util.scheduler
local M = {}

setmetatable(M, {
  __index = function(t, k)
    t[k] = require("ginvim.util." .. k)
    return t[k]
  end,
})

return M
