local M = {}

function M.setup()
  local set = require("ginvim.util.keymap").set
  local lsp = vim.lsp
  local buf = lsp.buf

  set({ "<C-h>", "<C-w>h", desc = "Go to Left Window" })
  set({ "<C-j>", "<C-w>j", desc = "Go to Lower Window" })
  set({ "<C-k>", "<C-w>k", desc = "Go to Upper Window" })
  set({ "<C-l>", "<C-w>l", desc = "Go to Right Window" })

  set({ "<C-h>", [[<C-\><C-N><C-w>h]], mode = "t" })
  set({ "<C-j>", [[<C-\><C-N><C-w>j]], mode = "t" })
  set({ "<C-k>", [[<C-\><C-N><C-w>k]], mode = "t" })
  set({ "<C-l>", [[<C-\><C-N><C-w>l]], mode = "t" })

  set({ "<", "<gv", mode = "v" })
  set({ ">", ">gv", mode = "v" })

  set({ "gd", buf.definition, desc = "Goto Definition" })
  set({ "gr", buf.references, desc = "References" })
  set({ "gI", buf.implementation, desc = "Goto Implementation" })
  set({ "gy", buf.type_definition, desc = "Goto Type Definition" })
  set({ "gD", buf.declaration, desc = "Goto Declaration" })
  set({ "K", function()
    buf.hover({ border = "rounded", title = "Lsp Hover" })
  end, desc = "Hover" })
  set({ "gK", function()
    buf.signature_help({ border = "rounded", title = "Lsp Signature Help" })
  end, desc = "Signature Help" })

  set({ "[p", [[<cmd>exe "iput! " . v:register<cr>]], desc = "Paste Above" })
  set({ "]p", [[<cmd>exe "iput " . v:register<cr>]], desc = "Paste Below" })

  local leader = function(map)
    map.key = "<Leader>" .. (map.key or map[1])
    set(map)
  end

  leader({ "ba", "<cmd>b#<cr>", desc = "Alternate" })
  leader({ "bd", "<cmd>bdelete<cr>", desc = "Delete" })
  leader({ "ca", buf.code_action, desc = "Code Action", mode = { "n", "v" } })
  leader({ "cd", function()
    vim.diagnostic.open_float({ border = "rounded" })
  end, desc = "Diagnostic" })
  leader({ "cD", function()
    vim.diagnostic.setloclist({ open = true })
  end, desc = "Diagnostic List" })
  leader({ "cc", lsp.codelens.run, desc = "Run Codelens", mode = { "n", "v" } })
  ---@diagnostic disable-next-line: deprecated
  leader({ "cC", lsp.codelens.refresh, desc = "Refresh Codelens" })
  leader({ "cr", buf.rename, desc = "Rename" })
end

return M
