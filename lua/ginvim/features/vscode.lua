local M = {}

function M.setup()
  if not vim.g.vscode then
    return
  end
  local set = require("ginvim.util.keymap").set
  set({ "]b", "<Cmd>Tabnext<CR>" })
  set({ "[b", "<Cmd>Tabprev<CR>" })
end

return M

