---@class GinVimOptions
return {
  features = {
    copilot = true,
    format = true,
    git = true,
    japanese_help = true,
    lsp = true,
    markdown = true,
    mini = true,
    oil = true,
    treesitter = true,
    ui = true,
    vscode = true,
  },

  treesitter = {
    languages = {
      "bash",
      "c",
      "cpp",
      "css",
      "blade",
      "diff",
      "go",
      "html",
      "javascript",
      "json",
      "lua",
      "markdown",
      "markdown_inline",
      "php",
      "toml",
      "tsx",
      "typescript",
      "yaml",
    },
  },

  lsp = {
    servers = { "astro", "copilot", "lua_ls", "intelephense", "gopls", "vtsls", "eslint" },
    configs = {},
  },

  format = {
    format_on_save = { timeout_ms = 3000 },
    default_format_opts = { lsp_format = "fallback" },
    formatters_by_ft = {},
  },

  hooks = {
    before = nil,
    after = nil,
  },
}
