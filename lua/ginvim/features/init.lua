local M = {}

local modules = {
  "mini",
  "treesitter",
  "ui",
  "oil",
  "git",
  "markdown",
  "lsp",
  "format",
  "vscode",
}

function M.setup(config)
  if config.hooks.before then
    config.hooks.before(config)
  end

  for _, name in ipairs(modules) do
    if config.features[name] ~= false then
      require("ginvim.features." .. name).setup(config)
    end
  end

  if config.hooks.after then
    config.hooks.after(config)
  end
end

return M
