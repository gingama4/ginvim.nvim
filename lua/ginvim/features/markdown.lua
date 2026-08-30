local M = {}

function M.setup()
  require("ginvim.util.scheduler").later(function()
    require("ginvim.util.pack").add({
      { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim", name = "render-markdown" },
    })
    require("render-markdown").setup({ completions = { lsp = { enabled = true } } })
  end)
end

return M

