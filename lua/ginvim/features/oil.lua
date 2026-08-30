local M = {}

function M.setup()
  require("ginvim.util.scheduler").later(function()
    require("ginvim.util.pack").add({ { src = "https://github.com/stevearc/oil.nvim", name = "oil" } })
    require("oil").setup({
      view_options = {
        show_hidden = true,
      },
    })
    require("ginvim.util.keymap").set({ "<leader>e", "<Cmd>Oil<CR>", desc = "Open Explorer" })
  end)
end

return M

