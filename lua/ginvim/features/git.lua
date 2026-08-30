local M = {}

function M.setup()
  local scheduler = require("ginvim.util.scheduler")
  local set = require("ginvim.util.keymap").set

  scheduler.later(function()
    require("ginvim.util.pack").add({
      { src = "https://github.com/sindrets/diffview.nvim", name = "diffview.nvim" },
      { src = "https://github.com/lewis6991/gitsigns.nvim", name = "gitsigns.nvim" },
    })

    require("diffview").setup({
      keymaps = {
        view = { { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Close Diffview" } } },
        file_panel = { { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Close Diffview" } } },
        file_history_panel = { { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "Close Diffview" } } },
      },
      hooks = {
        view_enter = function()
          vim.o.showtabline = 0
        end,
        view_leave = function()
          vim.o.showtabline = 2
        end,
      },
    })

    local gitsigns = require("gitsigns")
    gitsigns.setup({ current_line_blame = true, current_line_blame_opts = { delay = 500 } })
    set({ "<leader>go", "<Cmd>DiffviewOpen<CR>", desc = "Open Diffview" })
    set({ "<leader>gs", gitsigns.stage_hunk, desc = "Stage hunk" })
    set({ "<leader>gs", function()
      gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, mode = "v", desc = "Stage hunk" })
    set({ "<leader>gS", gitsigns.stage_buffer, desc = "Stage buffer" })
  end)

  require("ginvim.util.autocmd").create("FileType", "gitcommit", function(event)
    vim.schedule(function()
      require("ginvim.util.git").attach(event.buf)
    end)
  end, "Add git context to commit message")
end

return M

