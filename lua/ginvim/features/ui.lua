local M = {}

function M.setup(config)
  local pack = require("ginvim.util.pack")
  local scheduler = require("ginvim.util.scheduler")

  scheduler.now(function()
    pack.add({ { src = "https://github.com/catppuccin/nvim", name = "catppuccin" } })
    vim.cmd.colorscheme("catppuccin-nvim")
  end)

  if config.features.japanese_help then
    scheduler.later(function()
      pack.add({ "https://github.com/vim-jp/vimdoc-ja" })
      vim.opt.helplang:prepend("ja")
    end)
  end
end

return M
