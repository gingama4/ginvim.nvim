return {
  on_attach = function(client, buffer)
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
    client.server_capabilities.completionProvider.triggerCharacters = { ".", ":", "#", "(" }

    vim.keymap.set("n", "<Leader>ls", require("ginvim.lsp.unique_definition").open, {
      buffer = buffer,
      desc = "Lua source definition",
    })
  end,
  settings = {
    Lua = {
      runtime = {
        version = "LuaJIT",
        path = vim.tbl_deep_extend("force", vim.split(package.path, ";"), { "lua/?.lua", "lua/?/init.lua" }),
      },
      diagnostics = { workspaceDelay = -1 },
      workspace = {
        ignoreSubmodules = true,
        checkThirdParty = false,
        library = vim.list_extend(vim.api.nvim_get_runtime_file("lua", true), {
          "${3rd}/luv/library",
          "${3rd}/busted/library",
        }),
      },
      telemetry = { enable = false },
    },
  },
}
