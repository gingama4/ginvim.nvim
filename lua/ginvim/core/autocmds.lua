local util = require("ginvim.util")
local cmd = util.autocmd

cmd.create("FileType", "*", function()
    vim.cmd("setlocal formatoptions-=c formatoptions-=o")
  end, "Keep comments from continuing automatically")

