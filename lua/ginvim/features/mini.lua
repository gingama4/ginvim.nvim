local M = {}

function M.setup()
  local scheduler = require("ginvim.util.scheduler")
  local set = require("ginvim.util.keymap").set

  scheduler.now(function()
    require("mini.basics").setup({
      options = { basic = false },
      mappings = { windows = true, move_with_alt = true },
      autocommands = { relnum_in_visual_mode = true },
    })
  end)

  scheduler.now(function()
    require("mini.icons").setup()
    scheduler.later(MiniIcons.mock_nvim_web_devicons)
    scheduler.later(MiniIcons.tweak_lsp_kind)
  end)

  scheduler.now(function()
    local predicate = function(notification)
      if not (notification.data.source == "lsp_progress" and notification.data.client_name == "lua_ls") then
        return true
      end
      return notification.msg:find("Diagnosing") == nil and notification.msg:find("semantic tokens") == nil
    end
    local sort = function(notifications)
      return MiniNotify.default_sort(vim.tbl_filter(predicate, notifications))
    end
    require("mini.notify").setup({ content = { sort = sort } })
  end)

  scheduler.now(function()
    require("mini.sessions").setup()
    require("mini.starter").setup()
    require("mini.statusline").setup()
    require("mini.tabline").setup()
  end)

  scheduler.now_if_args(function()
    require("mini.misc").setup({ make_global = { "put", "put_text", "stat_summary", "bench_time" } })
    MiniMisc.setup_auto_root()
    MiniMisc.setup_restore_cursor()
    MiniMisc.setup_termbg_sync()
  end)

  scheduler.later(function()
    require("mini.extra").setup()
    local ai = require("mini.ai")
    ai.setup({
      custom_textobjects = {
        B = MiniExtra.gen_ai_spec.buffer(),
        F = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
        o = ai.gen_spec.treesitter({ a = "@block.outer", i = "@block.inner" }),
      },
      search_method = "cover",
    })
  end)

  scheduler.later(function()
    local clue = require("mini.clue")
    clue.setup({
      clues = {
        { { mode = "n", keys = "<Leader>b", desc = "+Buffer" },
          { mode = "n", keys = "<Leader>c", desc = "+Code" },
          { mode = "n", keys = "<Leader>f", desc = "+Find" },
          { mode = "n", keys = "<Leader>g", desc = "+Git" } },
        clue.gen_clues.builtin_completion(),
        clue.gen_clues.g(),
        clue.gen_clues.marks(),
        clue.gen_clues.registers(),
        clue.gen_clues.windows({ submode_resize = true }),
        clue.gen_clues.z(),
      },
      triggers = {
        { mode = "n", keys = "<Leader>" },
        { mode = "x", keys = "<Leader>" },
        { mode = "n", keys = "s" },
        { mode = "x", keys = "s" },
        { mode = "n", keys = "z" },
        { mode = "x", keys = "z" },
      },
    })
  end)

  scheduler.later(function()
    require("mini.cmdline").setup()
    require("mini.comment").setup()
    require("mini.cursorword").setup()
    require("mini.diff").setup()
    require("mini.git").setup({ command = { split = "vertical" } })
    require("mini.indentscope").setup()
    require("mini.input").setup()
  end)

  scheduler.later(function()
    require("mini.keymap").setup()
    MiniKeymap.map_multistep("i", "<Tab>", { "pmenu_next" })
    MiniKeymap.map_multistep("i", "<S-Tab>", { "pmenu_prev" })
    MiniKeymap.map_multistep("i", "<CR>", { "pmenu_accept", "minipairs_cr" })
    MiniKeymap.map_multistep("i", "<BS>", { "minipairs_bs" })
  end)

  scheduler.later(function()
    local map = require("mini.map")
    local integration = map.gen_integration
    map.setup({
      symbols = { encode = map.gen_encode_symbols.dot("4x2") },
      integrations = { integration.builtin_search(), integration.diff(), integration.diagnostic() },
    })
    for _, key in ipairs({ "n", "N", "*", "#" }) do
      vim.keymap.set("n", key, key .. "zv<Cmd>lua MiniMap.refresh({}, { lines = false, scrollbar = false })<CR>")
    end
  end)

  scheduler.later(function()
    require("mini.pairs").setup({ modes = { insert = true, command = true, terminal = false } })
    require("mini.pick").setup()
    vim.ui.select = MiniPick.ui_select
    set({ "<leader>fb", MiniPick.builtin.buffers, desc = "Buffers" })
    set({ "<leader>ff", function()
      MiniPick.builtin.files({ tool = "git" })
    end, desc = "Files" })
    set({ "<leader>fg", MiniPick.builtin.grep_live, desc = "Grep" })
    require("mini.surround").setup()
  end)
end

return M

