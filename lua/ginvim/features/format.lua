local M = {}

local function has_config(buffer, names)
  local file = vim.api.nvim_buf_get_name(buffer)
  return vim.fs.find(names, { path = vim.fs.dirname(file), upward = true })[1] ~= nil
end

local function javascript_formatter(buffer)
  if has_config(buffer, { "biome.json", "biome.jsonc" }) then
    return { "biome" }
  end
  return { "eslint_d", "prettier" }
end

function M.setup(config)
  require("ginvim.util.scheduler").later(function()
    require("ginvim.util.pack").add({ "https://github.com/stevearc/conform.nvim" })

    local defaults = {
      lua = { "stylua" },
      php = { "pint" },
      blade = { "blade-formatter" },
      go = { lsp_format = "prefer" },
      javascript = javascript_formatter,
      typescript = javascript_formatter,
      tsx = javascript_formatter,
      astro = javascript_formatter,
      markdown = { "prettier" },
    }
    local formatters = vim.tbl_deep_extend("force", defaults, config.format.formatters_by_ft)
    require("conform").setup({
      format_on_save = config.format.format_on_save,
      default_format_opts = config.format.default_format_opts,
      formatters_by_ft = formatters,
    })
    require("ginvim.util.keymap").set({ "<leader>ci", require("conform").format, desc = "Format" })
  end)
end

return M
