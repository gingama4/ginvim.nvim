local M = {}

---@param name string
---@return vim.lsp.Config
local function server_config(name)
  local ok, config = pcall(require, "ginvim.lsp.servers." .. name)
  return ok and config or {}
end

function M.setup(config)
  require("ginvim.util.scheduler").later(function()
    local plugins = { "https://github.com/neovim/nvim-lspconfig" }
    if config.features.copilot then
      table.insert(plugins, "https://github.com/copilotlsp-nvim/copilot-lsp")
    end
    require("ginvim.util.pack").add(plugins)

    local servers = vim.tbl_filter(function(name)
      return config.features.copilot or name ~= "copilot"
    end, config.lsp.servers)

    for _, name in ipairs(servers) do
      local override = config.lsp.configs[name]
      if override ~= false then
        vim.lsp.config(name, vim.tbl_deep_extend("force", server_config(name), override or {}))
      end
    end
    vim.lsp.enable(servers)

    vim.diagnostic.config({
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = "",
          [vim.diagnostic.severity.WARN] = "",
          [vim.diagnostic.severity.INFO] = "",
          [vim.diagnostic.severity.HINT] = "",
        },
      },
    })

    local group = vim.api.nvim_create_augroup("ginvim-lsp-completion", { clear = true })
    vim.api.nvim_create_autocmd("LspAttach", {
      group = group,
      callback = function(event)
        local client = vim.lsp.get_client_by_id(event.data.client_id)
        if not client or not client:supports_method("textDocument/completion") then
          return
        end

        local provider = client.server_capabilities.completionProvider
        if provider then
          local triggers = provider.triggerCharacters or {}
          for character in ("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789_"):gmatch(".") do
            if not vim.tbl_contains(triggers, character) then
              table.insert(triggers, character)
            end
          end
          provider.triggerCharacters = triggers
        end

        vim.lsp.completion.enable(true, client.id, event.buf, { autotrigger = true })
      end,
    })
  end)
end

return M
