---@class ginvim.util.autocmd
local M = {}

M.group = vim.api.nvim_create_augroup("ginvim", { clear = true })

function M.create(event, pattern, callback, desc)
  vim.api.nvim_create_autocmd(event, {
    group = M.group,
    pattern = pattern,
    callback = callback,
    desc = desc,
  })
end

return M
