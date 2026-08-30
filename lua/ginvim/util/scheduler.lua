---@class ginvim.util.scheduler
local M = {}

function M.setup()
  local misc = require("mini.misc")
  M.now = function(callback)
    misc.safely("now", callback)
  end
  M.later = function(callback)
    misc.safely("later", callback)
  end
  M.now_if_args = vim.fn.argc(-1) > 0 and M.now or M.later
end

return M
