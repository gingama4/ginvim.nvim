local M = {}

local did_setup = false

---Set up ginvim.nvim.
function M.setup(opts)
  if did_setup then
    vim.notify("ginvim.nvim has already been set up", vim.log.levels.WARN)
    return
  end

  if vim.fn.has("nvim-0.12") == 0 then
    error("ginvim.nvim requires Neovim >= 0.12")
  end

  local config = require("ginvim.config").resolve(opts)

  -- mini.nvim supplies the protected execution helper used by all modules.
  vim.pack.add({ "https://github.com/nvim-mini/mini.nvim" })

  local scheduler = require("ginvim.util.scheduler")
  scheduler.setup()

  require("ginvim.core.options")
  require("ginvim.core.autocmds")
  require("ginvim.core.keymaps").setup()
  require("ginvim.core.commands")
  require("ginvim.features").setup(config)

  did_setup = true
end

return M
