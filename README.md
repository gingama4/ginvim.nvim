# ginvim.nvim

<div align="center">
  <h1>ginvim.nvim</h1>
  <p>A packaged personal Neovim configuration.</p>
</div>

## Requirements

- Neovim 0.12+

## Installation

```lua
vim.pack.add({
  {
    src = "https://github.com/gingama4/ginvim.nvim",
    name = "ginvim",
  },
})

require("ginvim").setup()
```

## Configuration

```lua
require("ginvim").setup({
  features = {
    copilot = false,
    mason = false,
  },
  lsp = {
    servers = { "lua_ls", "gopls" },
    configs = {
      gopls = {
        settings = {
          gopls = { ["formatting.gofumpt"] = false },
        },
      },
    },
  },
  format = {
    format_on_save = false,
  },
  hooks = {
    after = function()
      -- Environment-specific settings.
    end,
  },
})
```

## Commands

- `:GinPackUpdate` removes inactive packages and updates active packages.
- `:GinPackSync` removes inactive packages and synchronizes against the lockfile.

## Development

Run the minimal smoke test from the repository root:

```sh
nvim --clean --headless -u tests/minimal_init.lua +qa
```

Format Lua sources with:

```sh
stylua lua tests
```
