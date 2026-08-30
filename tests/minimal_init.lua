vim.opt.runtimepath:prepend(vim.fn.getcwd())

require("ginvim").setup({
  features = {
    copilot = false,
    format = false,
    git = false,
    japanese_help = false,
    lsp = false,
    markdown = false,
    mini = false,
    oil = false,
    treesitter = false,
    ui = false,
    vscode = false,
  },
})

